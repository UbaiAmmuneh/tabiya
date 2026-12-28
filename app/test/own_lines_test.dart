import 'dart:async';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya/analyse/analysis_screen.dart';
import 'package:tabiya/openings/own_lines_store.dart';
import 'package:tabiya/play/game_screen.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya/play/review_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  const gambit = "King's Gambit Accepted: King's Knight's Gambit";
  const sicilian = 'Sicilian Defense';

  MoveTree branches() => MoveTree.fromPgn(
    '1. e4 e5 (1... c5 2. Nf3 (2. c3)) 2. f4 {Straight at the king.} exf4 3. Nf3 *',
  )!;

  List<({String title, List<MoveNode> moves})> titled(MoveTree tree) => [
    for (final (i, line) in linesToLearn(tree, Side.white).indexed)
      (title: 'Line ${i + 1}', moves: line),
  ];

  test('the same line is not added twice, nor one that is part of another', () async {
    final app = TestApp();
    final now = DateTime(2027);
    final tree = branches();
    expect(await app.database.addOwnLines(Side.white, titled(tree), now), 2);
    expect(await app.database.addOwnLines(Side.white, titled(tree), now), 0);
    final start = lineTo(tree.start.last.path[2], Side.white);
    expect(await app.database.addOwnLines(Side.white, [(title: 'Start', moves: start)], now), 0);
    // The same moves are something else for the other side.
    final black = lineTo(tree.start.last, Side.black);
    expect(await app.database.addOwnLines(Side.black, [(title: 'Black', moves: black)], now), 1);
    final lines = await app.database.watchOwnLines().first;
    expect(lines.map((line) => line.title), ['Line 1', 'Line 2', 'Black']);
    await app.database.deleteOwnLine(lines.first.id);
    expect(await app.database.watchOwnLines().first, hasLength(2));
    await app.database.close();
    app.content.close();
  });

  testWidgets('moves from the analysis board are added, learned, and deleted again', (
    tester,
  ) async {
    final app = TestApp();
    final tree = branches();
    await app.pump(
      tester,
      home: AnalysisScreen(tree: tree, at: tree.start.last),
    );
    await settle(tester);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Learn these moves').last);
    await settle(tester);
    expect(find.text('Up to the move on the board'), findsOneWidget);
    await tester.tap(find.text('All 2 lines'));
    await settle(tester);
    expect(find.textContaining('only the first is learned'), findsOneWidget);
    await picture(tester, 'learn_moves');
    await tester.tap(find.text('Add to my lines'));
    // The message leaves again after a few seconds.
    for (var i = 0; i < 5; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
    expect(find.text('2 lines added. You find them under Openings.'), findsOneWidget);
    final lines = await live(tester, () => app.database.watchOwnLines().first);
    expect(lines.map((line) => line.title), [gambit, sicilian]);
    await tester.pumpWidget(const SizedBox());

    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.tap(find.text('Your lines as White'));
    await settle(tester);
    expect(find.text('Leaves after 1. e4'), findsOneWidget);
    await picture(tester, 'own_lines');
    await tester.tap(find.text(gambit));
    await settle(tester);
    await picture(tester, 'own_line_actions');
    await tester.tap(find.text('Delete this line'));
    await settle(tester);
    await tester.tap(find.text('Delete'));
    await settle(tester);
    expect(find.text(gambit), findsNothing);
    expect(find.text(sicilian), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a line of one\'s own is learned without written reasons', (tester) async {
    final app = TestApp();
    await live(tester, () => app.database.addOwnLines(Side.white, titled(branches()), app.now));
    await app.pump(tester);
    // Today offers it first.
    expect(find.textContaining('Line 1'), findsWidgets);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.tap(find.text('Your lines as White'));
    await settle(tester);
    await tester.tap(find.text('Learn the first line'));
    await settle(tester);
    expect(find.textContaining('You added this line yourself'), findsOneWidget);
    await picture(tester, 'own_line_start');
    final line = titled(branches()).first;
    final own = ownCourse(
      side: Side.white,
      title: '',
      summary: '',
      lines: [(id: 1, title: line.title, pgn: linePgn(line.moves))],
    )!;
    await learnLine(tester, own.chapters.single);
    expect(find.text('That is the whole line'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('two quick taps add the lines once and leave the board open', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    unawaited(openAnalysis(tester.element(find.text('Openings')), moves: ['e2e4', 'e7e5']));
    await settle(tester);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Learn these moves').last);
    await settle(tester);
    await tester.tap(find.text('Add to my lines'));
    await tester.tap(find.text('Add to my lines'));
    await settle(tester);
    expect(find.text('Add to my lines'), findsNothing);
    expect(find.byType(AnalysisScreen), findsOneWidget);
    expect(await live(tester, () => app.database.watchOwnLines().first), hasLength(1));
    await app.close(tester);
  });

  testWidgets('lines that could not be saved can be added again', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    unawaited(openAnalysis(tester.element(find.text('Openings')), moves: ['e2e4', 'e7e5']));
    await settle(tester);
    await tester.tap(find.byTooltip('More'));
    await settle(tester);
    await tester.tap(find.text('Learn these moves').last);
    await settle(tester);
    Future<void> sql(String text) => live(tester, () => app.database.customStatement(text));
    await sql(
      "CREATE TRIGGER is_full BEFORE INSERT ON own_lines BEGIN SELECT RAISE(ABORT, 'full'); END",
    );
    final errors = <Object>[];
    await runZonedGuarded(
      () => tester.tap(find.text('Add to my lines')),
      (error, _) => errors.add(error),
    );
    await settle(tester);
    expect(errors, hasLength(1));
    await sql('DROP TRIGGER is_full');
    await tester.tap(find.text('Add to my lines'));
    await settle(tester);
    expect(find.text('Add to my lines'), findsNothing);
    expect(await live(tester, () => app.database.watchOwnLines().first), hasLength(1));
    await app.close(tester);
  });

  testWidgets('a learned line that was deleted is not asked about any more', (tester) async {
    final app = TestApp();
    await live(tester, () async {
      await app.database.addOwnLines(Side.white, titled(branches()).take(1).toList(), app.now);
      final id = (await app.database.watchOwnLines().first).single.id;
      await app.database.markLearned('own-$id', app.now.subtract(const Duration(days: 1)));
    });
    await app.pump(tester);
    await settle(tester);
    expect(find.text('Answer 5 questions'), findsOneWidget);
    await tester.scrollUntilVisible(
      find.text('Quick quiz'),
      80,
      scrollable: find.byType(Scrollable).first,
    );
    await live(tester, () async {
      final id = (await app.database.watchOwnLines().first).single.id;
      await app.database.deleteOwnLine(id);
    });
    await settle(tester);
    expect(find.text('Quick quiz', skipOffstage: false), findsNothing);
    expect(find.text('Answer 5 questions', skipOffstage: false), findsNothing);
    // One that is still there is asked about, as before.
    await live(
      tester,
      () => app.database.markLearned(
        italian.chapters.first.id,
        app.now.subtract(const Duration(days: 1)),
      ),
    );
    await settle(tester);
    expect(find.text('Quick quiz', skipOffstage: false), findsOneWidget);
    expect(find.text('Answer 5 questions', skipOffstage: false), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a line of one\'s own is called that in a game, its review and the openings', (
    tester,
  ) async {
    final app = TestApp();
    final (game, finished) = await live(tester, () async {
      await app.database.addOwnLines(Side.white, titled(branches()).take(1).toList(), app.now);
      final line = (await app.database.watchOwnLines().first).single;
      final id = line.id;
      final own = ownCourse(
        side: Side.white,
        title: '',
        summary: '',
        lines: [(id: id, title: line.title, pgn: line.pgn)],
      )!;
      for (final move in own.chapters.single.learnerMoves) {
        await app.database.record(
          MemoryScheduler(fuzz: false),
          cardId: move.card,
          courseId: own.id,
          answer: const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5)),
          now: app.now,
        );
      }
      await app.database.markLearned('own-$id', app.now);
      final setup = GameSetup(
        side: Side.white,
        courseId: Course.ownId(Side.white),
        chapterId: 'own-$id',
      );
      final game = await app.database.startGame(setup, learner: Side.white, now: app.now);
      final other = await app.database.startGame(
        const GameSetup(side: Side.white),
        learner: Side.white,
        now: app.now,
      );
      await app.database.saveMoves(other.id, ['e2e4', 'e7e5', 'h2h3', 'g8f6'], now: app.now);
      const result = GameResult(GameEnding.resignation, winner: Side.black);
      return (game, await app.database.finishGame(other.id, result));
    });
    await app.pump(tester);
    await settle(tester);

    Future<void> show(Widget page) async {
      final context = tester.element(find.text('Openings').first);
      unawaited(Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)));
      await settle(tester);
    }

    Future<void> leave() async {
      tester.state<NavigatorState>(find.byType(Navigator).first).pop();
      await settle(tester);
    }

    await show(GameScreen(saved: game));
    await tapMove(tester, 'd2d4');
    await settle(tester);
    expect(find.text('Your own line plays e4 here'), findsOneWidget);
    await leave();

    await show(ReviewScreen(saved: finished));
    await live(tester, () => Future<void>.delayed(const Duration(milliseconds: 50)));
    await settle(tester);
    expect(
      find.text('You left your own line with h3. It plays f4.', skipOffstage: false),
      findsOneWidget,
    );
    await leave();

    await show(AnalysisScreen(tree: MoveTree(), panel: AnalysisPanel.openings));
    expect(find.bySemanticsLabel(RegExp('In your own lines')), findsOneWidget);
    await leave();
    await app.close(tester);
  });
}
