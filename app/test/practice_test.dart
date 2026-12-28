import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/quiz/quiz_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  setUpAll(loadFonts);

  Future<void> learned(WidgetTester tester, TestApp app, int lines) => tester.runAsync(() async {
    final scheduler = MemoryScheduler(fuzz: false);
    for (final chapter in italian.chapters.take(lines)) {
      await app.database.markLearned(chapter.id, app.now);
      for (final move in chapter.learnerMoves) {
        await app.database.record(
          scheduler,
          cardId: move.card,
          courseId: italian.id,
          answer: const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 4)),
          now: app.now,
        );
      }
    }
  });

  testWidgets('a speed run ends at the first miss, which comes back sooner', (tester) async {
    final app = TestApp();
    await learned(tester, app, 3);
    await app.pump(tester);
    await settle(tester);
    await tester.ensureVisible(find.text('Speed run'));
    await tester.tap(find.text('Speed run'));
    // Time matters here, so nothing may wait for long.
    Future<void> beat() async {
      for (var i = 0; i < 8; i++) {
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    await beat();
    final questions = tester.widget<QuizScreen>(find.byType(QuizScreen)).questions;
    for (final question in questions.take(3)) {
      await answer(tester, question);
      await beat();
    }
    final missed = (questions[3] as MoveQuestion).first;
    final before = await tester.runAsync(() => app.database.watchCards().first);
    await answer(tester, questions[3], right: false);
    await beat();
    expect(find.text('Not quite'), findsOneWidget);
    await tester.tap(find.text('See the result'));
    await settle(tester);
    expect(find.text('3 moves found'), findsOneWidget);
    expect(find.text('That is your best run yet.'), findsOneWidget);
    expect(find.text('Worth another look'), findsOneWidget);
    await tester.tap(find.text('Finish'));
    await settle(tester);
    expect(find.textContaining('Your best: 3'), findsOneWidget);

    final after = await tester.runAsync(() => app.database.watchCards().first);
    expect(after![missed.card]!.due.isBefore(before![missed.card]!.due), isTrue);
    final answers = await tester.runAsync(() => app.database.select(app.database.reviews).get());
    expect(answers!.last.cardId, missed.card);
    expect(answers.last.wrongTries, 1);
    await app.close(tester);
  });

  testWidgets('a speed run ends when the minute is over', (tester) async {
    final app = TestApp();
    await learned(tester, app, 3);
    await app.pump(tester);
    await settle(tester);
    await tester.ensureVisible(find.text('Speed run'));
    await tester.tap(find.text('Speed run'));
    await tester.pump(const Duration(milliseconds: 500));
    await tester.pump(const Duration(milliseconds: 500));
    expect(find.byType(QuizScreen), findsOneWidget);
    for (var second = 0; second < 61; second++) {
      await tester.pump(const Duration(seconds: 1));
    }
    expect(find.text('No moves this time'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the exam needs three lines and comes once a week', (tester) async {
    final beginner = TestApp();
    await learned(tester, beginner, 2);
    await beginner.pump(tester);
    await settle(tester);
    expect(find.text('Quick quiz'), findsOneWidget);
    expect(find.text('Weekly exam'), findsNothing);
    await beginner.close(tester);

    final app = TestApp();
    await learned(tester, app, 3);
    await app.pump(tester);
    await settle(tester);
    await tester.ensureVisible(find.text('Weekly exam'));
    await tester.tap(find.text('Weekly exam'));
    final questions = await takeQuiz(tester, wrong: {4});
    expect(questions, hasLength(20));
    await tester.pump();
    expect(find.text('Again in 7 days'), findsOneWidget);
    await app.wait(tester, const Duration(days: 7));
    await settle(tester);
    expect(find.text('Twenty questions on everything you know'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('new lines come only from the openings being learned', (tester) async {
    final app = TestApp(courses: [italian, ruyLopez]);
    await app.pump(tester);
    expect(find.text(italian.chapters.first.title), findsOneWidget);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await tapText(tester, 'Openings you learn');
    await settle(tester);
    await tester.tap(find.text('Italian Game'));
    await tester.tap(find.text('Ruy Lopez'));
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    await tester.pageBack();
    await settle(tester);
    expect(find.text(ruyLopez.chapters.first.title), findsOneWidget);
    expect(find.text(italian.chapters.first.title), findsNothing);
    await app.close(tester);
  });

  testWidgets('the recall target changes how soon moves come back', (tester) async {
    final app = TestApp();
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await tapText(tester, 'Learning');
    await settle(tester);
    await tapText(tester, '95%');
    await settle(tester);
    final saved = await tester.runAsync(() => app.database.watchSettings().first);
    expect(AppSettings.from(saved!).recallTarget, 0.95);
    await app.close(tester);
  });

  testWidgets('any named opening can be found and looked at', (tester) async {
    final app = TestApp(courses: [italian, openGames]);
    await app.pump(tester);
    await tester.tap(find.text('Openings'));
    await settle(tester);
    await tester.enterText(find.byType(EditableText), 'nothing like this');
    await settle(tester);
    expect(find.textContaining('No opening matches'), findsOneWidget);
    await tester.enterText(find.byType(EditableText), 'e4 e5 Nf3 Nc6 Bc4 Bc5 c3 Nf6 d3');
    await settle(tester);
    await tester.tap(find.textContaining('Giuoco Pianissimo').first);
    await settle(tester);
    expect(find.text('Learn it in Italian Game'), findsOneWidget);
    expect(find.text('What people play here'), findsOneWidget);
    await tester.tap(find.text('Learn it in Italian Game'));
    await settle(tester);
    expect(find.text(italian.summary), findsOneWidget);
    await app.close(tester);
  });
}
