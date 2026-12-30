import 'dart:async';
import 'dart:math';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../engine/engine_hub.dart';
import '../ui/board.dart';
import '../ui/feel.dart';
import 'game_store.dart';

/// Something the coach says about the move just played. The game waits until it is answered.
sealed class CoachNote {
  const CoachNote(this.played);

  /// The learner's move, as people write it.
  final String played;
}

/// The move gives away a lot.
class MistakeNote extends CoachNote {
  const MistakeNote(super.played, {required this.reason, required this.reply, this.replyUci});

  /// Null when nothing can be proven.
  final Reason? reason;

  /// The opponent's best answer.
  final String? reply;
  final String? replyUci;
}

/// The move ends a better game in a draw.
class DrawNote extends CoachNote {
  const DrawNote(super.played, this.ending);
  final GameEnding ending;
}

/// The move is not the one the opening being rehearsed plays.
class LeftLineNote extends CoachNote {
  const LeftLineNote(super.played, this.course, this.expected);
  final Course course;
  final CourseMove expected;
}

/// Runs one game: against a bot, with or without the coach, or between two people.
///
/// Everything is saved as it happens, so a game goes on where it stopped, even after the app was
/// closed in the middle of the computer's turn.
class GameController extends ChangeNotifier {
  GameController({
    required this.saved,
    required this._store,
    required this._hub,
    required this._now,
    TaughtMoves? taught,
    this._isLearning,
    this._statistics,
    this._openingName,
    this.course,
    Random? random,
  }) : _taught = taught ?? TaughtMoves.none,
       _random = random ?? Random(),
       game = ChessGame(startFen: saved.startFen, moves: saved.moves.split(' ').where(_isMove)),
       level = saved.level == null ? null : botLevels[saved.level! - 1] {
    if (course != null) {
      _rehearsal = Rehearsal(
        course!,
        chapter: course!.lines.where((c) => c.id == saved.chapterId).firstOrNull,
        random: _random,
      );
    }
    if (TimeControl.parse(saved.clock ?? '') case final control?) {
      Duration? left(int? ms) => ms == null ? null : Duration(milliseconds: ms);
      clock = GameClock(control, white: left(saved.whiteLeftMs), black: left(saved.blackLeftMs));
    }
    if (saved.ending case final ending?) result = GameResult(ending, winner: saved.winner);
    _shown = game.length;
    board = ChessboardController(game: _boardData());
  }

  static bool _isMove(String text) => text.isNotEmpty;

  /// Enough to see every short tactic, in a fraction of a second on a mid-range phone.
  static const _coachLimit = SearchLimit(nodes: 120000);

  /// Longer than this and the game goes on without the coach's opinion.
  static const _patience = Duration(milliseconds: 3000);

  /// Before this many half-moves a bot plays on whatever the position.
  static const _earliestDraw = 40;

  SavedGame saved;
  final AppDatabase _store;
  final EngineHub _hub;
  final DateTime Function() _now;
  final TaughtMoves _taught;

  /// Whether the learner has chosen to learn a course.
  final bool Function(Course course)? _isLearning;
  final List<MoveStats> Function(String key)? _statistics;
  final String? Function(String key)? _openingName;
  final Random _random;

  final ChessGame game;

  /// Null when two people play.
  final BotLevel? level;

  /// The opening being rehearsed.
  final Course? course;
  Rehearsal? _rehearsal;
  GameClock? clock;
  late final ChessboardController board;
  GameResult? result;

  CoachNote? note;
  bool isThinking = false;
  bool isChecking = false;

  /// The bot's engine could not be started or stopped answering, twice.
  bool hasFailed = false;
  bool isDrawDeclined = false;

  /// 0: no hint, 1: the area, 2: the piece, 3: the move.
  int hintStep = 0;
  String? hintMove;
  bool _isFindingHint = false;

  /// Changes many times a second while a clock runs, for the clocks alone.
  final ticks = ValueNotifier(0);

  late int _shown;
  int _checkedLength = 0;
  int _ticket = 0;
  bool _paused = false;
  bool _disposed = false;
  Timer? _timer;
  var _botSearch = Cancellation();
  var _looks = Cancellation();
  final Map<int, Future<PositionEval>> _evals = {};
  Future<void> _writes = Future.value();

  Side? get learner => saved.learner;
  bool get isBotGame => level != null;
  DateTime get now => _now();

  /// The number of moves behind the position on the board, which may be an earlier one.
  int get shown => _shown;
  bool get isAtEnd => _shown == game.length;
  Position get position => game.positions[_shown];

