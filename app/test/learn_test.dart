import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/learn/group_screen.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'learn_support.dart';
import 'support.dart';

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<void> picture(WidgetTester tester, String name) =>
      expectLater(find.byType(WidgetsApp), matchesGoldenFile('screens/$name.png'));

  testWidgets('a lesson is learned, remembered and followed by the next', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.text('Learn'));
    await settle(tester);
    expect(find.text('Start here'), findsOneWidget);
    final first = allLessons.first.lessons.first;
    expect(find.text(first.goal), findsOneWidget);
    await tester.tap(find.text('Start the lesson'));
    await settle(tester);
    for (final step in first.steps) {
      await solve(tester, step);
      await tester.tap(find.text('Continue'));
      await settle(tester);
    }
    expect(find.text('Lesson finished'), findsOneWidget);
    expect(find.text('Not one mistake.'), findsOneWidget);
    final second = allLessons.first.lessons[1];
    expect(find.text('Next lesson: ${second.title}'), findsOneWidget);
    await tester.tap(find.text('Next lesson'));
    await settle(tester);
    expect(find.text(second.title), findsWidgets);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.text('Go on with'), findsOneWidget);
    expect(find.text(second.goal), findsOneWidget);
    expect(find.text('1 of ${allLessons.first.lessons.length} lessons done'), findsOneWidget);
    await tester.tap(find.text(allLessons.first.title));
    await settle(tester);
    expect(find.text('Done without a mistake'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('puzzles in a lesson are remembered without changing the rating', (tester) async {
    final app = TestApp();
    final free = lesson('first-skills-free');
    await app.pump(
      tester,
      home: StepScreen(group: groupOf(free), lesson: free),
    );
    for (final step in free.steps) {
      await settle(tester);
      await solve(tester, step);
      await tester.tap(find.text('Continue'));
    }
    await settle(tester);
    final attempts = await live(tester, () => app.database.watchPuzzleAttempts().first);
    expect(attempts, isNotEmpty);
    expect(attempts.every((a) => a.correct && a.ratingAfter == null), isTrue);
    await app.close(tester);
  });

  for (final brightness in Brightness.values) {
    testWidgets('lessons in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final mode = brightness.name;
      final app = TestApp();
      await tester.runAsync(() async {
        for (final (i, lesson) in allLessons.first.lessons.take(5).indexed) {
          await app.database.saveLesson(lesson.id, mistakes: i % 3, now: app.now);
        }
      });
      await app.pump(tester);
      await loadPieces(tester);
      await tester.tap(find.text('Learn'));
      await settle(tester);
      await picture(tester, 'learn_$mode');
      await tester.tap(find.text(allLessons.first.title));
      await settle(tester);
      await picture(tester, 'learn_group_$mode');
      expect(find.byType(GroupScreen), findsOneWidget);

      /// Opens a lesson at its first step of a kind.
      Future<LessonStep> open(String id, bool Function(LessonStep step) isWanted) async {
        await tester.pumpWidget(const SizedBox());
        final wanted = lesson(id);
        final at = wanted.steps.indexWhere(isWanted);
        await app.pump(
          tester,
          home: StepScreen(group: groupOf(wanted), lesson: wanted, firstStep: at),
        );
        await loadPieces(tester);
        await settle(tester);
        return wanted.steps[at];
      }

      await open('rules-rook', (s) => s is SayStep);
      await picture(tester, 'step_say_$mode');
      final collect = await open('rules-rook', (s) => s is CollectStep) as CollectStep;
      await picture(tester, 'step_collect_$mode');
      await solve(tester, collect);
      await picture(tester, 'step_collect_done_$mode');
      final tap = await open('first-skills-attacked', (s) => s is TapStep) as TapStep;
      await tapSquare(tester, tap.squares.first!.name);
      await tapSquare(tester, 'e8');
      await settle(tester);
      await picture(tester, 'step_tap_wrong_$mode');
      final choose = await open('first-skills-free', (s) => s is ChooseStep) as ChooseStep;
      await tapText(tester, choose.options.last.text);
      await settle(tester);
      await picture(tester, 'step_choose_wrong_$mode');
      final find_ = await open('first-skills-queen', (s) => s is FindStep) as FindStep;
      await tapMove(tester, find_.wrong.keys.first);
      await settle(tester);
      await picture(tester, 'step_find_wrong_$mode');
      await solve(tester, find_);
      await picture(tester, 'step_find_done_$mode');
      await open('first-skills-queen', (s) => s is PlayStep);
      await picture(tester, 'step_play_$mode');
      await app.close(tester);
    });
  }
}
