import 'package:chessground/chessground.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'support.dart';

const _tabs = ['Today', 'Openings', 'Learn', 'Play', 'Analyse'];

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  for (final (name, size) in [
    ('upright', const Size(1024, 1366)),
    ('side', const Size(1194, 834)),
  ]) {
    testWidgets('every tab on a tablet, $name', (tester) async {
      final semantics = tester.ensureSemantics();
      final app = TestApp(courses: allCourses);
      await app.pump(tester, size: size);
      await tester.runAsync(
        () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
      );
      expect(find.byType(NavigationRail), findsOneWidget);
      expect(find.byType(NavigationBar), findsNothing);
      for (final tab in _tabs) {
        await tester.tap(
          find.descendant(of: find.byType(NavigationRail), matching: find.text(tab)),
        );
        await settle(tester);
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: tab);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: tab);
        await picture(tester, 'tablet_${name}_${tab.toLowerCase()}');
      }
      semantics.dispose();
      await app.close(tester);
    });
  }

  for (final (name, size) in [
    ('upright', const Size(1024, 1366)),
    ('side', const Size(1194, 834)),
    ('unfolded', const Size(673, 841)),
    ('unfolded_side', const Size(841, 673)),
  ]) {
    testWidgets('pages with a board on a tablet, $name', (tester) async {
      final semantics = tester.ensureSemantics();
      final app = TestApp(courses: allCourses);
      await app.pump(tester, size: size);
      await tester.runAsync(
        () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
      );
      Future<void> check(String page) async {
        await settle(tester);
        expect(tester.takeException(), isNull, reason: page);
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: page);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: page);
        await picture(tester, 'tablet_${name}_$page');
      }

      Future<void> leave() async {
        await tester.tap(
          find.byType(BackButtonIcon).evaluate().isEmpty
              ? find.byTooltip('Close')
              : find.byType(BackButtonIcon),
        );
        await settle(tester);
      }

      await tapText(tester, 'Start');
      await settle(tester);
      await tapText(tester, 'Start');
      await check('line');
      await leave();
      await tester.tap(find.text('Openings').first);
      await settle(tester);
      await tapText(tester, 'Italian Game');
      await check('course');
      await leave();
      await tester.tap(find.text('Learn').first);
      await settle(tester);
      await tapText(tester, 'Start the lesson');
      await check('lesson');
      await leave();
      await tester.tap(find.text('Analyse').first);
      await settle(tester);
      await tapText(tester, 'Start from the first move');
      await check('analysis');
      semantics.dispose();
      await app.close(tester);
    });
  }

  testWidgets('turning the screen keeps the tab and what it shows', (tester) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester, size: const Size(700, 1000));
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.enterText(find.byType(TextField).first, 'caro');
    await settle(tester);
    tester.view.physicalSize = const Size(1000, 700) * 3;
    await settle(tester);
    expect(find.byType(NavigationRail), findsOneWidget);
    expect(find.text('caro'), findsOneWidget);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex, 1);
    tester.view.physicalSize = const Size(700, 1000) * 3;
    await settle(tester);
    expect(find.byType(NavigationBar), findsOneWidget);
    expect(find.text('caro'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the tabs can be reached on a small phone on its side with large text', (
    tester,
  ) async {
    tester.platformDispatcher.textScaleFactorTestValue = 2;
    addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
    final app = TestApp();
    await app.pump(tester, size: const Size(852, 340));
    await tester.ensureVisible(find.text('Analyse'));
    await tester.tap(find.text('Analyse'));
    await settle(tester);
    expect(tester.widget<NavigationRail>(find.byType(NavigationRail)).selectedIndex, 4);
    expect(tester.takeException(), isNull);
    await app.close(tester);
  });
}
