import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

void main() {
  final now = DateTime(2027, 1, 4, 9);
  final scheduler = MemoryScheduler(fuzz: false);
  const quick = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 6));
  const missed = Answer(wrongTries: 1, usedHint: false, took: Duration(seconds: 6));
  late AppDatabase database;
  setUp(
    () => database = AppDatabase(executor: NativeDatabase.memory(), courses: () async => const []),
  );
  tearDown(() => database.close());

  test('a lesson keeps its first day and its best result', () async {
    await database.saveLesson('rules-rook', mistakes: 3, now: now);
    await database.saveLesson('rules-rook', mistakes: 1, now: now.add(const Duration(days: 2)));
    await database.saveLesson('rules-rook', mistakes: 4, now: now.add(const Duration(days: 3)));
    final result = (await database.watchLessons().first)['rules-rook']!;
    expect(result.at, now);
    expect(result.mistakes, 1);
  });

  test('an ending keeps the fewest moves', () async {
    for (final moves in [14, 9, 11]) {
      await database.saveEndgame('first-skills-queen/5', moves: moves, now: now);
    }
    expect(await database.watchEndgames().first, {'first-skills-queen/5': 9});
  });

  test('only mixed and theme puzzles change the rating', () async {
    Future<double> solve(PuzzleMode mode) async => (await database.savePuzzle(
      mode.name,
      isCorrect: true,
      mode: mode,
      now: now,
      difficulty: 800,
    )).value;
    expect(await solve(PuzzleMode.storm), PuzzleRating.start);
    expect(await solve(PuzzleMode.lesson), PuzzleRating.start);
    final first = await solve(PuzzleMode.mixed);
    expect(first, greaterThan(PuzzleRating.start));
    expect(await solve(PuzzleMode.streak), first);
    expect(await solve(PuzzleMode.theme), greaterThan(first));
    expect((await database.watchPuzzleRating().first).solved, 2);
  });

  test('a placement test sets the rating and counts as its puzzles', () async {
    await database.placePuzzleRating(const PuzzleRating(value: 1480, solved: 12), now);
    final placed = await database.watchPuzzleRating().first;
    expect((placed.value, placed.solved), (1480, Placement.length));
    await database.savePuzzle(
      'x',
      isCorrect: false,
      mode: PuzzleMode.mixed,
      now: now,
      difficulty: 1480,
    );
    final after = await database.watchPuzzleRating().first;
    expect((after.value, after.solved), (1448, 13));
    expect((await database.watchPuzzleAttempts().first).map((a) => a.puzzle), ['x']);
  });

  test('a puzzle that went wrong comes back tomorrow, then on its schedule', () async {
    Future<DateTime?> due() async => (await database.watchPuzzleCards().first)['x']?.toLocal();
    await database.savePuzzle('x', isCorrect: true, mode: PuzzleMode.mixed, now: now);
    expect(await due(), isNull);
    await database.savePuzzle('x', isCorrect: false, mode: PuzzleMode.storm, now: now);
    expect(await due(), DateTime(now.year, now.month, now.day + 1));

    var at = now.add(const Duration(days: 1));
    var last = at;
    for (var i = 0; i < 4; i++) {
      await database.savePuzzle(
        'x',
        isCorrect: true,
        mode: PuzzleMode.again,
        now: at,
        answer: quick,
        scheduler: scheduler,
      );
      expect((await due())!.isAfter(last), isTrue);
      last = at = (await due())!;
    }
    expect(at.difference(now).inDays, greaterThan(7));
    await database.savePuzzle(
      'x',
      isCorrect: false,
      mode: PuzzleMode.again,
      now: at,
      answer: missed,
      scheduler: scheduler,
    );
    expect((await due())!.difference(at).inDays, lessThan(2));
  });

  test('puzzles tried lately are known, and practice days count them', () async {
    final before = now.subtract(const Duration(days: 70));
    await database.savePuzzle('old', isCorrect: true, mode: PuzzleMode.mixed, now: before);
    await database.savePuzzle('new', isCorrect: true, mode: PuzzleMode.mixed, now: now);
    expect(await database.puzzlesSince(now.subtract(const Duration(days: 60))), {'new'});
    await database.saveLesson('rules-rook', mistakes: 0, now: now.add(const Duration(days: 1)));
    expect(await database.watchPracticeDays().first, hasLength(3));
  });

  test(
    'a puzzle missed in the evening is there the next morning, but not the same night',
    () async {
      final evening = DateTime(2027, 1, 4, 22);
      await database.savePuzzle('x', isCorrect: false, mode: PuzzleMode.mixed, now: evening);
      expect(await database.puzzlesDue(DateTime(2027, 1, 4, 23, 59)), isEmpty);
      expect(await database.puzzlesDue(DateTime(2027, 1, 5, 7)), ['x']);
    },
  );

  test('a repeat that needed a hint does not move further away', () async {
    Future<void> again(DateTime at, {required bool isCorrect}) => database.savePuzzle(
      'x',
      isCorrect: isCorrect,
      mode: PuzzleMode.again,
      now: at,
      answer: Answer(wrongTries: 0, usedHint: !isCorrect, took: const Duration(seconds: 6)),
      scheduler: scheduler,
    );
    Future<DateTime> due() async => (await database.watchPuzzleCards().first)['x']!;
    await database.savePuzzle('x', isCorrect: false, mode: PuzzleMode.mixed, now: now);
    for (var i = 0; i < 4; i++) {
      await again(await due(), isCorrect: true);
    }
    final at = await due();
    await again(at, isCorrect: false);
    expect((await due()).difference(at).inDays, lessThan(2));
  });

  test('a puzzle of the level test never comes back', () async {
    await database.savePuzzle('x', isCorrect: false, mode: PuzzleMode.placement, now: now);
    expect(await database.watchPuzzleCards().first, isEmpty);
  });

  test('doing a lesson or an ending again counts as practice', () async {
    for (var day = 0; day < 3; day++) {
      final at = now.add(Duration(days: day));
      await database.saveLesson('rules-rook', mistakes: 0, now: at);
      await database.saveEndgame('first-skills-queen/5', moves: 9, now: at);
    }
    expect(await database.watchPracticeDays().first, hasLength(3));
    expect((await database.watchLessons().first)['rules-rook']!.at, now);
  });

  test('the level test corrects what a learner said about themselves', () async {
    final write = SettingsWriter(database);
    Future<AppSettings> saved() async => AppSettings.from(await database.watchSettings().first);
    Future<void> take(Experience said, {required bool solves}) async {
      final test = Placement(said);
      while (!test.isDone) {
        test.answer(puzzle: test.nextPuzzle, wasRight: solves);
      }
      await write.placed(test, now);
    }

    await take(Experience.none, solves: false);
    expect(((await saved()).experience, (await saved()).startGroup), (Experience.none, 'rules'));
    await take(Experience.none, solves: true);
    expect((await saved()).experience, Experience.rules);
    expect((await saved()).startGroup, isNot('rules'));
    // It leaves the computer's level alone, which the learner may have chosen.
    expect((await saved()).play.level, const GameSetup().level);
  });

  test('puzzles say more about a learner than words', () async {
    final write = SettingsWriter(database);
    Future<String?> group() async =>
        AppSettings.from(await database.watchSettings().first).startGroup;
    await write.experience(Experience.none);
    expect(await group(), 'rules');
    await write.experience(Experience.club);
    expect(await group(), firstGroupFor(Experience.club, Experience.club.guess));
    await database.placePuzzleRating(const PuzzleRating(value: 1950, solved: 12), now);
    await write.experience(Experience.club);
    expect(await group(), firstGroupFor(Experience.club, 1950));
  });

  group('bundled puzzles', () {
    late final ContentDatabase content;
    setUpAll(
      () => content = ContentDatabase(sqlite3.open('assets/content.db', mode: OpenMode.readOnly)),
    );
    tearDownAll(() => content.close());

    test('are found by opening', () {
      final openings = content.puzzleOpenings();
      expect(openings.first.name, 'Sicilian Defense');
      final names = openings.map((o) => o.name);
      expect(names, containsAll(["Queen's Gambit Declined", "King's Gambit Accepted"]));
      final italian = openings.firstWhere((o) => o.name == 'Italian Game');
      expect(content.puzzles(rating: 1200, theme: italian.theme), hasLength(10));
      expect(content.puzzleOpenings(), same(openings), reason: 'finding them takes a while');
    });

    test('never repeat one that was seen, and look further when few are left', () {
      final seen = <String>{};
      for (var i = 0; i < 30; i++) {
        final found = content.puzzles(rating: 1000, theme: 'castling', seen: seen);
        expect(found, hasLength(10));
        expect(seen.intersection({for (final p in found) p.code}), isEmpty);
        seen.addAll(found.map((p) => p.code));
      }
    });

    test('are found by code, and unknown codes are left out', () {
      final found = content.puzzlesByCode(['TIWs0', 'j9jOc', 'nothing']);
      expect({for (final p in found) p.code}, {'TIWs0', 'j9jOc'});
    });

    test('every theme a lesson asks for has enough', () {
      final lessons = allLessons.expand((group) => group.lessons);
      for (final step in lessons.expand((l) => l.steps).whereType<PuzzlesStep>()) {
        final found = content.puzzles(
          rating: (step.lowest + step.highest) ~/ 2,
          spread: (step.highest - step.lowest) ~/ 2,
          theme: step.theme,
          count: step.count,
        );
        expect(found, hasLength(step.count));
        expect(found.every((p) => p.rating >= step.lowest && p.rating <= step.highest), isTrue);
      }
    });
  });
}