  /// The side that may move a piece now.
  Side? get mover {
    if (result != null || !isAtEnd || isChecking || isThinking || note != null || _paused) {
      return null;
    }
    final turn = game.position.turn;
    return learner == null || learner == turn ? turn : null;
  }

  bool get hasLearnerMoved {
    for (var i = saved.givenMoves; i < game.length; i++) {
      if (learner == null || game.positions[i].turn == learner) return true;
    }
    return false;
  }

  /// Starts the game, or goes on with it.
  void begin() {
    if (result != null || _disposed) return;
    if (game.length > saved.givenMoves) clock?.run(game.position.turn, _now());
    if (clock != null) _timer ??= Timer.periodic(const Duration(milliseconds: 100), (_) => _tick());
    final isLearnersMove = game.length > saved.givenMoves && game.position.turn != learner;
    if (note == null) {
      if (saved.withCoach && isLearnersMove && _checkedLength != game.length) {
        unawaited(_check());
      } else {
        _next();
      }
    }
    _update();
  }

  /// Stops everything while the app is in the background. The engines are closed there too.
  void pause() {
    if (_paused || result != null) return;
    _paused = true;
    clock?.pause(_now());
    _letGo();
    _looks.cancel();
    _looks = Cancellation();
    // The next check must not wait for a search that was given up.
    _evals.clear();
    _save();
    _update();
  }

  void resume() {
    if (!_paused) return;
    _paused = false;
    begin();
  }

  /// The screen is closed. A game in which nobody has moved is not worth keeping.
  void leave() {
    pause();
    if (result == null && !hasLearnerMoved) _write(() => _store.deleteGame(saved.id));
  }

  void play(Move move) {
    final side = mover;
    if (side == null || !game.play(move)) {
      _update();
      return;
    }
    _moved(side);
    if (saved.withCoach) {
      unawaited(_check());
    } else {
      _next();
    }
  }

  void _moved(Side side) {
    clock?.moved(side, _now());
    note = null;
    hintStep = 0;
    hintMove = null;
    isDrawDeclined = false;
    _shown = game.length;
    feel.light();
    _save();
    _update();
  }

  /// Asks the coach about the learner's last move.
  Future<void> _check() async {
    final over = game.result;
    if (over?.winner != null) return _finish(over!);
    final ticket = _letGo();
    isChecking = true;
    _update();
    final ply = game.length - 1;
    CoachNote? found;
    try {
      if (over != null) {
        found = _judgeDraw(ply, await _look(ply).timeout(_patience), over.ending);
      } else {
        final (before, after) = await (_look(ply), _look(ply + 1)).wait.timeout(_patience);
        found = _judge(ply, before, after);
      }
    } catch (_) {
      // Without an engine the game simply goes on.
    }
    if (ticket != _ticket) return;
    isChecking = false;
    _checkedLength = game.length;
    note = found ?? (over == null ? _leftLine(ply) : null);
    if (note == null) _next();
    _update();
  }

  /// A draw is a mistake for someone who was winning, and nothing to talk about otherwise.
  CoachNote? _judgeDraw(int ply, PositionEval before, GameEnding ending) {
    final was = before.score;
    if (was == null) return null;
    final loss = judgeLoss(was, const Score.centipawns(0));
    return loss == MoveLabel.mistake || loss == MoveLabel.blunder
        ? DrawNote(game.names[ply], ending)
        : null;
  }

  CoachNote? _judge(int ply, PositionEval before, PositionEval after) {
    final (was, now) = (before.score, after.score);
    if (was == null || now == null) return null;
    final position = game.positions[ply];
    final move = readMove(game.moves[ply])!;
    // What the courses teach is never called wrong, gambits included. But an unsound one gives a piece
    // away, and only somebody who is learning it does that on purpose. The learner's own lines were
    // checked by nobody.
    bool isMeant(Course by) => by.id == course?.id || (_isLearning?.call(by) ?? false);
    final taught = _taught.at(position.turn, positionKey(position));
    if (taught.any(
      (t) => !t.$1.isOwn && t.$2.matches(move) && (!_taught.isGamble(t.$2) || isMeant(t.$1)),
    )) {
      return null;
    }
    final best = readMove(before.line.firstOrNull);
    if (best == null || sameMove(position, best, move)) return null;
    final loss = judgeLoss(was, now.flipped);
    if (loss != MoveLabel.mistake && loss != MoveLabel.blunder) return null;
    final next = game.positions[ply + 1];
    final reply = readMove(after.line.firstOrNull);
    return MistakeNote(
      game.names[ply],
      reply: reply == null ? null : next.makeSan(next.normalizeMove(reply)).$2,
      replyUci: reply?.uci,
      reason: explain(
        before: position,
        played: move,
        best: before.line,
        reply: after.line,
        bestScore: was,
        replyScore: now,
        justLost: stillLost(game.positions, game.moves, ply),
      ),
    );
  }

