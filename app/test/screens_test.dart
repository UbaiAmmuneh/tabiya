import 'package:chessground/chessground.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'lesson_flow_test.dart' show settle, tapMove;
import 'support.dart';

/// Pictures of the main screens. After an intended change, look at the new pictures and then run
/// `flutter test --update-goldens test/screens_test.dart`.
void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  /// Decodes the piece pictures, which needs real time and not the test's pretend clock.
  Future<void> loadPieces(WidgetTester tester) async {
    await tester.runAsync(
      () => ChessgroundImages.instance.loadAll(PieceSet.cburnettAssets, devicePixelRatio: 3),
    );
    await tester.pump();
  }

  /// Marks some moves as remembered for different lengths of time.
  Future<void> remember(TestApp app) async {
    final scheduler = MemoryScheduler(fuzz: false);
    final moves = italian.cards.values.toList();
    for (final (i, move) in moves.take(11).indexed) {
      var now = app.now.subtract(const Duration(days: 400));
      for (var n = 0; n < (i < 3 ? 8 : 11 - i); n++) {
        const answer = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5));
        final state = await app.database.record(
          scheduler,
          cardId: move.card,
          courseId: italian.id,
          answer: answer,
          now: now,
        );
        now = state.due;
      }
    }
    await app.database.markLearned(italian.chapters[0].id, app.now);
    await app.database.markLearned(italian.chapters[1].id, app.now);
  }

  for (final brightness in Brightness.values) {
    testWidgets('screens in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final app = TestApp();
      await tester.runAsync(() => remember(app));
      await app.pump(tester);
      await loadPieces(tester);
      await settle(tester);
      await picture(tester, 'today_${brightness.name}');

      await tester.tap(find.text('Openings'));
      await settle(tester);
      await picture(tester, 'openings_${brightness.name}');

      await tester.tap(find.text('Italian Game').last);
      await settle(tester);
      await picture(tester, 'map_${brightness.name}');

      await tester.tap(find.text(italian.chapters.first.title));
      await settle(tester);
      await tester.tap(find.text('Start'));
      await settle(tester);
      await tapMove(tester, 'e2e4');
      await settle(tester);
      await tapMove(tester, 'g1f3');
      await settle(tester);
      await picture(tester, 'lesson_${brightness.name}');
      await tapMove(tester, 'f1c4');
      await settle(tester);
      await tapMove(tester, 'f3g5');
      await settle(tester);
      await picture(tester, 'mistake_${brightness.name}');
      for (final move in ['c2c3', 'd2d3', 'e2e4', 'g1f3']) {
        await tapMove(tester, move);
        await settle(tester);
      }
      await picture(tester, 'marked_piece_${brightness.name}');
      for (final move in ['f1c4', 'c2c3', 'd2d3', 'e2e4', 'g1f3', 'f1c4', 'c2c3', 'd2d3']) {
        await tapMove(tester, move);
        await settle(tester);
      }
      await picture(tester, 'done_${brightness.name}');
      await app.close(tester);
    });
  }

  testWidgets('screens in a right-to-left language', (tester) async {
    final app = TestApp();
    await tester.runAsync(() => remember(app));
    await app.pump(tester, direction: TextDirection.rtl);
    await loadPieces(tester);
    await settle(tester);
    await picture(tester, 'today_rtl');
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.tap(find.text('Italian Game').last);
    await settle(tester);
    await picture(tester, 'map_rtl');
    await app.close(tester);
  });

  for (final (name, size, scale) in [
    ('a small phone with large text', const Size(320, 568), 1.6),
    ('a phone on its side', const Size(844, 390), 1.0),
    ('a tablet', const Size(1024, 1366), 1.0),
  ]) {
    testWidgets('every screen fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      Future<void> check() async {
        await settle(tester);
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargetGuideline));
        await expectLater(tester, meetsGuideline(iOSTapTargetGuideline));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      final app = TestApp();
      await tester.runAsync(() => remember(app));
      await app.pump(tester, size: size);
      await loadPieces(tester);
      await check();
      await tester.tap(find.text('Openings'));
      await check();
      await tester.tap(find.text('Italian Game').last);
      await check();
      await tester.tap(find.text('Learn the next line'));
      await check();
      await tester.tap(find.text('Start'));
      await check();
      semantics.dispose();
      await app.close(tester);
    });
  }
}
