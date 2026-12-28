import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/widgets.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' show OpenMode, sqlite3;
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/first_run/welcome_screen.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/learn/step_runner.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya/quiz/quiz_screen.dart';
import 'package:tabiya/today/session.dart';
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

  Future<AppSettings> settings(WidgetTester tester, TestApp app) async => AppSettings.from({
    for (final row in await live(tester, () => app.database.select(app.database.settings).get()))
      row.name: row.value,
  });

  Future<void> choose(WidgetTester tester, String answer) async {
    await tapText(tester, answer);
    await settle(tester);
  }

  test('all suggested openings exist and are for the right side', () {
    final courses = {for (final course in allCourses) course.id: course};
    for (final id in firstOpenings.white) {
      expect(courses[id]!.side, Side.white, reason: id);
    }
    for (final (ids, first) in [(firstOpenings.againstE4, 'e4'), (firstOpenings.againstD4, 'd4')]) {
      for (final id in ids) {
        expect(courses[id]!.side, Side.black, reason: id);
        expect(courses[id]!.chapters.first.moves.first.san, first, reason: id);
      }
    }
    for (final experience in [null, ...Experience.values]) {
      final [white, e4, d4] = openingsFor(experience);
      expect(firstOpenings.white, contains(white));
      expect(firstOpenings.againstE4, contains(e4));
      expect(firstOpenings.againstD4, contains(d4));
    }
  });

  testWidgets('someone new to chess gets two questions and then a lesson', (tester) async {
    final app = TestApp(courses: allCourses, isNew: true);
    await app.pump(tester);
    await settle(tester);
    expect(find.text('Today'), findsNothing);
    await choose(tester, 'I am new to chess');
    await choose(tester, '10 minutes');
    expect(find.text('Start with one lesson'), findsOneWidget);
    expect(find.text(allLessons.first.lessons.first.title), findsOneWidget);
    expect(find.textContaining('puzzle'), findsNothing);
    final saved = await settings(tester, app);
    expect(saved.isWelcomed, isTrue);
    expect(saved.minutes, 10);
    expect(saved.play.level, 1);

    // The day goes from lesson to lesson.
    await choose(tester, 'Start');
    for (final lesson in allLessons.first.lessons.take(2)) {
      expect(find.text(lesson.title), findsWidgets);
      expect(find.byType(StepScreen), findsOneWidget);
      for (final step in lesson.steps) {
        await solve(tester, step);
        await settle(tester);
        await tapText(tester, 'Continue');
        await settle(tester);
      }
      await tapText(tester, 'Continue');
      await settle(tester);
    }
    expect(find.text('Done for today'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the answers decide what is offered', (tester) async {
    final app = TestApp(courses: allCourses, isNew: true);
    await app.pump(tester);
    await settle(tester);
    await choose(tester, 'I play often');
    await choose(tester, 'Learn openings');
    await choose(tester, '20 minutes');
    await choose(tester, 'London System');
    await choose(tester, 'Learn these');
    await choose(tester, 'Start without the test');
    expect(find.text('Today'), findsWidgets);
    final saved = await settings(tester, app);
    expect(saved.experience, Experience.club);
    expect(saved.goal, Goal.openings);
    expect(saved.minutes, 20);
    expect(saved.chosen, {'london-system', 'caro-kann', 'queens-gambit-declined'});
    expect(saved.startGroup, firstGroupFor(Experience.club, Experience.club.guess));
    expect(saved.play.level, botLevelFor(Experience.club.guess));
    final rating = await live(tester, app.database.puzzleRating);
    expect(rating.value, Experience.club.guess);
    await app.close(tester);
  });

  testWidgets('every question can be skipped, and going back keeps the answers', (tester) async {
    final app = TestApp(courses: allCourses, isNew: true);
    await app.pump(tester);
    await settle(tester);
    await choose(tester, 'I play tournaments');
    await tester.tap(find.byTooltip('Back'));
    await settle(tester);
    expect(find.text('How much chess do you know?'), findsOneWidget);
    for (var i = 0; i < 4; i++) {
      await choose(tester, 'Skip');
    }
    await choose(tester, 'Start without the test');
    expect(find.text('Start with one line'), findsOneWidget);
    final saved = await settings(tester, app);
    expect(saved.experience, Experience.advanced);
    expect(saved.goal, Goal.all);
    expect(saved.chosen, AppSettings.starterOpenings);

    // It is not asked again.
    await tester.pumpWidget(const SizedBox());
    await app.pump(tester);
    await settle(tester);
    expect(find.text('How much chess do you know?'), findsNothing);
    await app.close(tester);
  });

  testWidgets('someone who has used the app before is not asked', (tester) async {
    final app = TestApp(courses: allCourses, isNew: true);
    await live(tester, () => app.database.saveLesson('rules-rook', mistakes: 0, now: app.now));
    await app.pump(tester);
    await settle(tester);
    expect(find.text('How much chess do you know?'), findsNothing);
    expect(find.text('Today'), findsWidgets);
    await app.close(tester);
  });

  testWidgets('the test finds the level of someone who solves everything', (tester) async {
    final app = _CloseApp();
    await app.pump(tester);
    await settle(tester);
    await choose(tester, 'I know the rules');
    await choose(tester, 'A bit of everything');
    await choose(tester, '10 minutes');
    await choose(tester, 'Learn these');
    await choose(tester, 'Solve 12 puzzles');
    final ratings = <int>[];
    for (var i = 0; i < Placement.length; i++) {
      final puzzle = tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle.puzzle;
      ratings.add(puzzle.rating);
      if (i == 3) {
        await tapText(tester, "I don't know");
        await settle(tester);
        continue;
      }
      for (var m = 1; m < puzzle.moves.length; m += 2) {
        await tapMove(tester, puzzle.moves[m]);
        await tester.pump(const Duration(milliseconds: 700));
        await tester.pump(const Duration(milliseconds: 700));
      }
      await settle(tester);
    }
    expect(ratings.last, greaterThan(ratings.first + 300));
    expect(ratings[4], lessThan(ratings[3]));
    expect(find.textContaining('Your puzzle rating is about'), findsOneWidget);
    await choose(tester, 'Finish');
    expect(find.text('Today'), findsWidgets);

    final rating = await live(tester, app.database.puzzleRating);
    expect(rating.value, greaterThan(1100));
    final saved = await settings(tester, app);
    expect(saved.startGroup, firstGroupFor(Experience.rules, rating.value));
    expect(saved.play.level, botLevelFor(rating.value));
    // Tests are neither practice nor part of the day's puzzles.
    expect(find.text('Carry on'), findsNothing);
    expect(find.text('Solve 5 puzzles'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a test left early changes nothing', (tester) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await tapText(tester, 'Learning');
    await settle(tester);
    final before = await settings(tester, app);
    await choose(tester, 'Find your level');
    await tapText(tester, "I don't know");
    await settle(tester);
    await tester.tap(find.byTooltip('Close'));
    await settle(tester);
    expect(find.text('Learning'), findsOneWidget);
    expect((await live(tester, app.database.puzzleRating)).solved, 0);
    expect((await settings(tester, app)).play.level, before.play.level);
    await app.close(tester);
  });

  testWidgets('a finished test counts even when its result is closed with the back button', (
    tester,
  ) async {
    final app = TestApp(courses: allCourses);
    await app.pump(tester);
    await tester.tap(find.byTooltip('Settings'));
    await settle(tester);
    await tapText(tester, 'Learning');
    await settle(tester);
    await choose(tester, 'I am new to chess');
    await choose(tester, 'Find your level');
    for (var i = 0; i < Placement.length; i++) {
      await tapText(tester, "I don't know");
      await settle(tester);
    }
    expect(find.textContaining('Your puzzle rating is about'), findsOneWidget);
    await tester.binding.handlePopRoute();
    await settle(tester);
    expect(find.text('Learning'), findsOneWidget);
    expect((await live(tester, app.database.puzzleRating)).solved, Placement.length);

    // Someone who is not new to chess after all can say so.
    expect((await settings(tester, app)).startGroup, 'rules');
    await tester.drag(find.byType(ListView), const Offset(0, 800));
    await choose(tester, 'I know the rules');
    expect((await settings(tester, app)).startGroup, 'first-skills');
    await app.close(tester);
  });

  testWidgets('something that cannot be read is said, and can be tried again', (tester) async {
    var isBroken = true;
    final app = TestApp(readLessons: () => isBroken ? throw StateError('broken') : allLessons);
    await app.pump(tester);
    await tester.pump(const Duration(seconds: 1));
    expect(find.text('Something could not be read'), findsOneWidget);
    isBroken = false;
    await tester.tap(find.text('Try again'));
    await settle(tester);
    expect(find.text('Something could not be read'), findsNothing);
    expect(find.text('Start with one line'), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('the quiz of a long day is as long as promised', (tester) async {
    final app = TestApp(courses: allCourses);
    final chapters = italian.chapters.take(4).toList();
    await live(tester, () async {
      for (final (i, chapter) in chapters.indexed) {
        await app.database.markLearned(chapter.id, app.now.subtract(Duration(days: i < 2 ? 2 : 0)));
      }
      await app.database.saveLesson(allLessons.first.lessons.first.id, mistakes: 0, now: app.now);
    });
    await app.pump(tester);
    await live(tester, () => SettingsWriter(app.database).minutes(30));
    await settle(tester);
    expect(find.text('Answer 10 questions'), findsOneWidget);
    await choose(tester, 'Carry on');
    expect(tester.widget<QuizScreen>(find.byType(QuizScreen)).questions, hasLength(10));
    await app.close(tester);
  });

  testWidgets('a lesson done again brings other puzzles', (tester) async {
    final app = TestApp();
    final group = allLessons.firstWhere(
      (g) => g.lessons.any((l) => l.steps.any((s) => s is PuzzlesStep)),
    );
    final lesson = group.lessons.firstWhere((l) => l.steps.any((s) => s is PuzzlesStep));
    Future<Set<String>> open() async {
      await tester.pumpWidget(const SizedBox());
      await app.pump(
        tester,
        home: StepScreen(
          group: group,
          lesson: lesson,
          firstStep: lesson.steps.indexWhere((s) => s is PuzzlesStep),
        ),
      );
      await settle(tester);
      return {for (final puzzle in (runner(tester) as PuzzlesRunner).puzzles) puzzle.code};
    }

    final first = await open();
    expect(first, isNotEmpty);
    await live(tester, () async {
      for (final code in first) {
        await app.database.savePuzzle(
          code,
          isCorrect: true,
          mode: PuzzleMode.lesson,
          now: app.now.subtract(const Duration(days: 3)),
        );
      }
    });
    expect((await open()).intersection(first), isEmpty);
    await app.close(tester);
  });

  testWidgets('puzzles of the day begin with the ones that are due again', (tester) async {
    final app = TestApp(courses: allCourses);
    await live(tester, () async {
      await app.database.savePuzzle(
        '02yoc',
        isCorrect: false,
        mode: PuzzleMode.mixed,
        difficulty: 982,
        now: app.now.subtract(const Duration(days: 2)),
      );
      final write = SettingsWriter(app.database);
      await write.goal(Goal.skills);
      await write.minutes(5);
      await write.welcomed();
      for (final lesson in allLessons.first.lessons.take(1)) {
        await app.database.saveLesson(lesson.id, mistakes: 0, now: app.now);
      }
    });
    await app.pump(tester);
    await live(tester, () => SettingsWriter(app.database).goal(Goal.skills));
    await settle(tester);
    await choose(tester, 'Carry on');
    final puzzle = tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle.puzzle;
    expect(puzzle.code, '02yoc');
    expect(find.text('You have missed this one before.'), findsOneWidget);
    await app.close(tester);
  });

  const sizes = {'phone': Size(390, 844), 'small': Size(320, 568), 'side': Size(844, 390)};
  for (final MapEntry(key: name, value: size) in sizes.entries) {
    testWidgets('the first run fits and can be used on a $name', (tester) async {
      final handle = tester.ensureSemantics();
      tester.platformDispatcher.textScaleFactorTestValue = name == 'small' ? 1.6 : 1;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final app = TestApp(courses: allCourses, isNew: true);
      await app.pump(tester, size: size);
      await loadPieces(tester);
      await settle(tester);
      for (final page in ['experience', 'goal', 'minutes', 'openings', 'level']) {
        await expectLater(tester, meetsGuideline(androidTapTargets), reason: page);
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline), reason: page);
        await expectLater(tester, meetsGuideline(textContrastGuideline), reason: page);
        if (name == 'phone') await picture(tester, 'welcome_$page');
        if (page != 'level') await choose(tester, 'Skip');
      }
      await choose(tester, 'Solve 12 puzzles');
      await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
      for (var i = 0; i < Placement.length; i++) {
        await tapText(tester, "I don't know");
        await settle(tester);
      }
      await expectLater(tester, meetsGuideline(textContrastGuideline));
      await tapText(tester, 'Finish');
      await settle(tester);
      expect(find.text('Today'), findsWidgets);
      if (name == 'phone') await picture(tester, 'today_first_day');
      await app.close(tester);
      handle.dispose();
    });
  }
}

/// The app with puzzles that are as hard as was asked for. Usually they are drawn from all within a
/// hundred points of it, so an easier one may turn out harder than the one before.
class _CloseApp extends TestApp {
  _CloseApp() : super(courses: allCourses, isNew: true);

  final _close = _ClosePuzzles(sqlite3.open('assets/content.db', mode: OpenMode.readOnly));

  @override
  ContentDatabase get content => _close;

  @override
  Future<void> close(WidgetTester tester) async {
    await super.close(tester);
    super.content.close();
  }
}

class _ClosePuzzles extends ContentDatabase {
  _ClosePuzzles(super.db);

  @override
  List<Puzzle> puzzles({
    required int rating,
    String? theme,
    int count = 10,
    int spread = 5,
    Set<String> seen = const {},
  }) => super.puzzles(rating: rating, theme: theme, count: count, spread: spread, seen: seen);
}
