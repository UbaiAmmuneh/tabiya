import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

Position _at(String fen) => Chess.fromSetup(Setup.parseFen(fen));

/// The gain a line of UCI moves proves for the side to move.
Gain? _gain(String fen, String line, {Score? score}) =>
    provenGain(_at(fen), line.split(' '), score: score);

void main() {
  test('a piece nobody guards', () {
    final gain = _gain('4k3/8/8/3n4/8/8/3R4/4K3 w - - 0 1', 'd2d5 e8e7');
    expect(gain, isA<WinsPiece>());
    gain as WinsPiece;
    expect((gain.piece, gain.square, gain.isFree), (Role.knight, Square.d5, true));
    expect(gain.move, 'Rxd5');
  });

  test('a bad trade is called a trade', () {
    // The rook on d5 is guarded, but only a bishop is given for it.
    final gain = _gain('4k3/8/4p3/3r4/8/1B6/8/4K3 w - - 0 1', 'b3d5 e6d5');
    expect(gain, isA<WinsExchange>());
    gain as WinsExchange;
    expect((gain.won, gain.given), (Role.rook, Role.bishop));
  });

  test('an even trade proves nothing', () {
    expect(_gain('4k3/8/4p3/3b4/8/1B6/8/4K3 w - - 0 1', 'b3d5 e6d5'), isNull);
  });

  test('a fork names what it attacks and what it wins', () {
    final gain = _gain('r3k3/8/8/1N6/8/8/8/4K3 w - - 0 1', 'b5c7 e8d7 c7a8');
    expect(gain, isA<Forks>());
    gain as Forks;
    expect((gain.by, gain.won), (Role.knight, Role.rook));
    expect(gain.targets, [Role.king, Role.rook]);
  });

  test('a fork that wins nothing is not one', () {
    // The rook is guarded by the queen, and the knight is taken.
    expect(_gain('r3k3/3q4/8/1N6/8/8/8/4K3 w - - 0 1', 'b5c7 d7c7'), isNull);
  });

  test('a skewer and a pin', () {
    final skewer = _gain('8/6R1/8/6Kp/8/5k2/5P1r/8 b - - 1 42', 'h2g2 g5f6 g2g7');
    expect(skewer, isA<Skewers>());
    expect((skewer! as Skewers).won, Role.rook);
    final pin = _gain('6k1/5pp1/3r3p/8/8/2B5/8/3R2K1 b - - 0 1', 'd6d1');
    // Taking a rook for nothing is a capture, whatever else it lines up with.
    expect(pin, isA<WinsPiece>());
    final real = _gain('8/3b4/2p2p1p/1p2P3/1Pp1k2P/2P2NP1/4KP2/8 b - - 0 35', 'd7g4 e5f6 g4f3');
    expect(real, isA<Pins>());
    expect(((real! as Pins).pinned, (real as Pins).behind), (Role.knight, Role.king));
  });

  test('mate comes before everything else', () {
    final gain = _gain('6k1/5ppp/8/8/8/8/5PPP/3R2K1 w - - 0 1', 'd1d8', score: const Score.mate(1));
    expect(gain, isA<Mates>());
    expect((gain! as Mates).move, 'Rd8#');
  });

  test('castling, en passant and nonsense do not confuse it', () {
    expect(_gain('4k3/8/8/8/8/8/8/4K2R w K - 0 1', 'e1g1 e8e7 f1e1'), isNull);
    final enPassant = _gain('4k3/8/8/3pP3/8/8/8/4K3 w - d6 0 1', 'e5d6 e8d7')! as WinsPiece;
    expect((enPassant.piece, enPassant.square), (Role.pawn, Square.d5));
    final lostAgain = _gain('4k3/8/8/3pP3/8/8/8/4K3 w - d6 0 1', 'e5d6 e8d7 e1e2 d7d6');
    expect(lostAgain, isNull, reason: 'the pawn is lost again, so nothing was won');
    expect(_gain('4k3/8/8/8/8/8/8/4K2R w K - 0 1', 'a1a8 nonsense'), isNull);
    expect(provenGain(Chess.initial, const []), isNull);
  });

  test('says whether the opponent gets something or the learner missed it', () {
    // White steps out of the check, and the bishop is given up on e1.
    final before = _at('4k3/8/8/8/7b/8/3R4/4K1N1 w - - 0 1');
    final allows = explain(
      before: before,
      played: Move.parse('e1f1')!,
      best: ['e1d1'],
      reply: ['h4e1'],
    );
    expect(allows, isNull, reason: 'no gain is proven by a move that only offers a piece');
    final quiet = _at('4k3/8/8/3n4/8/8/3R4/4K3 w - - 0 1');
    final missed = explain(
      before: quiet,
      played: Move.parse('e1f1')!,
      best: ['d2d5', 'e8e7'],
      reply: ['d5f6'],
    );
    expect(missed!.isMissed, isTrue);
    expect(missed.gain.move, 'Rxd5');
    final hangs = explain(
      before: quiet,
      played: Move.parse('d2d4')!,
      best: ['d2d5'],
      reply: ['d5e3'],
    );
    expect(hangs!.isMissed, isTrue);
  });

  test('taking back is a trade, not a gift', () {
    // Queen takes knight, pawn takes queen: a queen for a knight.
    final before = _at('4k3/8/4p3/3n4/8/8/3Q4/4K3 w - - 0 1');
    final reason = explain(
      before: before,
      played: Move.parse('d2d5')!,
      best: ['d2d4'],
      reply: ['e6d5'],
    )!;
    expect(reason.isMissed, isFalse);
    final trade = reason.gain as WinsExchange;
    expect((trade.won, trade.given), (Role.queen, Role.knight));
    // An even trade that is bad for another reason proves nothing.
    final even = explain(
      before: _at('4k3/8/4p3/3n4/8/1B6/8/4K3 w - - 0 1'),
      played: Move.parse('b3d5')!,
      best: ['b3a4', 'e8e7'],
      reply: ['e6d5'],
    );
    expect(even, isNull);
  });

  test('a loss that no move could avoid is not blamed on the move', () {
    // The black knight forks king and rook, so the rook is lost whatever White does.
    final before = _at('4k3/8/8/8/8/8/2n5/R3K3 w - - 0 1');
    Reason? after(String played, {required List<String> best}) =>
        explain(before: before, played: Move.parse(played)!, best: best, reply: ['c2a1']);
    expect(after('e1f1', best: ['e1d2', 'c2a1']), isNull);
    // Had there been a way out, it would be.
    expect(after('e1f1', best: ['e1d1', 'c2e3', 'd1e2'])!.gain, isA<WinsPiece>());
  });

  test('a mate that was coming anyway is not blamed on the move', () {
    final before = _at('7k/8/8/8/8/6r1/r7/7K w - - 0 1');
    expect(before.legalMoves.values.every((m) => m.isEmpty), isTrue);
    final late = _at('7k/8/8/8/8/1r6/r7/6K1 w - - 0 1');
    final reason = explain(
      before: late,
      played: Move.parse('g1h1')!,
      best: ['g1f1', 'b3b1'],
      reply: ['b3b1'],
      bestScore: const Score.mate(-1),
      replyScore: const Score.mate(1),
    );
    expect(reason, isNull);
  });

  group('a piece that was just taken', () {
    /// Black answers 4. Bxc6 with 4... h6 instead of taking back.
    final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1b5', 'a7a6', 'b5c6', 'h7h6']);
    Reason? reason({required bool isKnown}) => explain(
      before: game.positions[7],
      played: Move.parse('h7h6')!,
      best: ['d7c6', 'e1g1', 'g8f6'],
      reply: ['c6a4', 'd7d6', 'e1g1'],
      justLost: isKnown ? takenBy(game.positions[6], game.moves[6]) : null,
    );

    test('is found, with the square', () {
      expect(takenBy(game.positions[6], 'b5c6'), (Role.knight, Square.c6));
      expect(takenBy(game.positions[5], 'a7a6'), isNull);
      // En passant, where the pawn does not stand on the square it is taken on.
      expect(takenBy(_at('4k3/8/8/3pP3/8/8/8/4K3 w - d6 0 1'), 'e5d6'), (Role.pawn, Square.d6));
    });

    test('is taken back, not won for nothing', () {
      expect(reason(isKnown: false)!.gain, isA<WinsPiece>());
      final known = reason(isKnown: true)!;
      expect(known.isMissed, isTrue);
      final gain = known.gain as TakesBack;
      expect((gain.move, gain.won, gain.lost), ('dxc6', Role.bishop, Role.knight));
    });

    test('counts only as far as the exchange on that square was lost', () {
      (Role, Square)? lost(String fen, String moves) {
        final game = ChessGame(startFen: fen, moves: moves.split(' '));
        return stillLost(game.positions, game.moves, game.length);
      }

      // Knights were traded, and White is still a pawn down.
      expect(lost(Chess.initial.fen, 'e2e4 e7e5 g1f3 b8c6 d2d4 c6d4 f3d4 e5d4'), (
        Role.pawn,
        Square.d4,
      ));
      // An even trade leaves nothing to take back, also of a bishop for a knight.
      const trade = '4k2r/pp3p1p/4p3/3n4/3Q4/2N5/PP3PPP/4K3 w - - 0 1';
      expect(lost(trade, 'c3d5 e6d5'), isNull);
      expect(lost(trade.replaceFirst('3n4', '3b4'), 'c3d5 e6d5'), isNull);
      // A knight and a bishop for a rook: true to say of no single piece.
      const uneven = '3rk3/8/4p3/3N4/2B5/8/8/3K4 b - - 0 1';
      expect(lost(uneven, 'd8d5 c4d5 e6d5'), (Role.king, Square.d5));
      expect(lost(uneven, 'd8d5'), (Role.knight, Square.d5));
      expect(lost(uneven, 'e8f8'), isNull);
    });

    test('hides nothing that hangs after an even trade', () {
      final game = ChessGame(
        startFen: '4k2r/pp3p1p/4p3/3n4/3Q4/2N5/PP3PPP/4K3 w - - 0 1',
        moves: ['c3d5', 'e6d5', 'h2h3'],
      );
      final evals = [
        const PositionEval(Score.centipawns(0), ['c3d5']),
        const PositionEval(Score.centipawns(0), ['e6d5']),
        const PositionEval(Score.centipawns(900), ['d4h8', 'e8e7']),
        const PositionEval(Score.centipawns(0), ['h8g8']),
      ];
      final gain = reviewGame(game, evals).moves.last.reason!.gain as WinsPiece;
      expect((gain.move, gain.piece), ('Qxh8+', Role.rook));
    });
  });
}
