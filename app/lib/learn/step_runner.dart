import 'dart:async';
import 'dart:math';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../engine/engine_hub.dart';
import '../engine/move_judge.dart';
import '../ui/board.dart';
import 'puzzle_controller.dart';

enum NoteKind {
  wrong,
  alsoGood,

  /// The engine did not say what it thinks of the move, so it does not count.
  unchecked,
}

/// What is said about the learner's last try.
class StepNote {
  const StepNote(this.kind, {this.text, this.played, this.judgement, this.slip});

  final NoteKind kind;

  /// The reason the lesson gives. Without one the screen says something general.
  final String? text;

  /// The name of the move that was made.
  final String? played;

  /// What the engine found, for a wrong move the lesson does not mention.
  final Judgement? judgement;

  /// In an ending: how the result was given away.
  final Slip? slip;
}

/// How a won or drawn ending was given away.
class Slip {
  const Slip({required this.goal, this.reply, this.isStalemate = false});

  final PlayGoal goal;

  /// The answer that takes the win, or the draw.
  final String? reply;
  final bool isStalemate;
}

/// What the runners need from the app.
class LessonTools {
  const LessonTools({
    required this.hub,
    this.judge,
    this.puzzles = _noPuzzles,
    this.onPuzzle,
    this.onEnding,
    this.clock = DateTime.now,
    this.random,
    this.pause = const Duration(milliseconds: 550),
  });

  final EngineHub hub;

  /// Looks at wrong moves the lesson says nothing about. Null when there is no engine.
  final MoveJudge? judge;
  final Future<List<Puzzle>> Function(PuzzlesStep step) puzzles;
  final void Function(PuzzleController solved)? onPuzzle;
  final void Function(PlayRunner finished)? onEnding;
  final DateTime Function() clock;
  final Random? random;

  /// The gap between moves played automatically.
  final Duration pause;

  static Future<List<Puzzle>> _noPuzzles(PuzzlesStep step) async => const [];
}

/// Lets the learner work on one step of a lesson. There is one kind of runner for each kind of step.
abstract class StepRunner extends ChangeNotifier {
  StepRunner(this.step, {String? fen})
    : _board = ChessboardController(game: _picture(fen ?? step.fen));

  /// [previousFen] is shown by a question that has no board of its own.
  factory StepRunner.of(LessonStep step, LessonTools tools, {String? previousFen}) =>
      switch (step) {
        SayStep() => SayRunner(step),
        TapStep() => TapRunner(step),
        DoStep() => DoRunner(step, tools),
        FindStep() => FindRunner(step, tools),
        ChooseStep() => ChooseRunner(step, tools, fen: step.fen ?? previousFen),
        CollectStep() => CollectRunner(step, tools),
        PlayStep() => PlayRunner(step, tools),
        PuzzlesStep() => PuzzlesRunner(step, tools),
      };

  final LessonStep step;
  final ChessboardController _board;

  ChessboardController get board => _board;

  /// Whether the learner may go on.
  bool isDone = false;

  /// Set when something the step needs is missing. The learner may then go on without it.
  bool isBroken = false;

  /// Wrong answers so far.
  int mistakes = 0;
  StepNote? note;
  bool _disposed = false;

  /// White is at the bottom, except when Black is the one to move a piece.
  Side get orientation => Side.white;
  bool get wantsTaps => false;
  bool get canHint => false;

  /// Squares to mark: found ones, and goals still to be reached.
  Set<Square> get found => const {};
  Set<Square> get goals => const {};

  /// The piece or the move a hint points at.
  (Square?, Move?) get pointer => (null, null);

  void start() {}
  void play(Move move) {}
  void tap(Square square) {}
  void hint() {}

  /// Tries again after [isBroken].
  void retry() {}

  void _finish() {
    isDone = true;
    HapticFeedback.lightImpact();
    notifyListeners();
  }

  void _miss(StepNote note) {
    this.note = note;
    mistakes++;
    HapticFeedback.heavyImpact();
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _board.dispose();
    super.dispose();
  }

  /// A board without both kings is only a picture, and nothing can move on it.
  static GameData _picture(String? fen, {ValidMoves moves = const {}}) {
    final setup = Setup.parseFen(fen ?? kInitialFEN);
    if (setup.board.kings.size == 2) return boardData(Chess.fromSetup(setup));
    return GameData(
      fen: setup.fen,
      playerSide: moves.isEmpty ? PlayerSide.none : PlayerSide.both,
      sideToMove: setup.turn,
      validMoves: moves,
    );
  }
}

