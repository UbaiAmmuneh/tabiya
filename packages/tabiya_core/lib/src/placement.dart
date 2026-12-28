import 'dart:math';

import 'bots.dart';
import 'puzzle.dart';

/// What the learner says about themselves in the first run.
enum Experience {
  /// Does not know the rules yet.
  none(450),
  rules(750),
  club(1350),
  advanced(1850);

  const Experience(this.guess);

  /// A puzzle rating to begin with.
  final double guess;
}

/// Finds the learner's level in a dozen puzzles.
///
/// Every answer moves the most likely rating, and the next puzzle is chosen there, where the answer
/// says most. The first guess counts too, but only as much as an answer or two.
class Placement {
  Placement(this.experience);

  static const length = 12;

  /// How far off the first guess may easily be.
  static const _doubt = 450.0;

  final Experience experience;
  final List<(int puzzle, bool wasRight)> _answers = [];

  int get answered => _answers.length;
  bool get isDone => answered >= length;

  void answer({required int puzzle, required bool wasRight}) => _answers.add((puzzle, wasRight));

  /// The most likely rating so far.
  double get rating {
    const scale = ln10 / 400;
    var value = experience.guess;
    for (var round = 0; round < 40; round++) {
      var slope = (experience.guess - value) / (_doubt * _doubt);
      var bend = -1 / (_doubt * _doubt);
      for (final (puzzle, wasRight) in _answers) {
        final chance = chanceToSolve(value, puzzle);
        slope += scale * ((wasRight ? 1 : 0) - chance);
        bend -= scale * scale * chance * (1 - chance);
      }
      final step = (slope / bend).clamp(-200.0, 200.0);
      value -= step;
      if (step.abs() < 0.5) break;
    }
    return value.clamp(PuzzleRating.lowest, PuzzleRating.highest);
  }

  int get nextPuzzle => rating.round();

  PuzzleRating get result => PuzzleRating(value: rating, solved: answered);
}

/// About how strong a bot suits someone with this puzzle rating, on the scale of the bots.
double botRatingFor(double puzzleRating) => max(400, puzzleRating - 400);

/// The level that comes closest to it.
int botLevelFor(double puzzleRating) {
  final wanted = botRatingFor(puzzleRating);
  return botLevels
      .reduce((a, b) => (a.rating - wanted).abs() <= (b.rating - wanted).abs() ? a : b)
      .number;
}

/// The group of lessons to offer first.
String firstGroupFor(Experience experience, double puzzleRating) {
  if (experience == Experience.none) return 'rules';
  if (puzzleRating < 900) return 'first-skills';
  if (puzzleRating < 1500) return 'tactics';
  if (puzzleRating < 1900) return 'strategy';
  return 'calculation';
}
