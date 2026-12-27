import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  test('packed moves come back unchanged', () {
    final moves = [
      const MoveStats('e2e4', [
        MoveCount(1, 2, 3),
        MoveCount(127, 128, 129),
        MoveCount(1000000, 0, 5),
        MoveCount.zero,
      ]),
      const MoveStats('a7a8q', [
        MoveCount.zero,
        MoveCount.zero,
        MoveCount(7, 0, 0),
        MoveCount.zero,
      ]),
      const MoveStats('h8h1', [MoveCount(9, 9, 9), MoveCount.zero, MoveCount.zero, MoveCount.zero]),
    ];
    final copy = unpackMoves(packMoves(moves));
    expect(copy.map((m) => m.uci), ['e2e4', 'a7a8q', 'h8h1']);
    for (var i = 0; i < moves.length; i++) {
      for (final band in RatingBand.values) {
        final (a, b) = (moves[i].bands[band.index], copy[i].bands[band.index]);
        expect((b.white, b.draws, b.black), (a.white, a.draws, a.black));
      }
    }
  });

  test('ratings fall into the right band', () {
    expect(RatingBand.of(400), RatingBand.under1200);
    expect(RatingBand.of(1200), RatingBand.from1200);
    expect(RatingBand.of(1999.5), RatingBand.from1600);
    expect(RatingBand.of(2900), RatingBand.from2000);
  });

  test('nearby positions get different hashes', () {
    const start = 'rnbqkbnr/pppppppp/8/8/8/8/PPPPPPPP/RNBQKBNR w KQkq -';
    final hashes = {
      positionHash(start),
      positionHash(start.replaceFirst(' w ', ' b ')),
      positionHash(start.replaceFirst('KQkq', 'KQk')),
    };
    expect(hashes, hasLength(3));
    // The app and the builder must agree on this number forever.
    expect(positionHash(''), isNot(0));
  });
}
