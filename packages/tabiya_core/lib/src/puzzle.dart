import 'dart:math';

import 'package:dartchess/dartchess.dart';

/// What came of a move in a puzzle.
enum PuzzleTry {
  wrong,

  /// Right, and the other side answers it.
  right,

  /// Right, and it was the last one.
  solved,
}

/// Checks the moves of someone solving a puzzle.
///
/// Puzzles come from Lichess: the first move belongs to the opponent, and shows what there is to
/// answer. From then on every other move is the learner's.
class PuzzleSolver {
  PuzzleSolver({required String fen, required List<String> moves})
    : assert(moves.length.isEven, 'a puzzle ends with a move by its solver'),
      start = Chess.fromSetup(Setup.parseFen(fen)),
      _moves = [for (final uci in moves) Move.parse(uci)!] {
    _position = start.play(opening);
  }

  /// The position before the opponent's move.
  final Position start;
  final List<Move> _moves;
  late Position _position;
  int _next = 1;

  /// Wrong moves so far. The first one already fails the puzzle, but it can still be finished.
  int misses = 0;
  bool _usedHint = false;

  Move get opening => start.normalizeMove(_moves.first);
  Side get side => start.turn.opposite;
  Position get position => _position;
  bool get isSolved => _next >= _moves.length;

  /// Solved so far without a wrong move or a hint.
  bool get isClean => misses == 0 && !_usedHint;

  /// The move that is asked for, or null when there is nothing left.
  Move? get expected => isSolved ? null : _position.normalizeMove(_moves[_next]);

  Move hint() {
    _usedHint = true;
    return expected!;
  }

  /// Tries a move by the learner. After [PuzzleTry.right] the answer comes from [reply].
  PuzzleTry tryMove(Move move) {
    final played = _position.normalizeMove(move);
    final after = _position.play(played);
    // Any mate ends the game, so it solves the puzzle whichever one its author had in mind.
    if (after.isCheckmate) {
      _position = after;
      _next = _moves.length;
      return PuzzleTry.solved;
    }
    if (played != expected) {
      misses++;
      return PuzzleTry.wrong;
    }
    _position = after;
    _next++;
    return isSolved ? PuzzleTry.solved : PuzzleTry.right;
  }

  /// Plays the opponent's answer and returns it.
  Move reply() {
    final move = _position.normalizeMove(_moves[_next++]);
    _position = _position.play(move);
    return move;
  }
}

/// How hard a puzzle the learner can solve half of the time, on the scale of Lichess puzzles.
///
/// It is kept apart from the rating against the bots. People rate several hundred points higher in
/// puzzles than in games, because a puzzle tells them that there is something to find.
class PuzzleRating {
  const PuzzleRating({this.value = start, this.solved = 0});

  static const start = 800.0;

  /// The easiest and the hardest puzzles in the app.
  static const lowest = 400.0;
  static const highest = 2800.0;

  final double value;

  /// Rated puzzles tried so far.
  final int solved;

  /// Below this many the rating is still finding its place.
  static const settledAfter = 20;
  bool get isSettled => solved >= settledAfter;

  PuzzleRating after({required int puzzle, required bool wasRight}) {
    final step = solved < settledAfter ? 64 : (solved < 60 ? 32 : 20);
    final change = step * ((wasRight ? 1 : 0) - chanceToSolve(value, puzzle));
    return PuzzleRating(value: (value + change).clamp(lowest, highest), solved: solved + 1);
  }
}

double chanceToSolve(double rating, num puzzle) => 1 / (1 + pow(10, (puzzle - rating) / 400));

/// The difficulty of the next puzzle in a run that gets harder, for storm and streak.
///
/// It begins well below the learner's rating, so that a run has a flying start.
int runDifficulty({required double rating, required int solved}) =>
    (max(PuzzleRating.lowest, rating - 500) + solved * 30)
        .clamp(PuzzleRating.lowest, PuzzleRating.highest)
        .round();

/// A run against the clock.
class Storm {
  const Storm({this.solved = 0, this.misses = 0, this.left = length});

  static const length = Duration(minutes: 3);

  /// What a wrong move costs, so that guessing does not pay.
  static const penalty = Duration(seconds: 10);

  final int solved;
  final int misses;
  final Duration left;

  bool get isOver => left <= Duration.zero;

  Storm tick(Duration passed) => _with(left: left - passed);
  Storm solve() => _with(solved: solved + 1);
  Storm miss() => _with(misses: misses + 1, left: left - penalty);

  Storm _with({int? solved, int? misses, Duration? left}) => Storm(
    solved: solved ?? this.solved,
    misses: misses ?? this.misses,
    left: left == null || !left.isNegative ? left ?? this.left : Duration.zero,
  );
}
