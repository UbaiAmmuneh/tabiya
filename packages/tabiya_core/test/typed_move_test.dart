import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  const words = {
    'pawn': Role.pawn,
    'knight': Role.knight,
    'bishop': Role.bishop,
    'rook': Role.rook,
    'queen': Role.queen,
    'king': Role.king,
  };
  String? read(String text, {String moves = '', String? fen}) {
    var position = fen == null
        ? Chess.initial as Position
        : Position.setupPosition(Rule.chess, Setup.parseFen(fen));
    for (final san in moves.split(' ').where((m) => m.isNotEmpty)) {
      position = position.play(position.parseSan(san)!);
    }
    return readTypedMove(position, text, words: words)?.uci;
  }

  test('reads moves the way books, engines and people write them', () {
    for (final text in ['Nf3', 'nf3', 'NF3', 'g1f3', 'g1 f3', 'G1-F3', 'g1 to f3', 'knight f3']) {
      expect(read(text), 'g1f3', reason: text);
    }
    for (final text in ['e4', '1. e4', 'e2e4', 'pawn e4', 'E4', 'e4!']) {
      expect(read(text), 'e2e4', reason: text);
    }
  });

  test('reads captures and castling', () {
    for (final text in ['exd5', 'ed5', 'EXD5', 'e takes d5', 'e4d5', 'e4 takes d5']) {
      expect(read(text, moves: 'e4 d5'), 'e4d5', reason: text);
    }
    const castling = 'e4 e5 Nf3 Nc6 Bc4 Bc5';
    for (final text in ['O-O', '0-0', 'o-o', 'oo']) {
      final move = Move.parse(read(text, moves: castling) ?? '');
      expect(move, isA<NormalMove>().having((m) => m.from, 'from', Square.e1), reason: text);
    }
  });

  test('a small b is a pawn first, then a bishop', () {
    expect(read('bc4', moves: 'e4 e5'), 'f1c4');
    // Both the pawn on b3 and the bishop on f1 can take on c4.
    const both = 'rnbqkbnr/pp1ppppp/8/8/2p5/1P6/P1PP1PPP/RNBQKBNR w KQkq - 0 1';
    expect(read('bxc4', fen: both), 'b3c4');
    expect(read('Bxc4', fen: both), 'f1c4');
  });

  test('a pawn becomes a queen unless something else is typed', () {
    const fen = '8/P6k/8/8/8/8/8/K7 w - - 0 1';
    for (final text in ['a8', 'a8q', 'a8=Q', 'a7a8', 'pawn a8']) {
      expect(read(text, fen: fen), 'a7a8q', reason: text);
    }
    expect(read('a8n', fen: fen), 'a7a8n');
    expect(read('a8=R', fen: fen), 'a7a8r');
    expect(read('a7a8r', fen: fen), 'a7a8r');
  });

  test('what is no move here is not guessed at', () {
    for (final text in ['', ' ', 'e5', 'Ke2', 'hello', 'e2', 'knight', 'x', '1.', 'Nf9', 'oo']) {
      expect(read(text), isNull, reason: '"$text"');
    }
    // Two knights can go to d2.
    const two = '4k3/8/8/8/8/5N2/8/1N2K3 w - - 0 1';
    expect(read('Nd2', fen: two), isNull);
    expect(read('Nbd2', fen: two), 'b1d2');
    expect(read('nfd2', fen: two), 'f3d2');
  });
}