  CoachNote? _leftLine(int ply) {
    final expected = _rehearsal?.expected(game.positions[ply]) ?? const [];
    final move = readMove(game.moves[ply])!;
    if (expected.isEmpty || expected.any((m) => m.matches(move))) return null;
    return LeftLineNote(game.names[ply], course!, expected.first);
  }

  /// Plays the move after all, in spite of what the coach said.
  void keepMove() {
    if (note == null) return;
    note = null;
    _next();
    _update();
  }

  int? get _takeBackTo {
    for (var i = game.length - 1; i >= saved.givenMoves; i--) {
      if (learner == null || game.positions[i].turn == learner) return i;
    }
    return null;
  }

  bool get canTakeBack =>
      result == null && (saved.withCoach || learner == null) && _takeBackTo != null;

  /// Goes back to the learner's last decision.
  void takeBack() {
    final to = _takeBackTo;
    if (!canTakeBack || to == null) return;
    _letGo();
    game.takeBack(game.length - to);
    _evals.removeWhere((ply, _) => ply > to);
    note = null;
    hintStep = 0;
    hintMove = null;
    hasFailed = false;
    isDrawDeclined = false;
    _checkedLength = game.length;
    _shown = game.length;
    // Two people may use clocks; the time already spent stays spent.
    if (game.length > saved.givenMoves) {
      clock?.run(game.position.turn, _now());
    } else {
      clock?.pause(_now());
    }
    _save();
    _next();
    _update();
  }

  bool get canHint => saved.withCoach && mover != null && hintStep < 3;

  /// Helps a little more each time: the area, the piece, the move.
  Future<void> hint() async {
    if (!canHint || _isFindingHint) return;
    _isFindingHint = true;
    final ticket = _ticket;
    var move = hintMove ?? _rehearsal?.expected(game.position).firstOrNull?.uci;
    try {
      move ??= (await _look(game.length)).line.firstOrNull;
    } catch (_) {
      return;
    } finally {
      _isFindingHint = false;
    }
    // The learner may have moved or taken back in the meantime.
    if (ticket != _ticket || move == null || !canHint) return;
    hintMove = move;
    hintStep++;
    _update();
  }

  void go(int to) {
    if (to < 0 || to > game.length) return;
    _shown = to;
    _update();
  }

  void resign() {
    if (result != null) return;
    final side = learner ?? game.position.turn;
    _finish(GameResult(GameEnding.resignation, winner: side.opposite));
  }

  bool get canOfferDraw => result == null && (learner == null || mover != null);

  /// Two people agree between themselves. A bot accepts when it is late and it is not better.
  Future<void> offerDraw() async {
    if (!canOfferDraw) return;
    if (learner == null) return _finish(const GameResult(GameEnding.agreement));
    final ticket = _ticket;
    var accepts = false;
    if (game.length >= _earliestDraw) {
      try {
        final score = (await _look(game.length)).score;
        accepts = score != null && score.flipped.value <= 20;
      } catch (_) {
        // A bot that cannot think plays on.
      }
    }
    if (ticket != _ticket || result != null) return;
    if (accepts) return _finish(const GameResult(GameEnding.agreement));
    isDrawDeclined = true;
    _update();
  }

  /// Tries again after the engine failed.
  void retry() {
    clock?.run(game.position.turn, _now());
    _next();
    _update();
  }

  void _next() {
    if (_paused || _finishIfOver()) return;
    if (learner != null && game.position.turn != learner) {
      unawaited(_botMove());
    } else if (saved.withCoach) {
      // Looked at while the learner thinks, so that the verdict on their move comes at once.
      _look(game.length);
    }
  }

  Future<void> _botMove() async {
    final ticket = _letGo();
    hasFailed = false;
    isThinking = true;
    _update();
    final side = game.position.turn;
    // From then on only the engine is slow, and nobody should win on time because of that.
    var isWaiting = false;
    final pause = Future<void>.delayed(_thinkingTime()).then((_) {
      if (ticket != _ticket || clock?.running != side) return;
      isWaiting = true;
      clock?.pause(_now());
    });
    String? uci;
    for (var tries = 0; tries < 2 && uci == null; tries++) {
      try {
        uci = _bookMove() ?? await _askBot();
      } catch (_) {
        // Tried once more below, unless nobody waits for it any longer.
      }
      if (ticket != _ticket) return;
    }
    await pause;
    if (ticket != _ticket) return;
    isThinking = false;
    final move = readMove(uci);
    if (move == null || !game.play(move)) {
      hasFailed = true;
      clock?.pause(_now());
      _update();
      return;
    }
    if (isWaiting) clock?.run(side, _now());
    _moved(side);
    _next();
  }

