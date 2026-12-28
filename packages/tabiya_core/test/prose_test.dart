import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  /// The positions of the trap 1. e4 e5 2. Nf3 Nc6 3. Bc4 Nd4 4. Nxe5.
  final path = <Position>[Chess.initial];
  for (final san in 'e4 e5 Nf3 Nc6 Bc4 Nd4 Nxe5'.split(' ')) {
    path.add(path.last.play(path.last.parseSan(san)!));
  }

  test('a correct line passes, even when the text pauses in the middle', () {
    const text =
        'This is the bait. 4...Qg5! hits the knight and g2. '
        'For example 5. Nxf7 Qxg2 6. Rf1 Qxe4+ 7. Be2 Nf3# is mate.';
    expect(checkProse(text, path), isEmpty);
  });

  test('a line may start again from an earlier move', () {
    expect(checkProse('Better is 4. Nxd4 exd4 5. O-O, or 4. c3.', path), isEmpty);
  });

  test('impossible moves, missing checks and false mates are found', () {
    expect(checkProse('4...Qg4 wins.', path).single, contains('cannot be played'));
    expect(checkProse('4...Qg5 5. Nxf7 Qxg2 6. Rf1 Qxe4', path).single, contains('Qxe4+'));
    expect(checkProse('4...Qg5 is mate', path).single, contains('not checkmate'));
    expect(checkProse('After 9. Nf3 all is well', path).single, contains('beyond'));
  });

  test('a file is called open only when no pawn stands on it', () {
    expect(checkProse('Use the open e-file.', path).single, contains('e-file is not open'));
    expect(checkProse('Open e-file for both', path), isNotEmpty);
    expect(checkProse('A half-open e-file. Half-open d-file.', path), isEmpty);
    // It counts from the moment the last pawn is gone, also inside a line that is only shown.
    var open = Chess.initial as Position;
    for (final san in 'e4 e5 d4 exd4'.split(' ')) {
      open = open.play(open.parseSan(san)!);
    }
    expect(
      checkProse('3. e5 d6 4. exd6 cxd6 and you have an open e-file.', [
        for (var n = 0; n < 4; n++) Chess.initial,
        open,
      ]),
      isEmpty,
    );
  });

  test('a move without a number has to be playable by its side', () {
    // Black's d-pawn is pinned by the bishop on b5.
    var pinned = Chess.initial as Position;
    for (final san in 'e4 e5 Nf3 Nc6 Bb5 Nd4 Nxd4 exd4'.split(' ')) {
      pinned = pinned.play(pinned.parseSan(san)!);
    }
    List<String> check(String text) => checkProse(text, path, loose: [pinned]);
    expect(check('Black answers ...d5 with an attack.').single, contains('...d5'));
    expect(check('Black answers ...Nf6, then ...Be7 and ...O-O.'), isEmpty);
    expect(check('Bring out the queen with Qg4 or castle with O-O.'), isEmpty);
    expect(check('Take with Nxd4.').single, contains('Nxd4'));
    expect(check('Your pawn goes from d2-d4 and the bishop to c4.'), isEmpty);
    expect(check('In 4...Qg5 5. Nxf7 Qxg2 the numbers say where it starts.'), isEmpty);
  });

  test('ordinary words and squares are not mistaken for moves', () {
    // A sentence may end with a square and the next one start with another.
    expect(checkProse('The bishop leans on c6. e4 is not under attack.', path), isEmpty);
    expect(checkProse('Castle, then push d3-d4 in about 10 moves. It eyes f7.', path), isEmpty);
  });
}
