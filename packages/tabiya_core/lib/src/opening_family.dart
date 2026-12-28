import 'package:dartchess/dartchess.dart' show Side;

import 'course.dart';

/// The parts of the library, so that nobody has to look through fifty openings in one list.
enum OpeningFamily {
  e4e5(Side.white),
  e4Others(Side.white),
  otherFirst(Side.white),
  againstE4(Side.black),
  againstOthers(Side.black);

  const OpeningFamily(this.side);

  final Side side;

  /// Where [course] belongs, going by the first moves of its first line.
  static OpeningFamily of(Course course) {
    final moves = course.chapters.first.moves;
    final isE4 = moves.first.san == 'e4';
    if (course.side == Side.black) return isE4 ? againstE4 : againstOthers;
    if (!isE4) return otherFirst;
    return moves.length > 1 && moves[1].san == 'e5' ? e4e5 : e4Others;
  }
}