class SayRunner extends StepRunner {
  SayRunner(SayStep super.step) {
    isDone = true;
  }
}

class TapRunner extends StepRunner {
  TapRunner(TapStep super.step);

  SquareSet get _wanted => (step as TapStep).squares;
  int get wanted => _wanted.size;

  @override
  final Set<Square> found = {};

  @override
  bool get wantsTaps => !isDone;

  @override
  bool get canHint => !isDone;

  @override
  void tap(Square square) {
    if (isDone || found.contains(square)) return;
    if (!_wanted.has(square)) return _miss(const StepNote(NoteKind.wrong));
    note = null;
    found.add(square);
    HapticFeedback.selectionClick();
    found.length == wanted ? _finish() : notifyListeners();
  }

  /// Finds one square for the learner.
  @override
  void hint() {
    if (isDone) return;
    mistakes++;
    tap(_wanted.squares.firstWhere((s) => !found.contains(s)));
  }
}

/// A step answered by moving a piece in a real position.
abstract class _MoveRunner extends StepRunner {
  _MoveRunner(super.step, this.tools) : position = step.position! {
    _show();
  }

  final LessonTools tools;
  Position position;
  Move? _lastMove;
  bool _busy = false;
  int _hintLevel = 0;

  Side get side => step.position!.turn;
  bool get isAsking => !isDone && !_busy;

  /// The move a hint shows.
  Move? get _expected;

  @override
  Side get orientation => side;

  @override
  bool get canHint => isAsking && _hintLevel < 2 && _expected != null;

  @override
  (Square?, Move?) get pointer {
    final expected = isAsking && _hintLevel > 0 ? _expected : null;
    if (expected is! NormalMove) return (null, null);
    return _hintLevel == 1 ? (expected.from, null) : (null, expected);
  }

  @override
  void hint() {
    if (!canHint) return;
    if (_hintLevel++ == 0) mistakes++;
    notifyListeners();
  }

  void _show() => _board.updatePosition(
    boardData(position, lastMove: _lastMove, player: isAsking ? side : null),
  );

  void _step(Move move) {
    position = position.play(move);
    _lastMove = move;
    _hintLevel = 0;
    _show();
  }

  /// Puts the piece back and waits for another try.
  void _tryAgain(StepNote note) {
    _busy = false;
    _miss(note);
    _show();
  }

  String _san(Move move) => position.makeSan(move).$2;
}

class DoRunner extends _MoveRunner {
  DoRunner(DoStep super.step, super.tools);

  DoStep get _do => step as DoStep;

  @override
  Move? get _expected => Move.parse(_do.accepted.first);

  @override
  void play(Move move) {
    if (!isAsking) return;
    final played = position.normalizeMove(move);
    if (_do.accepted.contains(played.uci)) {
      note = null;
      isDone = true;
      _step(played);
      return _finish();
    }
    _tryAgain(StepNote(NoteKind.wrong, text: _do.wrong[played.uci], played: _san(played)));
  }
}

class FindRunner extends _MoveRunner {
  FindRunner(FindStep super.step, super.tools);

  FindStep get _find => step as FindStep;
  int _next = 0;

  @override
  Move? get _expected => Move.parse(_find.line[_next]);

  @override
  void play(Move move) {
    if (!isAsking) return;
    final played = position.normalizeMove(move);
    final uci = played.uci;
    note = null;
    // Any mate ends the game, so it is always right.
    final isMate = position.play(played).isCheckmate;
    if (uci == _find.line[_next] && !isMate && _next < _find.line.length - 1) {
      unawaited(_continue(played));
    } else if (isMate || uci == _find.line[_next] || (_next == 0 && _find.also.contains(uci))) {
      isDone = true;
      _step(played);
      _finish();
    } else if (_next == 0 && _find.wrong.containsKey(uci)) {
      _tryAgain(StepNote(NoteKind.wrong, text: _find.wrong[uci], played: _san(played)));
    } else if (tools.judge == null) {
      _tryAgain(StepNote(NoteKind.wrong, played: _san(played)));
    } else {
      unawaited(_judge(played));
    }
  }

  Future<void> _continue(Move played) async {
    HapticFeedback.lightImpact();
    _busy = true;
    _step(played);
    notifyListeners();
    await Future<void>.delayed(tools.pause);
    if (_disposed) return;
    _step(Move.parse(_find.line[_next + 1])!);
    _next += 2;
    _busy = false;
    _show();
    notifyListeners();
  }

