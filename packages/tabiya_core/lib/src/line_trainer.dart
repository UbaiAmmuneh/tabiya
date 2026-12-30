import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'memory.dart';
import 'taught_moves.dart';

/// How much help the learner gets. Each pass over a line removes some.
enum Help {
  /// The move and its reason are shown first.
  shown,

  /// Only the piece to move is highlighted.
  piece,

  /// No help.
  none,
}

enum TryResult {
  correct,

  /// A good move that is not the one being taught. Not an error.
  alternative,

  /// A mistake the course explains.
  knownMistake,
  wrong,
}

class TryOutcome {
  const TryOutcome(this.result, {this.explained, this.answer});

  final TryResult result;

  /// How the move was found, for grading. Set only when [result] is correct.
  final Answer? answer;

  /// The course's note on the move that was played, if it has one.
  final CourseMove? explained;
}

/// Runs the learner through one chapter: shown, then with a hint, then from memory.
///
/// Holds no timers and no widgets. The screen plays [opponentMoves] with whatever animation it
/// likes, then waits for the learner and calls [tryMove].
class LineTrainer {
  LineTrainer(
    this.chapter, {
    this.passes = const [Help.shown, Help.piece, Help.none],
    TaughtMoves? taught,
  }) : _taught = taught ?? TaughtMoves.none,
       assert(passes.isNotEmpty),
       _index = chapter.from;

  final Chapter chapter;
  final List<Help> passes;
  final TaughtMoves _taught;

  int _pass = 0;
  int _index;
  int _wrongTries = 0;
  bool _usedHint = false;
  final Map<String, int> _errors = {};

  int get pass => _pass;
  int get index => _index;
  bool get isFinished => _pass >= passes.length;
  Help get help => passes[_pass.clamp(0, passes.length - 1)];

  /// How far through the whole session the learner is, from 0 to 1.
  double get progress {
    if (isFinished) return 1;
    final length = chapter.moves.length - chapter.from;
    return (_pass * length + _index - chapter.from) / (passes.length * length);
  }

  CourseMove? get current =>
      isFinished || _index >= chapter.moves.length ? null : chapter.moves[_index];

  bool get isLearnerTurn => current?.mover == chapter.side;

  /// Moves to play automatically before the learner is asked for something.
  ///
  /// On the first pass this includes the learner's own moves from earlier chapters, so a new
  /// branch starts with its context and not in the middle of nowhere.
  List<CourseMove> takeAutomaticMoves() {
    final result = <CourseMove>[];
    while (current != null) {
      final move = current!;
      final review = _pass == 0 && _index < chapter.startAt;
      if (move.mover == chapter.side && !review) break;
      result.add(move);
      _step();
    }
    return result;
  }

  /// Steps over a move the opponent plays, for screens that pace moves one at a time.
  void passOpponentMove() {
    if (current == null || current!.mover == chapter.side) {
      throw StateError('It is not the opponent\'s turn');
    }
    _step();
  }

  /// Marks help as used for the current move, which lowers its grade.
  void useHint() => _usedHint = true;

  /// Checks a move the learner made after thinking for [took].
  TryOutcome tryMove(Move move, {Duration took = Duration.zero}) {
    final expected = current;
    if (expected == null || expected.mover != chapter.side) {
      throw StateError('It is not the learner\'s turn');
    }
    if (expected.matches(move)) {
      if (_wrongTries > 0 || _usedHint) {
        _errors.update(expected.card, (n) => n + 1, ifAbsent: () => 1);
      }
      final answer = Answer(wrongTries: _wrongTries, usedHint: _usedHint, took: took);
      _step();
      return TryOutcome(TryResult.correct, explained: expected, answer: answer);
    }
    for (final other in expected.alternatives) {
      if (!other.matches(move)) continue;
      if (other.verdict == MoveVerdict.mistake) {
        _wrongTries++;
        return TryOutcome(TryResult.knownMistake, explained: other);
      }
      return TryOutcome(TryResult.alternative, explained: other);
    }
    final elsewhere = _taught.instead(expected, move);
    if (elsewhere != null) return TryOutcome(TryResult.alternative, explained: elsewhere);
    _wrongTries++;
    return const TryOutcome(TryResult.wrong);
  }

  /// Takes back the last wrong try, once the engine has found that the move was good after all.
  void forgive() {
    if (_wrongTries > 0) _wrongTries--;
  }

  /// Leaves out the rest of this pass.
  void endPass() {
    if (isFinished) return;
    _index = chapter.moves.length - 1;
    _step();
  }

  /// Moves that needed help or a second try, so the screen can offer to repeat them.
  Set<String> get shakyCards => _errors.keys.toSet();

  void _step() {
    _index++;
    _wrongTries = 0;
    _usedHint = false;
    if (_index >= chapter.moves.length) {
      _pass++;
      _index = chapter.from;
    }
  }
}
