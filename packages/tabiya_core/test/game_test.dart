import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  group('a game', () {
    test('keeps moves the way engines write them, castling included', () {
      final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4', 'f8c5']);
      expect(game.play(Move.parse('e1h1')!), isTrue);
      expect(game.moves.last, 'e1g1');
      expect(game.names.last, 'O-O');
      expect(ChessGame(moves: game.moves).position.fen, game.position.fen);
      expect(game.positions, hasLength(8));
    });

    test('refuses illegal moves and damaged data', () {
      final game = ChessGame();
      expect(game.play(Move.parse('e2e5')!), isFalse);
      expect(game.length, 0);
      expect(() => ChessGame(moves: ['e2e4', 'e2e4']), throwsFormatException);
      expect(() => ChessGame(moves: ['rubbish']), throwsFormatException);
    });

    test('takes moves back, but not further than the start', () {
      final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3'])..takeBack(2);
      expect(game.moves, ['e2e4']);
      expect(game.names, ['e4']);
      expect(game.position.turn, Side.black);
      game.takeBack(5);
      expect(game.position.fen, Chess.initial.fen);
      expect(game.lastMove, isNull);
    });

    test('ends by mate, stalemate and too little material', () {
      expect(
        ChessGame(moves: ['f2f3', 'e7e5', 'g2g4', 'd8h4']).result,
        const GameResult(GameEnding.checkmate, winner: Side.black),
      );
      expect(
        ChessGame(startFen: '7k/5Q2/8/8/8/8/8/K7 b - - 0 1').result,
        const GameResult(GameEnding.stalemate),
      );
      expect(
        ChessGame(startFen: '7k/8/8/8/8/8/8/KB6 w - - 0 1').result,
        const GameResult(GameEnding.insufficientMaterial),
      );
      expect(ChessGame().result, isNull);
    });

    test('ends at the third repetition and after fifty moves without progress', () {
      final shuffle = ['g1f3', 'g8f6', 'f3g1', 'f6g8'];
      expect(ChessGame(moves: shuffle).result, isNull);
      expect(
        ChessGame(moves: [...shuffle, ...shuffle]).result,
        const GameResult(GameEnding.repetition),
      );
      final game = ChessGame(startFen: '7k/8/8/8/8/8/R7/K7 w - - 98 80');
      game.play(Move.parse('a2b2')!);
      expect(game.result, isNull);
      game.play(Move.parse('h8g8')!);
      expect(game.result, const GameResult(GameEnding.fiftyMoves));
    });

    test('running out of time only loses to a side that could mate', () {
      expect(ChessGame().onTimeout(Side.white).winner, Side.black);
      final bare = ChessGame(startFen: '7k/8/8/8/8/8/R7/K7 w - - 0 1');
      expect(bare.onTimeout(Side.white), const GameResult(GameEnding.timeout));
      expect(bare.onTimeout(Side.black).winner, Side.white);
    });

    test('scores for each side', () {
      const won = GameResult(GameEnding.resignation, winner: Side.black);
      expect((won.scoreFor(Side.black), won.scoreFor(Side.white)), (1, 0));
      expect(const GameResult(GameEnding.agreement).scoreFor(Side.white), 0.5);
    });
  });

  test('only positions that can be played are read', () {
    expect(readFen(' ${Chess.initial.fen} '), Chess.initial.fen);
    for (final bad in [
      '',
      'nonsense',
      '8/8/8/8/8/8/8/8 w - - 0 1',
      // White to move while Black is in check.
      '4k3/4R3/8/8/8/8/8/4K3 w - - 0 1',
      // Already checkmate.
      'rnb1kbnr/pppp1ppp/8/4p3/6Pq/5P2/PPPPP2P/RNBQKBNR w KQkq - 1 3',
      // Already a draw by the fifty-move rule.
      '4k3/8/8/8/8/8/4R3/4K3 w - - 100 90',
      // Castling with a king or a rook that is not at home.
      '4k3/8/8/8/8/8/8/5K1R w K - 0 1',
      '4k3/8/8/8/8/8/8/4K1R1 w G - 0 1',
    ]) {
      expect(readFen(bad), isNull, reason: bad);
    }
  });

  group('an engine may only see a position it does not refuse', () {
    /// Each of these makes Stockfish 19 end the app, or cannot arise.
    const refused = {
      'rnbqkbnr/pppppppp/8/8/8/3P4/PPPPPPPP/RNBQKBNR w KQkq - 0 1': (SetupFault.pawns, Side.white),
      '4k3/pppppppp/7p/8/8/8/8/4K3 b - - 0 1': (SetupFault.pawns, Side.black),
      '4k3/8/8/8/8/2N5/PPPPPPPP/RNBQKBNR w - - 0 1': (SetupFault.pieces, Side.white),
      '4k3/8/8/8/8/8/PPPPPPP1/QQQ1K3 w - - 0 1': (SetupFault.pieces, Side.white),
      'rrrr1b1k/bbbppppp/8/8/8/8/8/4K3 b - - 0 1': (SetupFault.pieces, Side.black),
      'P3k3/8/8/8/8/8/8/4K3 w - - 0 1': (SetupFault.pawnRows, Side.white),
      '4k3/8/8/8/8/8/8/p3K3 w - - 0 1': (SetupFault.pawnRows, Side.black),
      '8/8/8/8/8/8/8/8 w - - 0 1': (SetupFault.kings, Side.white),
      '4k2k/8/8/8/8/8/8/4K3 w - - 0 1': (SetupFault.kings, Side.black),
      '4k3/4R3/8/8/8/8/8/4K3 w - - 0 1': (SetupFault.check, Side.black),
      'k7/8/8/b3r3/8/3n4/8/4K3 w - - 0 1': (SetupFault.impossible, Side.white),
    };

    test('and every fault is named', () {
      for (final MapEntry(key: fen, value: (what, side)) in refused.entries) {
        expect(faultIn(Setup.parseFen(fen)), (what: what, side: side), reason: fen);
        expect(readFen(fen), isNull, reason: fen);
        expect(MoveTree.fromPgn('[FEN "$fen"]\n\n*'), isNull, reason: fen);
      }
    });

    test('but pieces that pawns have become are fine', () {
      for (final fen in [
        Chess.initial.fen,
        '4k3/8/8/8/8/8/PPPPPP2/QQQ1K3 w - - 0 1',
        '4k3/8/8/8/8/8/QQ6/QQQQKQQQ w - - 0 1',
        '4k3/8/8/8/8/2N5/PPPPPPP1/RNBQKBNR w KQ - 0 1',
      ]) {
        expect(faultIn(Setup.parseFen(fen)), isNull, reason: fen);
        expect(readFen(fen), fen, reason: fen);
      }
    });
  });

  group('clocks', () {
    final start = DateTime(2027);
    DateTime at(int seconds) => start.add(Duration(seconds: seconds));
    const control = TimeControl(Duration(seconds: 60), Duration(seconds: 5));

    test('start with the first move and add the increment after each one', () {
      final clock = GameClock(control);
      expect(clock.left(Side.white, at(100)), const Duration(seconds: 60));
      clock.moved(Side.white, at(100));
      expect(clock.left(Side.white, at(110)), const Duration(seconds: 60));
      expect(clock.left(Side.black, at(110)), const Duration(seconds: 50));
      clock.moved(Side.black, at(110));
      expect(clock.left(Side.black, at(130)), const Duration(seconds: 55));
      expect(clock.left(Side.white, at(130)), const Duration(seconds: 40));
    });

    test('say who ran out of time, and stand still when paused', () {
      final clock = GameClock(control)..moved(Side.white, at(0));
      expect(clock.flagged(at(59)), isNull);
      clock.pause(at(59));
      expect(clock.left(Side.black, at(500)), const Duration(seconds: 1));
      expect(clock.flagged(at(500)), isNull);
      clock.run(Side.black, at(500));
      expect(clock.flagged(at(501)), Side.black);
      expect(clock.left(Side.black, at(900)), Duration.zero);
    });

    test('do not gain time when the time of day is set back', () {
      final clock = GameClock(control)..moved(Side.white, at(100));
      expect(clock.left(Side.black, at(40)), const Duration(seconds: 60));
    });

    test('survive being saved', () {
      expect(TimeControl.parse('$control'), control);
      for (final bad in ['', '60', '60+', 'a+b', '0+5', '60+-1', '1+2+3']) {
        expect(TimeControl.parse(bad), isNull, reason: bad);
      }
    });
  });

  group('winning chances', () {
    const even = Score.centipawns(0);

    test('are even at zero, symmetric, and nearly certain with a mate', () {
      expect(winPercent(even), 50);
      const up = Score.centipawns(300);
      expect(winPercent(up) + winPercent(up.flipped), closeTo(100, 1e-9));
      expect(winPercent(up), closeTo(75.1, 0.1));
      expect(winPercent(const Score.mate(3)), closeTo(97.5, 0.1));
      expect(winPercent(const Score.mate(-3)), closeTo(2.5, 0.1));
    });

    test('label the same loss by how much it matters', () {
      expect(judgeLoss(even, const Score.centipawns(-40)), isNull);
      expect(judgeLoss(even, const Score.centipawns(-60)), MoveLabel.inaccuracy);
      expect(judgeLoss(even, const Score.centipawns(-120)), MoveLabel.mistake);
      expect(judgeLoss(even, const Score.centipawns(-200)), MoveLabel.blunder);
      // Two pawns less in a won position changes little.
      expect(judgeLoss(const Score.centipawns(900), const Score.centipawns(700)), isNull);
    });

    test('judge mates by what was lost with them', () {
      expect(judgeLoss(even, const Score.mate(-2)), MoveLabel.blunder);
      expect(judgeLoss(const Score.centipawns(-1200), const Score.mate(-2)), MoveLabel.inaccuracy);
      expect(judgeLoss(const Score.mate(2), even), MoveLabel.blunder);
      expect(judgeLoss(const Score.mate(2), const Score.centipawns(1200)), MoveLabel.inaccuracy);
      expect(judgeLoss(const Score.mate(2), const Score.mate(-1)), MoveLabel.blunder);
      // A slower mate is still a mate, and being mated sooner changes nothing.
      expect(judgeLoss(const Score.mate(2), const Score.mate(6)), isNull);
      expect(judgeLoss(const Score.mate(-6), const Score.mate(-1)), isNull);
    });

    test('accuracy falls with the chances given away', () {
      expect(moveAccuracy(50, 60), 100);
      expect(moveAccuracy(50, 50), 100);
      expect(moveAccuracy(50, 40), closeTo(64.6, 1));
      expect(moveAccuracy(97, 3), lessThan(1));
    });

    test('a perfect game is 100, and one blunder costs only the side that made it', () {
      final level = List.filled(21, 50.0);
      expect(gameAccuracy(level, isWhite: true), closeTo(100, 0.01));
      final blundered = [...level.take(11), ...List.filled(10, 5.0)];
      // The move from position 10 to 11 is White's sixth.
      expect(gameAccuracy(blundered, isWhite: true), lessThan(80));
      expect(gameAccuracy(blundered, isWhite: false), closeTo(100, 0.01));
      expect(gameAccuracy([50], isWhite: true), isNull);
      expect(gameAccuracy([50, 50], isWhite: false), isNull);
      expect(gameAccuracy([50, 10], isWhite: false, whiteStarts: false), closeTo(100, 0.01));
    });
  });

  group('the in-app rating', () {
    test('moves fast at first, then slowly', () {
      var rating = const PlayerRating();
      expect(rating.isSettled, isFalse);
      final first = rating.after(opponent: 800, score: 1).value - rating.value;
      for (var i = 0; i < 30; i++) {
        rating = rating.after(opponent: rating.value.round(), score: i.isEven ? 1 : 0);
      }
      expect(rating.isSettled, isTrue);
      final late = rating.after(opponent: rating.value.round(), score: 1).value - rating.value;
      expect(first, 60);
      expect(late, closeTo(12, 0.1));
    });

    test('settles near the level someone scores half against', () {
      var rating = const PlayerRating();
      for (var i = 0; i < 40; i++) {
        rating = rating.after(opponent: 1300, score: i.isEven ? 1 : 0);
      }
      expect(rating.value, closeTo(1300, 60));
    });

    test('has a floor', () {
      var rating = const PlayerRating();
      for (var i = 0; i < 100; i++) {
        rating = rating.after(opponent: 450, score: 0);
      }
      expect(rating.value, greaterThanOrEqualTo(100));
    });
  });
}
