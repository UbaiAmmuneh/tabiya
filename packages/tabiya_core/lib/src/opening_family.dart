import 'package:dartchess/dartchess.dart' show Side;

import 'course.dart';

/// The parts of the library, so that nobody has to look through fifty openings in one list.
enum OpeningFamily {
  e4e5(Side.white),
  e4Others(Side.white),
  d4(Side.white),
  otherFirst(Side.white),
  againstE4(Side.black),
  sicilian(Side.black),
  againstD4(Side.black),
  againstOthers(Side.black);

  const OpeningFamily(this.side);

  final Side side;

  /// Where [course] belongs, going by the first moves of its first line.
  static OpeningFamily of(Course course) {
    // An opening of the learner's own may be a single move long.
    final moves = course.chapters.first.moves;
    return switch ((course.side, moves.first.san, moves.elementAtOrNull(1)?.san)) {
      (Side.white, 'e4', 'e5') => e4e5,
      (Side.white, 'e4', _) => e4Others,
      (Side.white, 'd4', _) => d4,
      (Side.white, _, _) => otherFirst,
      (Side.black, 'e4', 'c5') => sicilian,
      (Side.black, 'e4', _) => againstE4,
      (Side.black, 'd4', _) => againstD4,
      (Side.black, _, _) => againstOthers,
    };
  }
}
