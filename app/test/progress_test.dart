import 'dart:math';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/widgets.dart' hide Row;
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' show OpenMode, Row, sqlite3;
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya/progress/progress_charts.dart';
import 'package:tabiya/today/week_track.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

final _today = DateTime(2027, 1, 4, 9);
DateTime _daysAgo(int days, [int hour = 9]) =>
    DateTime(_today.year, _today.month, _today.day - days, hour);

/// Two months of learning, games and puzzles.
Future<void> _practise(TestApp app) async {
  final database = app.database;
  final scheduler = MemoryScheduler(fuzz: false);
  const good = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5));
  Future<void> learn(Course course, Iterable<Chapter> chapters, List<int> days) async {
    for (final (i, chapter) in chapters.indexed) {
      await database.markLearned(chapter.id, _daysAgo(days.first - i));
      for (final move in chapter.learnerMoves) {
        for (final day in days) {
          await database.record(
            scheduler,
            cardId: move.card,
            courseId: course.id,
            answer: good,
            now: _daysAgo(max(0, day - i)),
          );
        }
      }
    }
  }

  await learn(italian, italian.chapters.take(3), [60, 58, 52, 35]);
  await learn(italian, italian.chapters.skip(3).take(4), [20, 17, 9]);
  await learn(italian, italian.chapters.skip(7).take(3), [6, 3]);
  await learn(ruyLopez, ruyLopez.chapters.take(2), [4, 2]);
  await learn(ruyLopez, ruyLopez.chapters.skip(2).take(2), [2, 2]);
  await learn(ruyLopez, ruyLopez.chapters.skip(4).take(1), [1]);
  for (final lesson in allLessons.first.lessons) {
    await database.saveLesson(lesson.id, mistakes: 0, now: _daysAgo(50));
  }
  // Wins most of the time, so the rating climbs.
  for (var i = 0; i < 12; i++) {
    final at = _daysAgo(48 - i * 4);
    final level = botLevels[i ~/ 4];
    final game = await database.startGame(
      GameSetup(level: level.number, side: Side.white, withCoach: false),
      learner: Side.white,
      now: at,
    );
    await database.finishGame(
      game.id,
      GameResult(GameEnding.checkmate, winner: i % 4 == 1 ? Side.black : Side.white),
      opponent: level.rating,
    );
  }
  // The same ones every time, for the pictures.
  final content = sqlite3.open('assets/content.db', mode: OpenMode.readOnly);
  List<Row> puzzles(String theme) => content.select(
    'SELECT code, puzzles.rating FROM puzzle_themes JOIN puzzles ON puzzles.id = puzzle '
    'WHERE theme = (SELECT id FROM themes WHERE name = ?) AND puzzle_themes.rating > 850 '
    'ORDER BY puzzle_themes.rating, puzzle LIMIT 24',
    [theme],
  );
  // Good at forks, bad at mates in two.
  for (final (theme, share) in [('fork', 5), ('mateIn2', 2), ('pin', 4)]) {
    for (final (i, puzzle) in puzzles(theme).indexed) {
      await database.savePuzzle(
        puzzle['code'] as String,
        isCorrect: i % 5 < share,
        mode: PuzzleMode.mixed,
        now: _daysAgo(40 - i, 10),
        difficulty: puzzle['rating'] as int,
      );
    }
  }
  content.close();
}

/// The page behind this one has a list too.
Future<void> scrollTo(WidgetTester tester, Finder what) =>
    tester.dragUntilVisible(what, find.byType(ListView).last, const Offset(0, -200));