  /// Leaves the move on the board, asks the engine about it, and plays the punishment.
  Future<void> _judge(Move played) async {
    final before = position;
    final san = _san(played);
    _busy = true;
    final after = before.play(played);
    _board.updatePosition(boardData(after, lastMove: played));
    notifyListeners();
    final judgement = await tools.judge!.judge(before, played);
    if (_disposed) return;
    if (judgement == null) {
      _busy = false;
      note = StepNote(NoteKind.unchecked, played: san);
      _show();
      return notifyListeners();
    }
    // A mate lesson is about the mate, so a move that wins more slowly is not good enough there.
    if (judgement.isGood && !_find.isMate) {
      note = StepNote(NoteKind.alsoGood, played: san);
      isDone = true;
      _step(played);
      return _finish();
    }
    if (judgement.isPunished) {
      note = StepNote(NoteKind.wrong, played: san, judgement: judgement);
      _board.updatePosition(boardData(after.play(judgement.reply!), lastMove: judgement.reply));
      notifyListeners();
      await Future<void>.delayed(tools.pause * 3);
      if (_disposed) return;
    }
    _tryAgain(
      StepNote(NoteKind.wrong, played: san, judgement: judgement.isPunished ? judgement : null),
    );
  }
}

class ChooseRunner extends StepRunner {
  ChooseRunner(ChooseStep super.step, LessonTools tools, {super.fen})
    : options = [...step.options]..shuffle(tools.random);

  final List<LessonOption> options;

  /// Every option tried so far.
  final Set<LessonOption> picked = {};

  void choose(LessonOption option) {
    if (isDone || !picked.add(option)) return;
    if (!option.isRight) return _miss(StepNote(NoteKind.wrong, text: option.whyNot));
    note = null;
    _finish();
  }
}

class CollectRunner extends StepRunner {
  CollectRunner(CollectStep super.step, this.tools) {
    _reset();
  }

  final LessonTools tools;
  CollectStep get _collect => step as CollectStep;
  late Board _pieces;
  late Square _at;

  @override
  late Set<Square> goals;
  int moves = 0;
  int get fewest => _collect.moves;
  bool get isShortest => moves == fewest;

  void _reset() {
    _pieces = step.board;
    _at = _collect.piece;
    goals = {..._collect.stars};
    moves = 0;
    _show(null);
  }

  @override
  void play(Move move) {
    if (isDone || move is! NormalMove || move.from != _at) return;
    final piece = _pieces.pieceAt(_at)!;
    _pieces = _pieces.removePieceAt(_at).setPieceAt(move.to, piece);
    _at = move.to;
    goals.remove(_at);
    moves++;
    isDone = goals.isEmpty;
    _show(move);
    isDone ? _finish() : notifyListeners();
  }

  /// Another go, for someone who wants to do it in fewer moves.
  void again() {
    isDone = false;
    _reset();
    notifyListeners();
  }

  void _show(Move? last) {
    final piece = _pieces.pieceAt(_at)!;
    final targets = attacks(piece, _at, _pieces.occupied).diff(_pieces.occupied);
    _board.updatePosition(
      GameData(
        fen: '${_pieces.fen} ${piece.color == Side.white ? 'w' : 'b'} - - 0 1',
        playerSide: isDone ? PlayerSide.none : PlayerSide.both,
        sideToMove: piece.color,
        validMoves: isDone ? const {} : {_at: targets.squares.toSet()},
        lastMove: last,
      ),
    );
  }
}

/// Plays a position out against the engine, which defends as well as it can.
class PlayRunner extends _MoveRunner {
  PlayRunner(PlayStep super.step, super.tools);

  PlayGoal get goal => (step as PlayStep).goal;

  /// The learner's moves so far, without the ones taken back.
  int moves = 0;

  bool get isThinking => _busy && !isDone;

  /// A draw counts as held after this many moves.
  static const holdFor = 15;
  static const _limit = SearchLimit(nodes: 120000);

  Score? _before;
  Move? _best;

  @override
  Move? get _expected => _best;

  /// What the position is worth to the side to move, and its best move.
  Future<(Score, Move)> _look(Position position) async {
    final result = await tools.hub.analyse(startFen: position.fen, limit: _limit);
    final line = result.lines.first;
    return (line.score, position.normalizeMove(Move.parse(line.moves.first)!));
  }

  @override
  void start() => _attempt(() async {
    final (score, best) = await _look(position);
    return () {
      _before = score;
      _best = best;
    };
  });

  @override
  void play(Move move) {
    if (isAsking) _attempt(() => _played(position.normalizeMove(move)));
  }

  @override
  void retry() => _again?.call();

  void Function()? _again;

