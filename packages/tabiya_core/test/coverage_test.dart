import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  /// The key after [moves], written as names.
  String after(String moves) => positionKey(
    moves
        .split(' ')
        .where((m) => m.isNotEmpty)
        .fold<Position>(Chess.initial, (position, san) => position.play(position.parseSan(san)!)),
  );

  /// Moves with their games in the lowest and the highest band.
  MoveStats played(String uci, int low, [int high = 0]) =>
      MoveStats(uci, [MoveCount(low, 0, 0), MoveCount.zero, MoveCount.zero, MoveCount(high, 0, 0)]);

  final statistics = {
    after(''): [played('e2e4', 60, 10), played('d2d4', 40, 90)],
    after('e4'): [played('e7e5', 50), played('c7c5', 30), played('e7e6', 20)],
    after('e4 e5 Nf3'): [played('b8c6', 80), played('g8f6', 20)],
  };
  List<MoveStats> stats(String key) => statistics[key] ?? const [];

  List<CourseMove> known(Side side, List<String> pgns) => ownCourse(
    side: side,
    title: '',
    summary: '',
    lines: [for (final (i, pgn) in pgns.indexed) (id: i, title: '', pgn: pgn)],
  )!.chapters.expand((chapter) => chapter.learnerMoves).toList();

  Coverage cover(Side side, List<String> pgns, {RatingBand? band, int depth = 5}) =>
      coverageOf(side: side, known: known(side, pgns), stats: stats, band: band, depth: depth);

  test('a reply without an answer is a gap as large as the games that go there', () {
    final coverage = cover(Side.white, ['1. e4 e5 2. Nf3 Nc6 3. Bb5 *']);
    // Half the games are 1... e5, and in 80% of them the learner knows a third move.
    expect(coverage.share, closeTo(0.4, 1e-9));
    expect(coverage.gaps.map((gap) => gap.moves.last), ['c7c5', 'e7e6', 'g8f6']);
    expect(coverage.gaps.map((gap) => gap.share), [
      closeTo(0.3, 1e-9),
      closeTo(0.2, 1e-9),
      closeTo(0.1, 1e-9),
    ]);
  });

  test('gaps and answers make up everything', () {
    for (final side in Side.values) {
      final coverage = cover(side, ['1. e4 e5 2. Nf3 Nc6 3. Bb5 *']);
      final gaps = coverage.gaps.fold(0.0, (sum, gap) => sum + gap.share);
      expect(coverage.share + gaps, closeTo(1, 1e-9));
    }
  });

  test('counting stops at the given move', () {
    expect(cover(Side.white, ['1. e4 *'], depth: 1).share, 1);
    expect(cover(Side.white, ['1. e4 *'], depth: 2).share, 0);
  });

  test('Black answers first moves by how often each band plays them', () {
    expect(cover(Side.black, ['1. e4 e5 *'], depth: 1).share, closeTo(0.35, 1e-9));
    final low = cover(Side.black, ['1. e4 e5 *'], depth: 1, band: RatingBand.under1200);
    expect(low.share, closeTo(0.6, 1e-9));
    expect(low.gaps.single.moves, ['d2d4']);
    final high = cover(Side.black, ['1. e4 e5 *'], depth: 1, band: RatingBand.from2000);
    expect(high.share, closeTo(0.1, 1e-9));
    // Nobody from 1200 to 1599 is in these statistics, so everybody counts.
    final none = cover(Side.black, ['1. e4 e5 *'], depth: 1, band: RatingBand.from1200);
    expect(none.share, closeTo(0.35, 1e-9));
  });

  test('a second opening never lowers the figure', () {
    final one = cover(Side.white, ['1. e4 e5 2. Nf3 Nc6 3. Bb5 *']);
    final two = cover(Side.white, ['1. e4 e5 2. Nf3 Nc6 3. Bb5 *', '1. c4 *', '1. e4 e5 2. f4 *']);
    expect(two.share, greaterThanOrEqualTo(one.share));
  });

  test('of two known moves the better prepared one counts, whichever was learned first', () {
    // After 2. Nf3 the learner knows nothing more, after 2. f4 the statistics end.
    const lines = ['1. e4 e5 2. Nf3 *', '1. e4 e5 2. f4 *'];
    for (final pgns in [lines, lines.reversed.toList()]) {
      final coverage = cover(Side.white, pgns);
      expect(coverage.share, closeTo(0.5, 1e-9));
      expect(coverage.gaps.map((gap) => gap.moves.last), ['c7c5', 'e7e6']);
    }
  });

  test('someone who knows nothing has one gap: the first move', () {
    final white = coverageOf(side: Side.white, known: const [], stats: stats);
    expect(white.share, 0);
    expect(white.gaps.single.moves, isEmpty);
    final black = coverageOf(side: Side.black, known: const [], stats: stats);
    expect(black.gaps, hasLength(2));
  });
}