void main() {
  setUpAll(() async {
    await loadFonts();
    await loadIcons();
  });

  Future<TestApp> open(WidgetTester tester, {Size size = const Size(390, 844)}) async {
    final app = TestApp(courses: [italian, ruyLopez]);
    await live(tester, () => _practise(app));
    await app.pump(tester, size: size);
    await tester.ensureVisible(find.byType(WeekTrack));
    await tester.tap(find.byType(WeekTrack));
    await settle(tester);
    return app;
  }

  testWidgets('the progress page tells where the learner stands', (tester) async {
    final app = await open(tester);
    expect(find.text('Your progress'), findsOneWidget);
    final due = tester.widget<ReviewBars>(find.byType(ReviewBars)).counts;
    expect(due.reduce((a, b) => a + b), greaterThan(0));
    expect(find.text('Italian Game'), findsOneWidget);
    expect(find.text('Ruy Lopez'), findsOneWidget);
    final bars = tester.widgetList<MemoryBar>(find.byType(MemoryBar)).toList();
    expect(bars.first.parts.all, italian.cards.length);
    expect(bars.first.parts.solid, greaterThan(0));
    // 1. e4 and 2. Nf3 belong to both openings, and are known from the first.
    expect(bars.last.parts.solid, 2);

    await scrollTo(tester, find.text('Themes to work on'));
    await scrollTo(tester, find.text('Mate in two'));
    expect(find.text('Fork'), findsNothing);
    await scrollTo(tester, find.text('Level 3 beaten'));
    await scrollTo(tester, find.textContaining('Show all'));
    await tester.tap(find.textContaining('Show all'));
    await settle(tester);
    await scrollTo(tester, find.text('Every lesson of The rules'));
    await scrollTo(tester, find.text('First line known by heart'));

    // A weak theme leads to its puzzles.
    await tester.dragUntilVisible(
      find.text('Mate in two'),
      find.byType(ListView).last,
      const Offset(0, 200),
    );
    await tester.tap(find.text('Mate in two'));
    await settle(tester);
    expect(find.byType(PuzzleBoard), findsOneWidget);
    await app.close(tester);
  });

  testWidgets('a finger on the chart shows the rating of that day', (tester) async {
    final app = await open(tester);
    await scrollTo(tester, find.byType(RatingChart).first);
    await settle(tester);
    final chart = find.byType(RatingChart).first;
    final last = tester.widget<RatingChart>(chart).ratings.last.value.round();
    final first = tester.widget<RatingChart>(chart).ratings.first.value.round();
    expect(find.textContaining('$last  ', findRichText: true), findsOneWidget);
    final box = tester.getRect(find.descendant(of: chart, matching: find.byType(CustomPaint)));
    final gesture = await tester.startGesture(box.centerLeft + const Offset(4, 0));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.textContaining('$first  ', findRichText: true), findsOneWidget);
    await gesture.up();
    await tester.pump();
    expect(find.textContaining('$last  ', findRichText: true), findsOneWidget);
    await app.close(tester);
  });

  for (final brightness in Brightness.values) {
    testWidgets('progress in ${brightness.name} mode', (tester) async {
      tester.platformDispatcher.platformBrightnessTestValue = brightness;
      addTearDown(tester.platformDispatcher.clearPlatformBrightnessTestValue);
      final app = await open(tester, size: const Size(390, 1900));
      await expectLater(
        find.byType(WidgetsApp),
        matchesGoldenFile('screens/progress_${brightness.name}.png'),
      );
      await app.close(tester);
    });
  }

  for (final (name, size, scale) in [
    ('a small phone with large text', const Size(320, 568), 2.0),
    ('a phone on its side', const Size(844, 390), 1.0),
    ('a tablet', const Size(1024, 1366), 1.0),
  ]) {
    testWidgets('the progress page fits $name and is easy to tap and read', (tester) async {
      tester.platformDispatcher.textScaleFactorTestValue = scale;
      addTearDown(tester.platformDispatcher.clearTextScaleFactorTestValue);
      final semantics = tester.ensureSemantics();
      final app = await open(tester, size: size);
      for (var i = 0; i < 12; i++) {
        expect(tester.takeException(), isNull);
        await expectLater(tester, meetsGuideline(androidTapTargets));
        await expectLater(tester, meetsGuideline(labeledTapTargetGuideline));
        await expectLater(tester, meetsGuideline(textContrastGuideline));
        await tester.drag(find.byType(Scrollable).last, Offset(0, -size.height / 2));
        await settle(tester);
      }
      semantics.dispose();
      await app.close(tester);
    });
  }
}
