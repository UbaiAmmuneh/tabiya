import 'dart:async';

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../ui/board.dart';

/// Drives one puzzle on the board: plays the opponent and checks the learner.
class PuzzleController extends ChangeNotifier {
  PuzzleController(
    this.puzzle, {
    DateTime Function()? clock,
    this.pause = const Duration(milliseconds: 450),
  }) : _clock = clock ?? DateTime.now,
       _solver = PuzzleSolver(fen: puzzle.fen, moves: puzzle.moves) {
    board = ChessboardController(game: boardData(_solver.start));
  }

  final Puzzle puzzle;
  final Duration pause;
  final DateTime Function() _clock;
  final PuzzleSolver _solver;
  late final ChessboardController board;

  Move? _lastMove;
  DateTime? _askedAt;
  bool _busy = true;
  bool _hasMoved = false;
  bool _disposed = false;

  /// How long the learner took, once the puzzle is solved.
  Duration took = Duration.zero;

  /// The name of the last wrong move, until another one is made.
  String? wrongMove;

  /// 0: no hint. 1: the piece is marked. 2: the move is shown.
  int hintLevel = 0;

  Side get side => _solver.side;
  bool get isSolved => _solver.isSolved;
  bool get isClean => _solver.isClean;
  int get misses => _solver.misses;
  bool get isAsking => !_busy && !isSolved;

  /// Whether the learner has already found a move of this puzzle.
  bool get hasMoved => _hasMoved;

  Position get position => _solver.position;

  /// The move that is asked for, or null when there is nothing left.
  Move? get expected => _solver.expected;
  String? get expectedSan => expected == null ? null : _solver.position.makeSan(expected!).$2;
  Answer get answer => Answer(wrongTries: misses, usedHint: hintLevel > 0 || !isClean, took: took);

  /// Squares and arrows to draw for the move being asked.
  (Square?, Move?) get pointer {
    final expected = isAsking ? _solver.expected : null;
    if (expected == null || hintLevel == 0) return (null, null);
    return hintLevel == 1 ? ((expected as NormalMove).from, null) : (null, expected);
  }

  /// Shows the position for a moment, then the move that has to be answered.
  Future<void> begin() async {
    await Future<void>.delayed(pause);
    if (_disposed) return;
    _lastMove = _solver.opening;
    _busy = false;
    _askedAt = _clock();
    _show();
  }

  void hint() {
    if (!isAsking || hintLevel >= 2) return;
    _solver.hint();
    hintLevel++;
    notifyListeners();
  }

  void play(Move move) {
    if (!isAsking) return;
    final position = _solver.position;
    final played = position.normalizeMove(move);
    final result = _solver.tryMove(move);
    if (result == PuzzleTry.wrong) {
      HapticFeedback.heavyImpact();
      wrongMove = position.makeSan(played).$2;
      _show();
      return;
    }
    HapticFeedback.lightImpact();
    wrongMove = null;
    hintLevel = 0;
    _hasMoved = true;
    _lastMove = played;
    if (result == PuzzleTry.solved) {
      took = _clock().difference(_askedAt!);
      _show();
    } else {
      unawaited(_answer());
    }
  }

  Future<void> _answer() async {
    _busy = true;
    _show();
    await Future<void>.delayed(pause);
    if (_disposed) return;
    _lastMove = _solver.reply();
    _busy = false;
    _show();
  }

  void _show() {
    board.updatePosition(
      boardData(_solver.position, lastMove: _lastMove, player: isAsking ? side : null),
    );
    notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    board.dispose();
    super.dispose();
  }
}