  Future<String?> _askBot() =>
      _hub.botMove(level!, startFen: game.startFen, moves: game.moves, cancellation: _botSearch);

  /// The opening being rehearsed, or for engines the first moves of strong players.
  String? _bookMove() {
    final here = game.position;
    final stats = _statistics?.call(positionKey(here)) ?? const [];
    final line = _rehearsal?.reply(here, stats);
    if (line != null) return line.uci;
    if (level!.engine == BotEngine.maia || game.length > 14) return null;
    return variedOpeningMove(stats, _random);
  }

  /// Bots answer in milliseconds, which feels like a machine and hides what they moved.
  Duration _thinkingTime() {
    final wanted = Duration(milliseconds: 500 + _random.nextInt(900));
    final left = clock?.left(game.position.turn, _now());
    if (left == null) return wanted;
    final share = left ~/ 40;
    return share < wanted ? share : wanted;
  }

  /// What the full engine sees after the first [length] moves. Kept, since it is asked for twice.
  Future<PositionEval> _look(int length) => _evals[length] ??= _analyse(length)..ignore();

  Future<PositionEval> _analyse(int length) async {
    final looks = _looks;
    try {
      final result = await _hub.analyse(
        startFen: game.startFen,
        moves: game.moves.sublist(0, length),
        limit: _coachLimit,
        cancellation: looks,
      );
      return PositionEval.of(result);
    } catch (_) {
      // After a trip to the background a newer search may have taken this place.
      if (!looks.isCancelled) unawaited(_evals.remove(length));
      rethrow;
    }
  }

  /// Drops whatever was being worked out. Answers with an older ticket are ignored.
  int _letGo() {
    _botSearch.cancel();
    _botSearch = Cancellation();
    isThinking = false;
    isChecking = false;
    return ++_ticket;
  }

  bool _finishIfOver() {
    final over = game.result;
    if (over == null) return false;
    _finish(over);
    return true;
  }

  void _finish(GameResult over) {
    clock?.pause(_now());
    _timer?.cancel();
    _letGo();
    note = null;
    result = over;
    feel.play(Sound.done);
    _save();
    final opening = _nameOpening();
    // Help, or a position of one's own choosing, would make the rating mean nothing.
    final isRated = isBotGame && !saved.withCoach && saved.isFromTheStart;
    _write(() async {
      saved = await _store.finishGame(
        saved.id,
        over,
        opening: opening,
        opponent: isRated ? level!.rating : null,
      );
      if (!_disposed) notifyListeners();
    });
    _update();
  }

  String? _nameOpening() {
    if (game.startFen != null || _openingName == null) return null;
    for (final position in game.positions.reversed) {
      final name = _openingName(positionKey(position));
      if (name != null) return name;
    }
    return null;
  }

  void _tick() {
    final flagged = clock?.flagged(_now());
    if (flagged != null) return _finish(game.onTimeout(flagged));
    ticks.value++;
  }

  void _save() {
    final moves = game.moves;
    final at = _now();
    final (white, black) = (clock?.left(Side.white, at), clock?.left(Side.black, at));
    _write(() => _store.saveMoves(saved.id, moves, now: at, whiteLeft: white, blackLeft: black));
  }

  /// Writes one after another, so that an older state never replaces a newer one.
  /// One that fails does not stop the next, which saves the whole game again.
  void _write(Future<void> Function() job) =>
      _writes = _writes.then((_) => job(), onError: (_) => job());

  /// Done once everything so far is on disk.
  Future<void> get written => _writes;

  void _update() {
    if (_disposed) return;
    board.updatePosition(_boardData());
    notifyListeners();
  }

  GameData _boardData() => boardData(
    position,
    lastMove: _shown == 0 ? null : readMove(game.moves[_shown - 1]),
    player: mover,
  );

  @override
  void dispose() {
    _disposed = true;
    _ticket++;
    _botSearch.cancel();
    _looks.cancel();
    _timer?.cancel();
    board.dispose();
    ticks.dispose();
    super.dispose();
  }
}
