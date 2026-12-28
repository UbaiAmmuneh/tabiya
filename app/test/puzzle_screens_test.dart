import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_controller.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/learn/puzzles_screen.dart';
import 'package:tabiya/l10n/app_localizations_en.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'learn_support.dart';
import 'support.dart';

/// The puzzle on screen.
PuzzleController _puzzle(WidgetTester tester) =>
    tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle;

Future<void> _solve(WidgetTester tester) async {
  final moves = _puzzle(tester).puzzle.moves;
  for (var i = 1; i < moves.length; i += 2) {
    await tapMove(tester, moves[i]);
    await tester.pump(const Duration(milliseconds: 700));
    await tester.pump(const Duration(milliseconds: 700));
  }
}

Future<void> _miss(WidgetTester tester) async {
  final puzzle = _puzzle(tester);
  final position = puzzle.position;
  // Not a promotion, which would ask for a piece first.
  final wrong = legalMovesOf(position)
      .map(position.normalizeMove)
      .firstWhere(
        (m) =>
            m.uci.length == 4 &&
            m != puzzle.expected &&
            !position.makeSan(m).$2.startsWith('O') &&
            !position.play(m).isCheckmate,
      );
  await tapMove(tester, wrong.uci);
  await tester.pump(const Duration(milliseconds: 100));
}

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  test('every theme has a name of its own and enough puzzles', () {
    final app = TestApp();
    final names = <String>{};
    for (final theme in puzzleThemes.values.expand((t) => t)) {
      expect(names.add(StringsEn().themeName(theme)), isTrue, reason: theme);
      expect(
        app.content.puzzles(rating: 1200, theme: theme, count: 60),
        hasLength(60),
        reason: theme,
      );
    }
    app.content.close();
  });

  testWidgets('puzzles change the rating, and missed ones wait to be repeated', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.text('Learn'));
    await settle(tester);
    await tapText(tester, 'Puzzles');
    await settle(tester);
    await tapText(tester, 'Mixed puzzles');
    await settle(tester);
    await _solve(tester);
    expect(find.text('Right'), findsOneWidget);
    expect(find.textContaining(RegExp('Your puzzle rating is now 8[1-4].*, up')), findsOneWidget);
    await tester.tap(find.text('Next puzzle'));
    await settle(tester);
    await _miss(tester);
    expect(find.text('Not that move'), findsOneWidget);
    await _solve(tester);
    expect(find.text('Solved, but not at the first try'), findsOneWidget);
    expect(find.textContaining('The puzzle comes back tomorrow.'), findsOneWidget);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.text('Nothing due right now'), findsOneWidget);
    await app.wait(tester, const Duration(days: 1, hours: 1));
    expect(find.text('1 puzzle due again'), findsOneWidget);
    await tapText(tester, 'The ones you missed');
    await settle(tester);
    expect(find.text('You have missed this one before.'), findsOneWidget);
    await _solve(tester);
    await tester.tap(find.text('See the result'));
    await settle(tester);
    expect(find.text('That was the last one'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await settle(tester);
    expect(find.text('Nothing due right now'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a run until the first miss keeps the best result', (tester) async {
    final app = TestApp();
    await app.pump(tester, home: const PuzzlesScreen());
    await tapText(tester, 'Until the first miss');
    await settle(tester);
    for (var i = 0; i < 2; i++) {
      await _solve(tester);
      await settle(tester);
    }
    expect(find.text('2 in a row'), findsOneWidget);
    await _miss(tester);
    await settle(tester);
    expect(find.text('2 puzzles solved'), findsOneWidget);
    expect(find.text('That is your best run so far.'), findsOneWidget);
    await tester.tap(find.text('New run'));
    await settle(tester);
    expect(find.text('One mistake ends the run.'), findsOneWidget);
    await _miss(tester);
    await settle(tester);
    expect(find.text('Your best is 2.'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await settle(tester);
    expect(find.textContaining('Your best is 2.'), findsOneWidget);
    await app.close(tester);
  });

  for (final brightness in Brightness.values) {
    testWidgets('puzzles in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final mode = brightness.name;
      final app = TestApp();
      await app.pump(tester);
      await loadPieces(tester);
      await tester.tap(find.text('Learn'));
      await settle(tester);
      await tester.scrollUntilVisible(
        find.text('Endings'),
        80,
        scrollable: find
            .ancestor(of: find.text('The rules'), matching: find.byType(Scrollable))
            .first,
      );
      await tester.pump();
      await tapText(tester, 'Endings');
      await settle(tester);
      await picture(tester, 'endings_$mode');
      await tester.pageBack();
      await settle(tester);
      await tapText(tester, 'Puzzles');
      await settle(tester);
      await picture(tester, 'puzzles_$mode');
      await tapText(tester, 'By theme');
      await settle(tester);
      await picture(tester, 'puzzles_themes_$mode');
      await tester.pageBack();
      await settle(tester);
      await tapText(tester, 'By opening');
      await settle(tester);
      await picture(tester, 'puzzles_openings_$mode');

      // A puzzle that was missed yesterday, because all others come up by chance.
      const code = '02yoc';
      await live(
        tester,
        () => app.database.savePuzzle(
          code,
          isCorrect: false,
          mode: PuzzleMode.mixed,
          now: app.now.subtract(const Duration(days: 2)),
        ),
      );
      await tester.pumpWidget(const SizedBox());
      await app.pump(tester, home: const PuzzleScreen(mode: PuzzleMode.again));
      await loadPieces(tester);
      await settle(tester);
      await picture(tester, 'puzzle_$mode');
      await _miss(tester);
      await tapText(tester, 'Show the piece');
      await settle(tester);
      await picture(tester, 'puzzle_wrong_$mode');
      await _solve(tester);
      await picture(tester, 'puzzle_solved_$mode');
      await app.close(tester);
    });
  }

  for (final (name, size, scale) in [
    ('a small phone with large text', const Size(320, 568), 1.6),
    ('a phone on its side', const Size(844, 390), 1.0),
    ('a tablet', const Size(1024, 1366), 1.0),
  ]) {
    testWidgets('puzzles fit $name and are easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      final app = TestApp();
      await app.pump(tester, size: size, home: const PuzzlesScreen());
      await loadPieces(tester);
      Future<void> check(String what) async {
        await tester.pump(const Duration(milliseconds: 300));
        expect(tester.takeException(), isNull, reason: what);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      await settle(tester);
      await check('all modes');
      for (final page in ['By theme', 'By opening']) {
        await tapText(tester, page);
        await settle(tester);
        await check(page);
        await tester.pageBack();
        await settle(tester);
      }
      for (final mode in [
        PuzzleMode.mixed,
        PuzzleMode.again,
        PuzzleMode.streak,
        PuzzleMode.storm,
      ]) {
        await tester.pumpWidget(const SizedBox());
        await app.pump(
          tester,
          size: size,
          home: PuzzleScreen(mode: mode, length: 2),
        );
        await tester.pump(const Duration(seconds: 1));
        await check('${mode.name} at the start');
        if (mode == PuzzleMode.again) continue;
        await _miss(tester);
        await check('${mode.name} after a miss');
        if (mode != PuzzleMode.mixed) continue;
        await _solve(tester);
        await check('${mode.name} solved');
        await tapText(tester, 'Next puzzle');
        await tester.pump(const Duration(seconds: 1));
        await _solve(tester);
        await tapText(tester, 'See the result');
        await check('${mode.name} at the end');
      }
      semantics.dispose();
      await app.close(tester);
    });
  }
}
