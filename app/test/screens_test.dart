import 'dart:math' show Random;

import 'package:chessground/chessground.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/quiz/quiz_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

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
      final app = TestApp(courses: allCourses);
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
      await picture(tester, 'learned_line_${brightness.name}');
      await tester.tap(find.text('Learn it again'));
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

    testWidgets('quiz, search and settings in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final app = TestApp(courses: allCourses);
      await tester.runAsync(() => remember(app));
      final questions = [
        for (final kind in [QuizKind.why, QuizKind.threat, QuizKind.pieceHome, QuizKind.structure])
          _question(kind),
      ];
      await app.pump(
        tester,
        home: QuizScreen(mode: QuizMode.exam, questions: questions),
      );
      await loadPieces(tester);
      for (final (i, question) in questions.indexed) {
        await settle(tester);
        await picture(tester, 'quiz_${question.kind.name}_${brightness.name}');
        await answer(tester, question, right: i.isEven);
        await settle(tester);
        await picture(tester, 'quiz_${question.kind.name}_answered_${brightness.name}');
        await tester.tap(find.text(i == questions.length - 1 ? 'See the result' : 'Next'));
      }
      await settle(tester);
      await picture(tester, 'quiz_result_${brightness.name}');

      await tester.pumpWidget(const SizedBox());
      await app.pump(tester);
      await loadPieces(tester);
      await tester.tap(find.byTooltip('Settings'));
      await settle(tester);
      await picture(tester, 'settings_${brightness.name}');
      await tapText(tester, 'Board and look');
      await settle(tester);
      await loadPieces(tester);
      await settle(tester);
      await picture(tester, 'settings_look_${brightness.name}');
      await tester.pageBack();
      await settle(tester);
      await tester.pageBack();
      await settle(tester);
      await tester.tap(find.text('Openings'));
      await settle(tester);
      await tester.enterText(find.byType(EditableText), 'dragon');
      await settle(tester);
      await picture(tester, 'search_${brightness.name}');
      await tester.enterText(find.byType(EditableText), 'e4 e5 Nf3 Nc6 Bc4 Bc5');
      await settle(tester);
      await tester.tap(find.text('Italian Game: Giuoco Piano').first);
      await settle(tester);
      await picture(tester, 'named_opening_${brightness.name}');
      await app.close(tester);
    });
  }

  testWidgets('screens in a right-to-left language', (tester) async {
    final app = TestApp(courses: allCourses);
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
        await expectLater(tester, meetsGuideline(androidTapTargets));
        await expectLater(tester, meetsGuideline(iOSTapTargets));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
      }

      final app = TestApp(courses: allCourses);
      await tester.runAsync(() => remember(app));
      await app.pump(tester, size: size);
      await loadPieces(tester);
      await check();
      await tester.tap(find.text('Openings'));
      await check();
      await tester.ensureVisible(find.text('Italian Game').last);
      await settle(tester);
      await tester.tap(find.text('Italian Game').last);
      await check();
      await tester.tap(find.text('Learn the next line'));
      await check();
      await tester.tap(find.text('Start'));
      await check();
      semantics.dispose();
      await app.close(tester);
    });

    testWidgets('every kind of question fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      final app = TestApp(courses: allCourses);
      final questions = [for (final kind in QuizKind.values) _question(kind, longest: true)];
      await app.pump(
        tester,
        size: size,
        home: QuizScreen(mode: QuizMode.exam, questions: questions),
      );
      await loadPieces(tester);
      Future<void> check(String what) async {
        await settle(tester);
        expect(tester.takeException(), isNull, reason: what);
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: what);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: what);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: what);
      }

      for (final (i, question) in questions.indexed) {
        await check('$question before the answer');
        await answer(tester, question, right: i.isOdd);
        await check('$question after the answer');
        await tester.tap(find.text(i == questions.length - 1 ? 'See the result' : 'Next'));
      }
      await check('the result');
      semantics.dispose();
      await app.close(tester);
    });

    testWidgets('settings and search fit $name', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final app = TestApp(courses: allCourses);
      await app.pump(tester, size: size);
      await tester.tap(find.byTooltip('Settings'));
      await settle(tester);
      expect(tester.takeException(), isNull);
      await tester.pageBack();
      await settle(tester);
      await tester.tap(find.text('Openings'));
      await settle(tester);
      await tester.enterText(find.byType(EditableText), 'C50');
      await settle(tester);
      expect(tester.takeException(), isNull);
      await app.close(tester);
    });
  }
}

/// The first question of a kind in the bundled lines, or the one with the most text.
Question _question(QuizKind kind, {bool longest = false}) {
  final maker = QuizMaker(
    allCourses,
    // Without a database of names, that kind is made up from the course's own data.
    openingName: kind == QuizKind.nameOpening
        ? (key) =>
              'Opening ${key.hashCode % 9973}: Neo-Grünfeld Variation, Long Main Line, Old Defense'
        : (_) => null,
    random: Random(1),
  );
  final questions = [
    for (final course in allCourses)
      for (final chapter in course.chapters)
        ...maker.questions(course, chapter).where((q) => q.kind == kind),
  ];
  if (longest) questions.sort((a, b) => _length(b).compareTo(_length(a)));
  return questions.first;
}

int _length(Question question) => question is ChoiceQuestion
    ? question.choices.fold(
        question.explanation?.length ?? 0,
        (n, c) => n + c.text.length + (c.whyNot?.length ?? 0),
      )
    : 0;
