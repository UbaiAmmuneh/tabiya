import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../engine/move_judge.dart';
import '../ui/board.dart';
import '../ui/feel.dart';

enum LessonStage { idea, playing, done }

/// What the panel under the board says about the last thing the learner did.
class MoveFeedback {
  const MoveFeedback(this.result, this.move, {required this.played, this.judgement});

  final TryResult result;

  /// The name of the move the learner made.
  final String played;

  /// What the engine found, for a wrong move the course does not mention.
  final Judgement? judgement;

  /// The move being explained: the right one, or a sideline the course knows about.
  final CourseMove? move;
}

/// Drives one lesson or one review: plays the opponent, checks the learner, records answers.
class LessonController extends ChangeNotifier {
  LessonController({
    required this.chapter,
    required this.onAnswer,
    this.review,
    this.reteach = const {},
    this.onRetaught,
    this.judge,
    TaughtMoves? taught,
    this.pause = const Duration(milliseconds: 550),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       _trainer = LineTrainer(
         chapter,
         taught: taught,
         passes: review != null
             ? [if (reteach.isNotEmpty) Help.shown, Help.none]
             // An answer to another move is one or two moves long, in a position that is known.
             : chapter.from > 0
             ? const [Help.shown, Help.none]
             : _lessonPasses,
       ),
       stage = review == null ? LessonStage.idea : LessonStage.playing {
    _toStart();
    board = ChessboardController(game: boardData(_position, lastMove: _lastMove));
  }

  static const _lessonPasses = [Help.shown, Help.piece, Help.none];

  final Chapter chapter;

  /// Set when this is a review. Only the moves it asks for are left to the learner.
  final ReviewRun? review;

  /// Cards in the review that were forgotten too often. They are taught again before being asked.
  final Set<String> reteach;
  final void Function(CourseMove move)? onRetaught;

  /// Looks at wrong moves the course says nothing about. Null when there is no engine.
  final MoveJudge? judge;

  /// Saves how a move was answered. Lessons report only the last pass, played from memory.
  final void Function(CourseMove move, Answer answer) onAnswer;

  /// The gap between moves played automatically.
  final Duration pause;
  final DateTime Function() _clock;
  final LineTrainer _trainer;

  late final ChessboardController board;
  LessonStage stage;
  MoveFeedback? feedback;

  /// 0: no hint asked for. 1: the piece is marked. 2: the move is shown.
  int hintLevel = 0;
  int answered = 0;
  int answeredCleanly = 0;

  late Position _position;
  Move? _lastMove;

  /// Goes back to where every pass begins.
  void _toStart() {
    _position = chapter.from == 0 ? Chess.initial : chapter.moves[chapter.from].before;
    _lastMove = chapter.from == 0 ? null : Move.parse(chapter.moves[chapter.from - 1].uci);
  }

  DateTime? _askedAt;
  bool _busy = false;
  bool _disposed = false;

  CourseMove? get asked => stage == LessonStage.playing && !_busy ? _trainer.current : null;
  Help get help => _trainer.help;
  int get pass => _trainer.pass;
  int get passes => _trainer.passes.length;

  /// The index of the next move, for the line strip.
  int get index => stage == LessonStage.done ? chapter.moves.length : _trainer.index;

  /// Moves whose names may be shown. Hiding the rest keeps the strip from giving answers away.
  int get revealed => _trainer.help == Help.shown ? chapter.moves.length : index;

  /// Whether the reason for the coming move should be on screen before it is played.
  bool get isReteaching => review != null && _trainer.help == Help.shown;

  bool get showsAnswer => asked != null && (help == Help.shown || hintLevel == 2);

  /// Squares and arrows to draw for the move being asked.
  (Square? piece, CourseMove? move) get pointer {
    final move = asked;
    if (move == null) return (null, null);
    if (showsAnswer) return (null, move);
    if (help == Help.piece || hintLevel == 1) return (Square.parse(move.uci.substring(0, 2)), null);
    return (null, null);
  }

  void begin() {
    stage = LessonStage.playing;
    unawaited(_advance());
  }

  void hint() {
    if (asked == null || hintLevel >= 2) return;
    // The piece is already marked on the second pass, so the first hint there shows the move.
    hintLevel = help == Help.piece ? 2 : hintLevel + 1;
    _trainer.useHint();
    notifyListeners();
  }

  void play(Move move) {
    final expected = asked;
    if (expected == null) return;
    // Read before the trainer steps on, which may change the amount of help.
    final counts = help == Help.none && (review?.asked.contains(expected.card) ?? true);
    final retaught = isReteaching;
    final played = _position.makeSan(_position.normalizeMove(move)).$2;
    final outcome = _trainer.tryMove(move, took: _clock().difference(_askedAt!));
    feedback = MoveFeedback(outcome.result, outcome.explained, played: played);
    if (outcome.result != TryResult.correct) {
      feel.heavy();
      if (outcome.result == TryResult.wrong && judge != null) {
        unawaited(_showWhatItAllows(move, played));
      } else {
        _tryAgain();
      }
      return;
    }
    feel.light();
    final answer = outcome.answer!;
    if (counts) {
      answered++;
      if (answer.wrongTries == 0 && !answer.usedHint) answeredCleanly++;
      onAnswer(expected, answer);
    } else if (retaught) {
      onRetaught?.call(expected);
    }
    // The opponent moves next, so the board must stop accepting moves right away.
    _busy = true;
    _show(expected);
    unawaited(_advance());
  }

  /// Leaves the wrong move on the board, asks the engine about it, and plays the punishment.
  Future<void> _showWhatItAllows(Move move, String played) async {
    final started = _clock();
    _busy = true;
    final after = _position.play(_position.normalizeMove(move));
    board.updatePosition(boardData(after, lastMove: move));
    notifyListeners();
    final judgement = await judge!.judge(_position, move);
    if (_disposed) return;
    if (judgement != null && judgement.isGood) {
      _trainer.forgive();
      feedback = MoveFeedback(TryResult.alternative, null, played: played);
      // Waiting for the engine is not thinking time.
      _askedAt = _askedAt!.add(_clock().difference(started));
    } else if (judgement != null && judgement.isPunished) {
      feedback = MoveFeedback(TryResult.wrong, null, played: played, judgement: judgement);
      board.updatePosition(boardData(after.play(judgement.reply!), lastMove: judgement.reply));
      notifyListeners();
      await Future<void>.delayed(pause * 3);
      if (_disposed) return;
    }
    _busy = false;
    _tryAgain();
  }

  /// Puts the piece back where it came from and waits for another try.
  void _tryAgain() {
    if (feedback!.result == TryResult.wrong && hintLevel < 2 && ++_misses >= 2) hintLevel = 2;
    board.updatePosition(_gameData());
    notifyListeners();
  }

  int _misses = 0;

  Future<void> _advance() async {
    _busy = true;
    hintLevel = 0;
    _misses = 0;
    notifyListeners();
    final passBefore = _trainer.pass;
    while (!_disposed) {
      if (_isOver) {
        stage = LessonStage.done;
        feel.play(Sound.done);
        _busy = false;
        notifyListeners();
        return;
      }
      if (_onlyRetaughtLeft) _trainer.endPass();
      // A new pass starts from the first position again.
      final start = chapter.moves[chapter.from].fenBefore;
      if (_trainer.index == chapter.from && _position.fen != start) {
        await Future<void>.delayed(pause * 2);
        if (_disposed) return;
        _toStart();
        feedback = null;
        board.updatePosition(_gameData());
        notifyListeners();
      }
      final next = _trainer.current!;
      if (!_playsItself(next)) break;
      await Future<void>.delayed(pause);
      if (_disposed) return;
      if (next.mover == chapter.side) {
        _trainer.tryMove(Move.parse(next.uci)!);
      } else {
        _trainer.passOpponentMove();
      }
      _show(next);
      notifyListeners();
    }
    if (_disposed) return;
    _busy = false;
    if (_trainer.pass != passBefore) feedback = null;
    _askedAt = _clock();
    board.updatePosition(_gameData());
    notifyListeners();
  }

  bool get _isOver =>
      _trainer.isFinished || (review != null && !isReteaching && _trainer.index > review!.lastPly);

  /// Whether the teaching pass of a review has passed its last move.
  bool get _onlyRetaughtLeft =>
      isReteaching &&
      !chapter.learnerMoves.any((m) => m.ply >= _trainer.index && reteach.contains(m.card));

  bool _playsItself(CourseMove move) {
    if (move.mover != chapter.side) return true;
    if (review != null) return !(isReteaching ? reteach : review!.asked).contains(move.card);
    return _trainer.pass == 0 && move.ply < chapter.startAt;
  }

  void _show(CourseMove move) {
    final played = Move.parse(move.uci)!;
    _position = _position.play(_position.normalizeMove(played));
    _lastMove = played;
    board.updatePosition(_gameData());
  }

  GameData _gameData() =>
      boardData(_position, lastMove: _lastMove, player: asked == null ? null : chapter.side);

  @override
  void dispose() {
    _disposed = true;
    board.dispose();
    super.dispose();
  }
}
