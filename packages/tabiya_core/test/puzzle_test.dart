import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/src/bots.dart';
import 'package:tabiya_core/src/endgame_judge.dart';
import 'package:tabiya_core/src/lesson.dart';
import 'package:tabiya_core/src/placement.dart';
import 'package:tabiya_core/src/puzzle.dart';
import 'package:tabiya_core/src/uci.dart';
import 'package:test/test.dart';

void main() {
  Move move(String uci) => Move.parse(uci)!;

  group('solving', () {
    // Bundled puzzle j9jOc: Black takes the queen, White mates on the back rank in two.
    PuzzleSolver solver() => PuzzleSolver(
      fen: '3r2k1/5ppp/3Qp3/pR2n3/P7/7P/5PPK/8 b - - 0 35',
      moves: ['d8d6', 'b5b8', 'd6d8', 'b8d8'],
    );

    test('the opponent begins, and the learner answers', () {
      final puzzle = solver();
      expect(puzzle.side, Side.white);
      expect(puzzle.position.turn, Side.white);
      expect(puzzle.tryMove(move('b5b8')), PuzzleTry.right);
      expect(puzzle.reply(), move('d6d8'));
      expect(puzzle.tryMove(move('b8d8')), PuzzleTry.solved);
      expect(puzzle.isClean, isTrue);
    });

    test('a wrong move changes nothing on the board but is remembered', () {
      final puzzle = solver();
      final before = puzzle.position.fen;
      expect(puzzle.tryMove(move('b5e5')), PuzzleTry.wrong);
      expect(puzzle.position.fen, before);
      expect(puzzle.tryMove(move('b5b8')), PuzzleTry.right);
      expect(puzzle.isClean, isFalse);
    });

    test('a hint shows the move and costs the clean solution', () {
      final puzzle = solver();
      expect(puzzle.hint(), move('b5b8'));
      expect(puzzle.isClean, isFalse);
    });

    test('another mate solves it too', () {
      final puzzle = PuzzleSolver(
        fen: '6k1/5ppp/8/8/8/8/p7/K2RR3 b - - 0 1',
        moves: ['h7h6', 'd1d8'],
      );
      // After h7-h6 the king can go to h7, so neither rook mates, and only the named move counts.
      expect(puzzle.tryMove(move('e1e8')), PuzzleTry.wrong);
      final two = PuzzleSolver(
        fen: '6k1/1p3ppp/8/8/8/8/8/K2RR3 b - - 0 1',
        moves: ['b7b6', 'd1d8'],
      );
      expect(two.tryMove(move('e1e8')), PuzzleTry.solved);
      expect(two.isClean, isTrue);
    });
  });

  group('rating', () {
    test('rises with a solved puzzle, more for a hard one, and stays within the puzzles', () {
      const rating = PuzzleRating(value: 1200, solved: 100);
      final easy = rating.after(puzzle: 900, wasRight: true).value;
      final hard = rating.after(puzzle: 1500, wasRight: true).value;
      expect(easy, greaterThan(1200));
      expect(hard, greaterThan(easy));
      expect(rating.after(puzzle: 1200, wasRight: false).value, 1190);
      expect(const PuzzleRating(value: 400).after(puzzle: 400, wasRight: false).value, 400);
    });

    test('finds a learner whose first rating was far off', () {
      final random = Random(7);
      var rating = const PuzzleRating();
      for (var i = 0; i < 150; i++) {
        final puzzle = rating.value.round();
        final wasRight = random.nextDouble() < chanceToSolve(1700, puzzle);
        rating = rating.after(puzzle: puzzle, wasRight: wasRight);
      }
      expect(rating.value, closeTo(1700, 150));
    });
  });

  group('placement', () {
    test('finds the level in twelve puzzles, even after a wrong first guess', () {
      final random = Random(3);
      for (final (experience, level) in [
        (Experience.rules, 600), (Experience.rules, 1300), (Experience.club, 1000), //
        (Experience.club, 1800), (Experience.advanced, 1500), (Experience.advanced, 2400),
      ]) {
        var error = 0.0;
        const people = 300;
        for (var person = 0; person < people; person++) {
          final test = Placement(experience);
          while (!test.isDone) {
            final puzzle = test.nextPuzzle;
            final chance = chanceToSolve(level.toDouble(), puzzle);
            test.answer(puzzle: puzzle, wasRight: random.nextDouble() < chance);
          }
          error += (test.rating - level).abs();
        }
        expect(error / people, lessThan(170), reason: '$experience at $level');
      }
    });

    test('all right or all wrong stays within the puzzles there are', () {
      for (final wasRight in [true, false]) {
        final test = Placement(Experience.advanced);
        while (!test.isDone) {
          test.answer(puzzle: test.nextPuzzle, wasRight: wasRight);
        }
        expect(test.rating, inInclusiveRange(PuzzleRating.lowest, PuzzleRating.highest));
        expect(test.rating > 2300, wasRight);
      }
    });

    test('someone new begins with the rules whatever the rating says', () {
      expect(firstGroupFor(Experience.none, 2000), 'rules');
      expect(firstGroupFor(Experience.rules, 700), 'first-skills');
      expect(firstGroupFor(Experience.club, 1300), 'tactics');
      expect(botRatingFor(500), 400);
    });
  });

  group('runs', () {
    test('get harder and never leave the puzzles there are', () {
      expect(runDifficulty(rating: 1500, solved: 0), 1000);
      expect(runDifficulty(rating: 1500, solved: 10), 1300);
      expect(runDifficulty(rating: 500, solved: 0), 400);
      expect(runDifficulty(rating: 2700, solved: 90), 2800);
    });

    test('a miss costs ten seconds, and the clock stops at zero', () {
      final storm = const Storm().solve().miss().tick(const Duration(seconds: 5));
      expect((storm.solved, storm.misses), (1, 1));
      expect(storm.left, const Duration(seconds: 165));
      final over = storm.tick(const Duration(seconds: 160)).miss();
      expect(over.left, Duration.zero);
      expect(over.isOver, isTrue);
    });
  });

  group('endgames', () {
    EndgameVerdict judge(PlayGoal goal, int before, int after, int pieces) => judgeEndgameMove(
      goal: goal,
      before: Score.centipawns(before),
      after: Score.centipawns(after),
      pieces: pieces,
    );

    test('with four pieces the tables decide', () {
      expect(judge(PlayGoal.win, 20000, 19990, 3), EndgameVerdict.kept);
      expect(judge(PlayGoal.win, 20000, 0, 3), EndgameVerdict.lost);
      expect(judge(PlayGoal.draw, 0, 0, 4), EndgameVerdict.kept);
      expect(judge(PlayGoal.draw, 0, -19990, 4), EndgameVerdict.lost);
    });

    test('with more pieces only a large swing is called a mistake', () {
      expect(judge(PlayGoal.win, 600, 400, 5), EndgameVerdict.kept);
      expect(judge(PlayGoal.win, 600, 150, 5), EndgameVerdict.unclear);
      expect(judge(PlayGoal.win, 600, 20, 5), EndgameVerdict.lost);
      expect(judge(PlayGoal.draw, -20, -200, 5), EndgameVerdict.unclear);
      expect(judge(PlayGoal.draw, -20, -600, 5), EndgameVerdict.lost);
    });

    test('a mate is a mate', () {
      final verdict = judgeEndgameMove(
        goal: PlayGoal.win,
        before: const Score.mate(3),
        after: const Score.mate(2),
        pieces: 9,
      );
      expect(verdict, EndgameVerdict.kept);
    });
  });

  test('a puzzle rating leads to a bot of about that strength', () {
    expect(botLevelFor(Experience.none.guess), 1);
    expect(botLevelFor(PuzzleRating.lowest), 1);
    var last = 0;
    for (var rating = PuzzleRating.lowest; rating <= PuzzleRating.highest; rating += 50) {
      final level = botLevelFor(rating);
      expect(level, greaterThanOrEqualTo(last));
      expect((botLevels[level - 1].rating - botRatingFor(rating)).abs(), lessThanOrEqualTo(100));
      last = level;
    }
  });
}
