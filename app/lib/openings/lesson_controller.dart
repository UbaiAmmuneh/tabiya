import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tabiya_core/tabiya_core.dart';

enum LessonStage { idea, playing, done }

/// What the panel under the board says about the last thing the learner did.
class Feedback {
  const Feedback(this.result, this.move);

  final TryResult result;

  /// The move being explained: the right one, or a sideline the course knows about.
  final CourseMove? move;
}

/// Drives one lesson or one review: plays the opponent, checks the learner, records answers.
class LessonController extends ChangeNotifier {
  LessonController({
    required this.chapter,
    required this.onAnswer,
    this.review,
    this.pause = const Duration(milliseconds: 550),
    DateTime Function()? clock,
  }) : _clock = clock ?? DateTime.now,
       _trainer = LineTrainer(chapter, passes: review == null ? _lessonPasses : const [Help.none]),
       stage = review == null ? LessonStage.idea : LessonStage.playing {
    board = ChessboardController(game: _gameData(Chess.initial, null));
  }

  static const _lessonPasses = [Help.shown, Help.piece, Help.none];

  final Chapter chapter;

  /// Set when this is a review. Only the moves it asks for are left to the learner.
  final ReviewRun? review;

  /// Saves how a move was answered. Lessons report only the last pass, played from memory.
  final void Function(CourseMove move, Answer answer) onAnswer;

  /// The gap between moves played automatically.
  final Duration pause;
  final DateTime Function() _clock;
  final LineTrainer _trainer;

  late final ChessboardController board;
  LessonStage stage;
  Feedback? feedback;

  /// 0: no hint asked for. 1: the piece is marked. 2: the move is shown.
  int hintLevel = 0;
  int answered = 0;
  int answeredCleanly = 0;

  Position _position = Chess.initial;
  Move? _lastMove;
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
    final counts = review == null ? help == Help.none : review!.asked.contains(expected.card);
    final outcome = _trainer.tryMove(move, took: _clock().difference(_askedAt!));
    feedback = Feedback(outcome.result, outcome.explained);
    if (outcome.result != TryResult.correct) {
      HapticFeedback.heavyImpact();
      // Puts the piece back where it came from.
      board.updatePosition(_gameData(_position, _lastMove));
      final failedTwice = outcome.result == TryResult.wrong && hintLevel < 2 && ++_misses >= 2;
      if (failedTwice) hintLevel = 2;
      notifyListeners();
      return;
    }
    HapticFeedback.lightImpact();
    final answer = outcome.answer!;
    if (counts) {
      answered++;
      if (answer.wrongTries == 0 && !answer.usedHint) answeredCleanly++;
      onAnswer(expected, answer);
    }
    // The opponent moves next, so the board must stop accepting moves right away.
    _busy = true;
    _show(expected);
    unawaited(_advance());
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
        _busy = false;
        notifyListeners();
        return;
      }
      // A new pass starts from the first position again.
      if (_trainer.index == 0 && _position.fen != Chess.initial.fen) {
        await Future<void>.delayed(pause * 2);
        if (_disposed) return;
        _position = Chess.initial;
        _lastMove = null;
        feedback = null;
        board.updatePosition(_gameData(_position, null));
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
    board.updatePosition(_gameData(_position, _lastMove));
    notifyListeners();
  }

  bool get _isOver => _trainer.isFinished || (review != null && _trainer.index > review!.lastPly);

  bool _playsItself(CourseMove move) {
    if (move.mover != chapter.side) return true;
    if (review != null) return !review!.asked.contains(move.card);
    return _trainer.pass == 0 && move.ply < chapter.startAt;
  }

  void _show(CourseMove move) {
    final played = Move.parse(move.uci)!;
    _position = _position.play(_position.normalizeMove(played));
    _lastMove = played;
    board.updatePosition(_gameData(_position, _lastMove));
  }

  GameData _gameData(Position position, Move? lastMove) => GameData(
    fen: position.fen,
    playerSide: asked == null
        ? PlayerSide.none
        : (chapter.side == Side.white ? PlayerSide.white : PlayerSide.black),
    sideToMove: position.turn,
    validMoves: makeLegalMoves(position),
    lastMove: lastMove,
    kingSquareInCheck: position.isCheck ? position.board.kingOf(position.turn) : null,
  );

  @override
  void dispose() {
    _disposed = true;
    board.dispose();
    super.dispose();
  }
}
