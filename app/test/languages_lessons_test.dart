import 'dart:io';
import 'dart:math';

import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/l10n/app_localizations.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'learn_support.dart';
import 'support.dart';

/// Some languages need more room than English. In each of them this walks through the lesson with the longest
/// text of every group, on the smallest phone with large letters.
void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
    await loadEveryLetter();
  });

  for (final language in languageNames.keys.where((code) => code != 'en')) {
    testWidgets('the longest lessons fit in $language', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = 2;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final strings = lookupStrings(Locale(language));
      final groups = [
        for (final id in LessonGroup.order)
          parseLessons(File('assets/lessons/$language/$id.txt').readAsStringSync()).group!,
      ];
      final app = TestApp(hub: FakeHub()..isBroken = true, readLessons: () => groups);
      await live(tester, () async {
        await answerFirstRun(app.database);
        await SettingsWriter(app.database).language(language);
      });
      for (final group in groups) {
        int longest(Lesson lesson) => [
          lesson.goal.length,
          for (final step in lesson.steps)
            switch (step) {
              SayStep(:final text) => text.length,
              PuzzlesStep() => 0,
              AskStep(:final ask, :final done) => max(ask.length, done.length),
            },
        ].reduce((a, b) => a > b ? a : b);
        final lesson = group.lessons.reduce((a, b) => longest(a) >= longest(b) ? a : b);
        await tester.pumpWidget(const SizedBox());
        await app.pump(
          tester,
          size: const Size(320, 568),
          home: StepScreen(group: group, lesson: lesson),
        );
        await loadPieces(tester);
        for (final (i, step) in lesson.steps.indexed) {
          final what = '$language ${lesson.id} step ${i + 1}';
          await settle(tester);
          expect(tester.takeException(), isNull, reason: what);
          await solve(tester, step);
          expect(tester.takeException(), isNull, reason: '$what done');
          await tapText(tester, strings.continueAction);
        }
        await settle(tester);
        expect(tester.takeException(), isNull, reason: '$language ${lesson.id} finished');
      }
      await app.close(tester);
    }, timeout: const Timeout(Duration(minutes: 2)));
  }
}
