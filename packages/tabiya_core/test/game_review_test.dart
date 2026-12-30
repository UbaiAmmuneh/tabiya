import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

import 'fixtures.dart';

Course _course(String id) =>
    parseCourse(File('../../content/courses/$id.pgn').readAsStringSync()).course!;

final italian = _course('italian-game');
final ruy = _course('ruy-lopez');

PositionEval _eval(int centipawns, String line) =>
    PositionEval(Score.centipawns(centipawns), line.split(' '));

MoveStats _stats(String uci, {int strong = 0, int others = 0}) => MoveStats(uci, [
  MoveCount(others, 0, 0),
  MoveCount.zero,
  MoveCount.zero,
  MoveCount(strong, 0, 0),
]);

void main() {
  // The scholar's mate: Black's third move allows it.
  final scholar = ChessGame(moves: ['e2e4', 'e7e5', 'd1h5', 'b8c6', 'f1c4', 'g8f6', 'h5f7']);
  final evals = [
    _eval(30, 'e2e4 e7e5'),
    _eval(-30, 'e7e5 g1f3'),
    _eval(30, 'g1f3 b8c6'),
    _eval(10, 'b8c6 f1c4'),
    _eval(-10, 'f1c4 g7g6'),
    _eval(10, 'g7g6 h5f3'),
    const PositionEval(Score.mate(1), ['h5f7']),
    PositionEval.none,
  ];

  group('a review', () {
    test('labels every move and explains the losing one', () {
      final review = reviewGame(scholar, evals, bookMoves: 2);
      expect(review.moves.map((m) => m.label), [
        MoveLabel.book,
        MoveLabel.book,
        MoveLabel.good,
        MoveLabel.best,
        MoveLabel.best,
        MoveLabel.blunder,
        MoveLabel.best,
      ]);
      final blunder = review.moves[5];
      expect(blunder.numbered, '3... Nf6');
      expect(blunder.bestName, 'g6');
      expect(blunder.reply, 'Qxf7#');
      expect(blunder.reason!.isMissed, isFalse);
      expect(blunder.reason!.gain, isA<Mates>());
      expect(review.keyMoments(Side.black), [blunder]);
      expect(review.keyMoments(Side.white), isEmpty);
      expect(review.lessons(Side.black), [blunder]);
      expect(review.whiteChances.last, greaterThan(97));
      expect(review.accuracy[Side.white], greaterThan(90));
      expect(review.accuracy[Side.black], lessThan(60));
      expect(review.count(Side.black, MoveLabel.blunder), 1);
    });

    test('survives being saved', () {
      final again = [for (final e in evals) PositionEval.fromJson(e.toJson())];
      expect(
        [for (final m in reviewGame(scholar, again).moves) m.label],
        [for (final m in reviewGame(scholar, evals).moves) m.label],
      );
      expect(again[6].score!.mateIn, 1);
      expect(again.last.score, isNull);
    });

    test('a blunder is a blunder even in the opening', () {
      final review = reviewGame(scholar, evals, bookMoves: 7);
      expect(review.moves[5].label, MoveLabel.blunder);
    });

    test('games that Black starts are numbered and judged for the right side', () {
      final game = ChessGame(startFen: 'r3k3/8/8/1N6/8/8/8/4K3 b - - 0 1', moves: ['e8d8', 'e1e2']);
      final review = reviewGame(game, [
        _eval(200, 'a8a5'),
        _eval(-200, 'b5c3'),
        _eval(200, 'a8a5'),
      ]);
      expect(review.moves.first.numbered, '1... Kd8');
      expect(review.moves.last.numbered, '2. Ke2');
      expect(review.whiteChances.first, lessThan(50));
      expect(review.moves.first.label, MoveLabel.good);
    });

    test('needs an evaluation for every position', () {
      expect(() => reviewGame(scholar, evals.sublist(1)), throwsArgumentError);
    });
  });

  group('leaving the opening', () {
    final taught = TaughtMoves([italian, ruy]);
    bool all(String _) => true;

    test('is noticed at the first move that differs', () {
      final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4', 'f8c5', 'h2h3']);
      final left = leftOpening(game, Side.white, taught, knows: all)!;
      expect(left.ply, 6);
      expect(left.course.id, 'italian-game');
      expect(left.expected.san, 'c3');
    });

    test('is not claimed when another course teaches the move, or nothing was learned', () {
      final spanish = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1b5']);
      bool italianOnly(String card) => italian.cards.containsKey(card);
      expect(leftOpening(spanish, Side.white, taught, knows: italianOnly), isNull);
      final odd = ChessGame(moves: ['e2e4', 'e7e5', 'h2h3']);
      expect(leftOpening(odd, Side.white, taught, knows: (_) => false), isNull);
      expect(leftOpening(odd, Side.black, taught, knows: all), isNull);
      expect(leftOpening(odd, Side.white, taught, knows: all)!.expected.san, 'Nf3');
    });

    test('is claimed when only an unsound gambit plays that way, unless it was learned', () {
      final gambit = parseCourse(
        courseText(
          '1. e4 { Why. $wrongs } e5 2. Nf3 { Why. } Nc6 3. Nxe5 { Why. $wrongs }',
          id: 'gambit',
          chapter: 'gambit-a',
          order: 6,
          headers: '[Risky "unsound"]',
        ),
      ).course!;
      final both = TaughtMoves([italian, gambit]);
      final game = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f3e5']);
      final left = leftOpening(game, Side.white, both, knows: italian.cards.containsKey)!;
      expect(left.expected.san, 'Bc4');
      expect(leftOpening(game, Side.white, both, knows: all), isNull);
    });
  });

  group('rehearsing', () {
    test('one line is followed to its end, and then the bot is on its own', () {
      final chapter = italian.chapters.first;
      final rehearsal = Rehearsal(italian, chapter: chapter);
      Position position = Chess.initial;
      for (final move in chapter.moves) {
        if (move.mover == chapter.side) {
          expect(rehearsal.expected(position).map((m) => m.uci), [move.uci]);
        } else {
          expect(rehearsal.reply(position, const [])!.uci, move.uci);
        }
        position = position.play(position.normalizeMove(Move.parse(move.uci)!));
      }
      expect(rehearsal.reply(position, const []), isNull);
      expect(rehearsal.expected(position), isEmpty);
    });

    test('a whole course is answered as often as people play each reply', () {
      final rehearsal = Rehearsal(italian, random: Random(1));
      final position = ChessGame(moves: ['e2e4']).position;
      final stats = [_stats('e7e5', others: 900), _stats('c7c5', others: 1000)];
      // Only replies the course knows may come up.
      for (var i = 0; i < 50; i++) {
        expect(rehearsal.reply(position, stats)!.uci, 'e7e5');
      }
      final branch = ChessGame(moves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4']).position;
      final seen = <String, int>{};
      for (var i = 0; i < 400; i++) {
        final uci = rehearsal.reply(branch, [
          _stats('f8c5', others: 500),
          _stats('g8f6', others: 500),
          _stats('h7h6', others: 100),
        ])!.uci;
        seen[uci] = (seen[uci] ?? 0) + 1;
      }
      expect(seen['f8c5'], greaterThan(100));
      expect(seen['g8f6'], greaterThan(100));
      expect(seen.length, greaterThan(2), reason: 'rare replies get a turn too');
    });
  });

  test('strong bots open like strong players, and think for themselves elsewhere', () {
    final stats = [
      _stats('e2e4', strong: 500, others: 10),
      _stats('d2d4', strong: 400, others: 10),
      _stats('a2a4', strong: 5, others: 90000),
    ];
    final seen = {for (var i = 0; i < 100; i++) variedOpeningMove(stats, Random(i))};
    expect(seen, {'e2e4', 'd2d4'});
    expect(variedOpeningMove(const [], Random(1)), isNull);
    expect(variedOpeningMove([_stats('e2e4', strong: 20)], Random(1)), isNull);
  });
}