  /// Counts the attempts, so that an answer that comes too late is dropped.
  int _attempts = 0;

  /// Runs [work] and then what it returns. If the engine fails, for example because the app was put
  /// away while it was thinking, everything is as it was before, and [retry] starts over.
  void _attempt(Future<void Function()?> Function() work) {
    final (start, last, count) = (position, _lastMove, moves);
    final attempt = ++_attempts;
    isBroken = false;
    unawaited(() async {
      try {
        final finish = await work();
        if (_disposed || attempt != _attempts) return;
        finish?.call();
      } catch (_) {
        if (_disposed || attempt != _attempts) return;
        position = start;
        _lastMove = last;
        moves = count;
        _busy = false;
        isBroken = true;
        _again = () => _attempt(work);
        _show();
      }
      notifyListeners();
    }());
  }

  void _won() {
    isDone = true;
    tools.onEnding?.call(this);
    _finish();
  }

  Future<void Function()?> _played(Move move) async {
    final (start, last) = (position, _lastMove);
    final san = _san(move);
    note = null;
    _busy = true;
    _step(move);
    notifyListeners();
    void takeBack(Slip slip) {
      position = start;
      _lastMove = last;
      _tryAgain(StepNote(NoteKind.wrong, played: san, slip: slip));
    }

    if (position.isCheckmate || (goal == PlayGoal.draw && position.isGameOver)) {
      moves++;
      return _won;
    }
    if (position.isGameOver) {
      return () => takeBack(Slip(goal: goal, isStalemate: position.isStalemate));
    }
    // A quick first move comes before the engine has looked at the position.
    final before = _before ??= (await _look(start)).$1;
    final (score, reply) = await _look(position);
    if (_disposed) return null;
    final verdict = judgeEndgameMove(
      goal: goal,
      before: before,
      after: score.flipped,
      pieces: position.board.occupied.size,
    );
    if (verdict == EndgameVerdict.lost) {
      return () => takeBack(Slip(goal: goal, reply: _san(reply)));
    }
    moves++;
    await Future<void>.delayed(tools.pause);
    if (_disposed) return null;
    _step(reply);
    if (goal == PlayGoal.draw && (position.isGameOver || moves >= holdFor)) return _won;
    final (now, best) = await _look(position);
    return () {
      _before = now;
      _best = best;
      _busy = false;
      _show();
    };
  }
}

/// A few bundled puzzles, one after another.
class PuzzlesRunner extends StepRunner {
  PuzzlesRunner(PuzzlesStep super.step, this.tools);

  final LessonTools tools;
  List<Puzzle> puzzles = const [];
  PuzzleController? _current;
  int index = 0;

  PuzzleController? get current => _current;

  @override
  ChessboardController get board => _current?.board ?? _board;

  @override
  Side get orientation => _current?.side ?? Side.white;

  @override
  bool get canHint => (_current?.isAsking ?? false) && _current!.hintLevel < 2;

  @override
  (Square?, Move?) get pointer => _current?.pointer ?? (null, null);

  PuzzleController _create(int at) =>
      PuzzleController(puzzles[at], clock: tools.clock, pause: tools.pause)..addListener(_changed);

  @override
  void start() => unawaited(_load());

  Future<void> _load() async {
    try {
      puzzles = await tools.puzzles(step as PuzzlesStep);
    } catch (_) {
      // Handled below, like a theme without puzzles.
    }
    if (_disposed) return;
    if (puzzles.isEmpty) {
      isBroken = true;
      isDone = true;
    } else {
      _current = _create(0);
      unawaited(_current!.begin());
    }
    notifyListeners();
  }

  @override
  void play(Move move) => _current?.play(move);

  @override
  void hint() => _current?.hint();

  void _changed() {
    final solved = _current!;
    if (solved.isSolved && !isDone && !_waits) {
      _waits = true;
      if (!solved.isClean) mistakes++;
      tools.onPuzzle?.call(solved);
      if (index == puzzles.length - 1) return _finish();
      unawaited(_next());
    }
    notifyListeners();
  }

  bool _waits = false;

  Future<void> _next() async {
    await Future<void>.delayed(tools.pause * 2);
    if (_disposed) return;
    final old = _current!;
    index++;
    _current = _create(index);
    _waits = false;
    notifyListeners();
    unawaited(_current!.begin());
    // The screen still holds the old board until it is built again.
    WidgetsBinding.instance.addPostFrameCallback((_) => old.dispose());
  }

  @override
  void dispose() {
    _current?.dispose();
    super.dispose();
  }
}
