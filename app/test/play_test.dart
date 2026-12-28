import 'package:dartchess/dartchess.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show EditableText, Icons, Scrollable, Slider;
import 'package:tabiya/engine/move_judge.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

PositionEval _eval(int centipawns, String line) =>
    PositionEval(Score.centipawns(centipawns), line.split(' '));

void main() {
  setUpAll(loadFonts);

  Future<T> live<T>(WidgetTester tester, Future<T> Function() job) async =>
      (await tester.runAsync(job)) as T;

  Future<void> tapAndSettle(WidgetTester tester, String text) async {
    await tapText(tester, text);
    await settle(tester);
  }

  /// Lists build only what is near the screen, so what stands at the top may not be there.
  Future<void> toTop(WidgetTester tester) async {
    await tester.fling(find.byType(Scrollable).first, const Offset(0, 2000), 5000);
    await settle(tester);
  }

  testWidgets('a game with the coach, its review, and the mistake solved again', (tester) async {
    // White: the learner. 3. Qxe5+ loses the queen, 4. ... is given up after that.
    final hub = FakeHub(
      eval: (moves) => switch (moves.join(' ')) {
        'e2e4 e7e5 d1h5 b8c6' => _eval(20, 'f1c4 g7g6'),
        'e2e4 e7e5 d1h5 b8c6 h5e5' => _eval(850, 'c6e5 d2d4'),
        'e2e4 e7e5 d1h5 b8c6 h5e5 c6e5' => _eval(-850, 'd2d4 e5c6'),
        _ => null,
      },
      bot: (moves) => switch (moves.length) {
        1 => 'e7e5',
        3 => 'b8c6',
        5 => 'c6e5',
        _ => null,
      },
    );
    final app = TestApp(
      hub: hub,
      judge: const FakeJudge({'g1f3': Judgement(loss: 10), 'b1c3': Judgement(loss: 200)}),
    );
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    expect(find.text('Level 3'), findsOneWidget);
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Start the game');

    await tapMove(tester, 'e2e4');
    await settle(tester);
    expect(find.text('Your move'), findsOneWidget);
    expect(find.text('Black played e5.'), findsOneWidget);
    await tapMove(tester, 'd1h5');
    await settle(tester);
    await tapMove(tester, 'h5e5');
    await settle(tester);
    expect(find.text('Qxe5+ is a mistake here'), findsOneWidget);
    expect(find.text("Black's Nxe5 wins a queen for a pawn."), findsOneWidget);
    await tapAndSettle(tester, 'Take it back');
    expect(find.text('Your move'), findsOneWidget);
    await tapAndSettle(tester, 'Hint');
    expect(find.text('Look at the queenside.'), findsOneWidget);
    await tapMove(tester, 'h5e5');
    await settle(tester);
    await tapAndSettle(tester, 'Play it anyway');
    expect(find.text('Black played Nxe5.'), findsOneWidget);

    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tapAndSettle(tester, 'Resign');
    await tapAndSettle(tester, 'Resign');
    expect(find.text('You lost'), findsOneWidget);
    expect(find.text('You gave up.'), findsOneWidget);

    await tapAndSettle(tester, 'Review the game');
    expect(find.text('3. Qxe5+: A blunder'), findsOneWidget);
    expect(find.text("Black's Nxe5 wins a queen for a pawn. Better was Bc4."), findsOneWidget);
    expect(find.text('1 mistake from this game is now an exercise.'), findsOneWidget);
    await tapAndSettle(tester, 'Solve them');

    expect(find.text('You played Qxe5+ here. Find something better.'), findsOneWidget);
    await tapMove(tester, 'h5e5');
    await settle(tester);
    expect(find.text('Qxe5+ is not the answer'), findsOneWidget);
    expect(find.text("Black's Nxe5 wins a queen for a pawn."), findsOneWidget);
    await tapMove(tester, 'b1c3');
    await settle(tester);
    expect(find.text('Nc3 is not the answer'), findsOneWidget);
    await tapMove(tester, 'g1f3');
    await settle(tester);
    expect(find.text('Nf3 is good too. The best was Bc4.'), findsOneWidget);
    await tapAndSettle(tester, 'Finish');
    expect(find.text('Nothing left to solve'), findsOneWidget);
    await tapAndSettle(tester, 'Finish');
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);

    // It comes back once it is due, on Today and in the Play tab.
    expect(find.text('Nothing to solve right now.'), findsOneWidget);
    await app.wait(tester, const Duration(days: 2));
    expect(find.text('1 position from your games to solve.'), findsOneWidget);
    await tapAndSettle(tester, 'Today');
    expect(find.text('1 position from your games to solve.'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a serious game shows no help, changes the rating and can be found again', (
    tester,
  ) async {
    final app = TestApp(hub: FakeHub(bot: (moves) => ['f2f3', '', 'g2g4'][moves.length]));
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tester.tap(find.text('5'));
    await settle(tester);
    expect(find.text('Level 5'), findsOneWidget);
    await tapAndSettle(tester, 'Black');
    await tapAndSettle(tester, 'Serious');
    await tapAndSettle(tester, '3 min + 2 s');
    await tapAndSettle(tester, 'Start the game');
    expect(find.text('Hint'), findsNothing);
    expect(find.text('Take back'), findsNothing);
    expect(find.text('3:00'), findsNWidgets(2));
    await tapMove(tester, 'e7e5');
    await settle(tester);
    await tapMove(tester, 'd8h4');
    await settle(tester);
    expect(find.text('You won'), findsOneWidget);
    expect(find.textContaining('Checkmate. Your rating went from 800 to'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    await toTop(tester);
    expect(find.textContaining('It settles after 7 more serious games.'), findsOneWidget);
    expect(find.textContaining('You have beaten it.'), findsOneWidget);

    await tapAndSettle(tester, 'Your games');
    expect(find.text('Won against level 5'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'lost');
    await settle(tester);
    expect(find.text('No game matches.'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'LEVEL 5 won');
    await settle(tester);
    expect(find.text('Won against level 5'), findsOneWidget);

    // The choices are offered again next time.
    final saved = GameSetup.fromJson(
      (await live(tester, () => app.database.watchSettings().first))['play'],
    );
    expect((saved.level, saved.side, saved.withCoach), (5, Side.black, false));
    expect(saved.clock, GameSetup.clocks.first);
    await app.close(tester);
  });

  testWidgets('a game that was left can be carried on', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'e2e4');
    await settle(tester);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    await toTop(tester);
    expect(find.text('Carry on'), findsOneWidget);
    expect(find.text('Move 2'), findsOneWidget);
    await tapAndSettle(tester, 'Move 2');
    expect(find.text('Your move'), findsOneWidget);
    await tapMove(tester, 'd2d4');
    await settle(tester);
    final game = (await live(tester, () => app.database.watchOpenGames().first)).single;
    expect(game.moves, startsWith('e2e4 '));
    expect(game.moves, contains(' d2d4 '));
    await app.close(tester);
  });

  testWidgets('a line that was just learned can be played out at once', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tapAndSettle(tester, 'Openings');
    await tapAndSettle(tester, 'Italian Game');
    await tapAndSettle(tester, italian.chapters.first.title);
    final chapter = italian.chapters.first;
    await learnLine(tester, chapter);
    await tapAndSettle(tester, 'Play it against the computer');
    expect(find.text('Italian Game: Level 3'), findsOneWidget);
    await tapMove(tester, 'd2d4');
    await settle(tester);
    expect(find.text('The Italian Game plays e4 here'), findsOneWidget);
    await tapAndSettle(tester, 'Take it back');
    for (final move in chapter.learnerMoves) {
      await tapMove(tester, move.uci);
      await settle(tester);
    }
    final game = (await live(tester, () => app.database.watchOpenGames().first)).single;
    expect(game.moves, startsWith(chapter.moves.map((m) => m.uci).join(' ')));
    expect(game.chapterId, chapter.id);
    await app.close(tester);
  });

  testWidgets('an opening can be rehearsed, and a position pasted', (tester) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'Any opening');
    await tapAndSettle(tester, 'Sicilian Najdorf');
    expect(find.text('You play'), findsNothing, reason: 'an opening is learned for one side');
    await tapAndSettle(tester, 'Sicilian Najdorf');
    await tapAndSettle(tester, 'Paste a position');
    await tester.enterText(find.byType(EditableText), 'nonsense');
    await tapAndSettle(tester, 'Use this position');
    expect(find.text('This is not a position a game can start from.'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), '4k3/8/8/8/8/8/4P3/4K3 w - - 0 1');
    await tapAndSettle(tester, 'Use this position');
    expect(find.text('Your own position'), findsOneWidget);
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'e2e4');
    await settle(tester);
    final game = (await live(tester, () => app.database.watchOpenGames().first)).single;
    expect(game.startFen, '4k3/8/8/8/8/8/4P3/4K3 w - - 0 1');
    expect(game.moves, startsWith('e2e4 '));
    await app.close(tester);
  });

  testWidgets('any named opening can be played from its last move', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tapAndSettle(tester, 'Openings');
    await tester.enterText(find.byType(EditableText), 'C44');
    await settle(tester);
    await tapAndSettle(tester, "King's Knight Opening: Normal Variation");
    await tapAndSettle(tester, 'Play from here');
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'f1c4');
    await settle(tester);
    final game = (await live(tester, () => app.database.watchOpenGames().first)).single;
    expect(game.moves, startsWith('e2e4 e7e5 g1f3 b8c6 f1c4 '));
    expect(game.givenMoves, 4);
    await app.close(tester);
  });

  testWidgets('an opening that ends in mate cannot be played on', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tapAndSettle(tester, 'Openings');
    await tester.enterText(find.byType(EditableText), "fool's mate");
    await settle(tester);
    await tester.tap(find.textContaining("Fool's Mate").last);
    await settle(tester);
    expect(find.text('Play from here'), findsNothing);
    await tester.tap(find.byTooltip('Back one move'));
    await settle(tester);
    expect(find.text('Play from here'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('leaving a line leads back to the line that was learned', (tester) async {
    final app = TestApp();
    final chapter = italian.chapters[1];
    final game = await live(tester, () async {
      final scheduler = MemoryScheduler(fuzz: false);
      for (final move in chapter.learnerMoves) {
        await app.database.record(
          scheduler,
          cardId: move.card,
          courseId: italian.id,
          answer: const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5)),
          now: app.now,
        );
      }
      await app.database.markLearned(chapter.id, app.now);
      final game = await app.database.startGame(
        const GameSetup(side: Side.white),
        learner: Side.white,
        now: app.now,
      );
      await app.database.saveMoves(game.id, [
        'e2e4',
        'e7e5',
        'g1f3',
        'b8c6',
        'h2h3',
        'g8f6',
      ], now: app.now);
      return app.database.finishGame(
        game.id,
        const GameResult(GameEnding.resignation, winner: Side.black),
      );
    });
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'Your games');
    expect(game.learner, Side.white);
    await tapAndSettle(tester, 'Lost against level 3');
    await tapAndSettle(tester, 'Practise this line');
    expect(find.text(chapter.title), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('stalemating a won game is stopped by the coach', (tester) async {
    final app = TestApp(hub: FakeHub(eval: (_) => const PositionEval(Score.mate(2), ['g1g3'])));
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Serious');
    expect(find.textContaining('The result changes your rating.'), findsOneWidget);
    await tapAndSettle(tester, 'Any opening');
    await tapAndSettle(tester, 'Paste a position');
    await tester.enterText(find.byType(EditableText), '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1');
    await tapAndSettle(tester, 'Use this position');
    expect(find.textContaining('The game is not rated, because'), findsOneWidget);
    await tapAndSettle(tester, 'With the coach');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'g1g6');
    await settle(tester);
    expect(find.text('Qg6 is a mistake here'), findsOneWidget);
    expect(find.textContaining('This ends the game in a draw. Stalemate:'), findsOneWidget);
    await tapAndSettle(tester, 'Play it anyway');
    expect(find.text('A draw'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a stalemate is explained in the review and in the exercise', (tester) async {
    const start = '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1';
    final app = TestApp(hub: FakeHub(eval: (_) => const PositionEval(Score.mate(2), ['g1g3'])));
    await live(tester, () async {
      final saved = await app.database.startGame(
        const GameSetup(side: Side.white, startFen: start),
        learner: Side.white,
        now: app.now,
      );
      await app.database.saveMoves(saved.id, ['g1g6'], now: app.now);
      await app.database.finishGame(saved.id, const GameResult(GameEnding.stalemate));
    });
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'Your games');
    await tapAndSettle(tester, 'Draw against level 3');
    expect(find.textContaining('This ends the game in a draw. Stalemate:'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    await tapAndSettle(tester, 'Today');
    await tapAndSettle(tester, 'Your mistakes');
    await tapMove(tester, 'g1g6');
    await settle(tester);
    expect(find.text('Qg6 is not the answer'), findsOneWidget);
    expect(find.textContaining('This ends the game in a draw. Stalemate:'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a pawn becomes the piece the learner chooses, and the bot promotes too', (
    tester,
  ) async {
    final app = TestApp(hub: FakeHub(bot: (moves) => moves.length == 1 ? 'a2a1q' : null));
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Any opening');
    await tapAndSettle(tester, 'Paste a position');
    await tester.enterText(find.byType(EditableText), '8/4P3/8/7k/8/8/p7/4K3 w - - 0 1');
    await tapAndSettle(tester, 'Use this position');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'e7e8');
    await settle(tester);
    expect(find.text('Your move'), findsOneWidget, reason: 'the piece is not chosen yet');
    // The choices hang from the last rank: queen, knight, rook, bishop.
    await tapSquare(tester, 'e7');
    await settle(tester);
    expect(find.text('Black played a1=Q+. You are in check.'), findsOneWidget);
    final game = (await live(tester, () => app.database.watchOpenGames().first)).single;
    expect(game.moves, 'e7e8n a2a1q');
    await app.close(tester);
  });

  testWidgets('a mistake can be solved with a promotion', (tester) async {
    final app = TestApp();
    const start = '8/4P1k1/8/8/8/8/8/4K3 w - - 0 1';
    await live(tester, () async {
      final saved = await app.database.startGame(
        const GameSetup(side: Side.white, startFen: start),
        learner: Side.white,
        now: app.now,
      );
      final evals = [_eval(900, 'e7e8q g7f6'), _eval(0, 'g7f7'), _eval(0, 'd1d2')];
      final game = ChessGame(startFen: start, moves: ['e1d1', 'g7f7']);
      await app.database.addMistakes(saved.id, game, evals, [
        reviewGame(game, evals).moves.first,
      ], now: app.now.subtract(const Duration(days: 9)));
    });
    await app.pump(tester);
    await tapAndSettle(tester, 'Your mistakes');
    expect(find.text('You played Kd1 here. Find something better.'), findsOneWidget);
    await tapMove(tester, 'e7e8');
    await settle(tester);
    await tapSquare(tester, 'e8');
    await settle(tester);
    expect(find.text('Right: e8=Q'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('two people share a board that turns', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'Two players');
    await tapAndSettle(tester, 'Custom');
    expect(find.text('3 minutes each'), findsOneWidget);
    final sliders = find.byType(Slider);
    await tester.drag(sliders.first, const Offset(-600, 0));
    await tester.drag(sliders.last, const Offset(600, 0));
    await settle(tester);
    expect(find.text('1 minute each'), findsOneWidget);
    expect(find.text('60 seconds added after every move'), findsOneWidget);
    await tapAndSettle(tester, 'Use this clock');
    expect(find.text('1 min + 60 s'), findsOneWidget);
    await tapAndSettle(tester, 'Start the game');
    expect(find.text('1:00'), findsNWidgets(2));
    for (final move in ['e2e4', 'e7e5', 'd1h5', 'b8c6', 'f1c4', 'g8f6', 'h5f7']) {
      // `tapMove` finds the squares on a turned board too.
      await tapMove(tester, move);
      await settle(tester);
    }
    expect(find.text('White won'), findsOneWidget);
    expect(find.text('Checkmate.'), findsOneWidget);
    await tapAndSettle(tester, 'Play again');
    expect(find.text('White to move'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a broken engine is explained, and asked again', (tester) async {
    final hub = FakeHub()..isBroken = true;
    final app = TestApp(hub: hub);
    await app.pump(tester);
    await tapAndSettle(tester, 'Play');
    await tapAndSettle(tester, 'White');
    await tapAndSettle(tester, 'Start the game');
    await tapMove(tester, 'e2e4');
    await settle(tester);
    expect(find.text('The computer did not answer'), findsOneWidget);
    hub.isBroken = false;
    await tapAndSettle(tester, 'Try again');
    expect(find.text('Your move'), findsOneWidget);
    expect(find.byIcon(Icons.warning_amber_rounded), findsNothing);
    await app.close(tester);
  });
}
