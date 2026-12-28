import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/src/facts.dart';
import 'package:test/test.dart';

void main() {
  Board board(String pieces) => Board.parseFen(pieces);
  Position position(String fen) => Chess.fromSetup(Setup.parseFen(fen));
  String names(SquareSet squares) =>
      (squares.squares.map((s) => s.name).toList()..sort()).join(' ');

  test('a pawn is judged by the pawns around it', () {
    // White: a2, c4, d4, d3. Black: b5, d6, c7, h7.
    final pawns = board('8/2p4p/3p4/1p6/2PP4/3P4/P7/8');
    expect(checkFact('isolated:a2', pawns), isNull);
    expect(checkFact('isolated:c4', pawns), isNotNull);
    expect(checkFact('doubled:d4', pawns), isNull);
    expect(checkFact('doubled:c4', pawns), isNotNull);
    expect(checkFact('passed:h7', pawns), isNull);
    expect(checkFact('passed:a2', pawns), contains('b5'));
    expect(checkFact('open:e', pawns), isNull);
    expect(checkFact('open:d', pawns), isNotNull);
    expect(checkFact('half-open:b=white', pawns), isNull);
    expect(checkFact('half-open:e=white', pawns), contains('fully open'));
  });

  test('a backward pawn has its neighbours ahead and cannot step up safely', () {
    // The Sicilian d6 pawn: e5 has gone ahead, c has been traded, White holds d5 with e4.
    final sicilian = board('8/1p3ppp/p2p4/4p3/4P3/8/PPP2PPP/8');
    expect(checkFact('backward:d6', sicilian), isNull);
    expect(checkFact('backward:b7', sicilian), isNotNull);
    expect(checkFact('not backward:b7', sicilian), isNull);
  });

  test('an outpost is held by a pawn and out of reach of enemy pawns', () {
    final held = board('8/pp3ppp/8/3N4/4P3/8/8/8');
    expect(checkFact('outpost:d5=white', held), isNull);
    expect(checkFact('outpost:d5=white', board('8/ppp2ppp/8/3N4/4P3/8/8/8')), contains('c7'));
    expect(checkFact('outpost:d5=white', board('8/pp3ppp/8/3N4/8/8/8/8')), contains('supports'));
  });

  test('pins, loose pieces and the state of the game', () {
    final pin = position('4k3/8/2n5/1B6/8/8/8/4K3 b - - 0 1');
    expect(checkFact('pinned:c6', pin.board, pin), isNull);
    expect(checkFact('loose:c6', pin.board, pin), isNull);
    final mate = position('R5k1/5ppp/8/8/8/8/8/4K3 b - - 0 1');
    expect(checkFact('mate', mate.board, mate), isNull);
    expect(checkFact('stalemate', mate.board, mate), isNotNull);
    final stuck = position('7k/5Q2/8/8/8/8/8/4K3 b - - 0 1');
    expect(checkFact('stalemate', stuck.board, stuck), isNull);
  });

  test('a fact that makes no sense is an error, not a false answer', () {
    final empty = board('8/8/8/8/8/8/8/8');
    for (final fact in [
      'backward:a7',
      'isolated:z9',
      'isolatd:a2',
      'mate',
      'open:ee',
      'value:king=4',
      'attacks:d4', //
      'not backward:a7',
    ]) {
      expect(() => checkFact(fact, empty), throwsFormatException, reason: fact);
    }
    final start = Chess.initial;
    expect(checkFact('legal:Nf3', start.board, start), isNull);
    expect(checkFact('legal:Nf3+', start.board, start), contains('should be written Nf3'));
    expect(() => checkFact('legal:Zz9', start.board, start), throwsFormatException);
  });

  test('values and material', () {
    final board = Chess.initial.board;
    expect(checkFact('value:rook=5', board), isNull);
    expect(checkFact('value:rook=3', board), isNotNull);
    expect(checkFact('ahead:white=0', board), isNull);
    expect(checkFact('light:a8', board), isNull);
    expect(checkFact('dark:a1', board), isNull);
  });

  test('squares follow from the rule', () {
    final rook = board('8/8/3p4/8/8/3R1P2/8/8');
    expect(names(squaresFor('moves d3', rook)), 'a3 b3 c3 d1 d2 d4 d5 d6 e3');
    expect(names(squaresFor('attacks d3', rook)), 'a3 b3 c3 d1 d2 d4 d5 d6 e3 f3');
    final pawn = board('8/8/8/8/8/3p1n2/4P3/8');
    expect(names(squaresFor('moves e2', pawn)), 'd3 e3 e4 f3');
    expect(names(squaresFor('moves e2', board('8/8/8/8/8/4n3/4P3/8'))), '');
    final castling = position('4k3/8/8/8/8/8/8/4K2R w K - 0 1');
    expect(names(squaresFor('moves e1', castling.board, castling)), 'd1 d2 e2 f1 f2 g1');
    expect(names(squaresFor('loose black', board('8/8/2n1p3/3p4/4N3/8/2R5/8'))), 'c6');
    expect(names(squaresFor('rank 4', rook)), 'a4 b4 c4 d4 e4 f4 g4 h4');
    expect(() => squaresFor('rank 9', rook), throwsFormatException);
    expect(() => squaresFor('moves a1', rook), throwsFormatException);
  });

  test('the fewest moves to visit every star', () {
    final knight = board('8/8/8/8/8/8/8/N7');
    expect(fewestMoves(knight, Square.a1, {Square.b3}), 1);
    expect(fewestMoves(knight, Square.a1, {Square.b2}), 4);
    expect(fewestMoves(knight, Square.a1, {Square.b3, Square.c2}), 3);
    final bishop = board('8/8/8/8/8/8/8/B7');
    expect(fewestMoves(bishop, Square.a1, {Square.a2}), isNull);
  });
}
