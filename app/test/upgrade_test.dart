import 'dart:convert';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/analyse/analysis_store.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/openings/own_lines_store.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// The first version's tables, exactly as it created them.
const _version1 = [
  'CREATE TABLE "cards" ("id" TEXT NOT NULL, "course_id" TEXT NOT NULL, "state" TEXT NOT NULL, '
      '"due" INTEGER NOT NULL, PRIMARY KEY ("id"))',
  'CREATE TABLE "reviews" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, "card_id" TEXT NOT NULL, '
      '"at" INTEGER NOT NULL, "wrong_tries" INTEGER NOT NULL, '
      '"used_hint" INTEGER NOT NULL CHECK ("used_hint" IN (0, 1)), "took_ms" INTEGER NOT NULL)',
  'CREATE TABLE "learned_chapters" ("chapter_id" TEXT NOT NULL, "at" INTEGER NOT NULL, '
      'PRIMARY KEY ("chapter_id"))',
  'PRAGMA user_version = 1',
];

/// The tables the second version added.
const _version2 = [
  'CREATE TABLE "quiz_sessions" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, "mode" TEXT NOT NULL, '
      '"at" INTEGER NOT NULL, "total" INTEGER NOT NULL, "correct" INTEGER NOT NULL)',
  'CREATE TABLE "quiz_answers" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, '
      '"session" INTEGER NOT NULL REFERENCES quiz_sessions (id), "kind" TEXT NOT NULL, '
      '"course_id" TEXT NOT NULL, "chapter_id" TEXT NOT NULL, '
      '"correct" INTEGER NOT NULL CHECK ("correct" IN (0, 1)))',
  'CREATE TABLE "settings" ("name" TEXT NOT NULL, "value" TEXT NOT NULL, PRIMARY KEY ("name"))',
  'PRAGMA user_version = 2',
];

/// The tables the third version added, as the first test build and the owner's phone have them.
const _version3 = [
  'CREATE TABLE "games" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, "started_at" '
      'INTEGER NOT NULL, "played_at" INTEGER NOT NULL, "start_fen" TEXT NULL, "moves" TEXT '
      'NOT NULL DEFAULT \'\', "given_moves" INTEGER NOT NULL DEFAULT 0, "level" INTEGER NULL, '
      '"learner" TEXT NULL, "with_coach" INTEGER NOT NULL CHECK ("with_coach" IN (0, 1)), '
      '"clock" TEXT NULL, "white_left_ms" INTEGER NULL, "black_left_ms" INTEGER NULL, '
      '"course_id" TEXT NULL, "chapter_id" TEXT NULL, "ending" TEXT NULL, "winner" TEXT '
      'NULL, "opening" TEXT NULL, "rating_before" REAL NULL, "rating_after" REAL NULL, '
      '"rated_as" INTEGER NULL)',
  'CREATE TABLE "game_reviews" ("game" INTEGER NOT NULL, "evals" TEXT NOT NULL, PRIMARY '
      'KEY ("game"))',
  'CREATE TABLE "mistakes" ("id" TEXT NOT NULL, "game" INTEGER NOT NULL, "ply" INTEGER '
      'NOT NULL, "fen" TEXT NOT NULL, "last_move" TEXT NULL, "last_taken" TEXT NULL, '
      '"played" TEXT NOT NULL, "before" TEXT NOT NULL, "after" TEXT NOT NULL, "state" TEXT '
      'NOT NULL, "due" INTEGER NOT NULL, PRIMARY KEY ("id"))',
  'PRAGMA user_version = 3',
];

/// The tables of the fourth version, for lessons, puzzles and endings.
const _version4 = [
  'CREATE TABLE "lesson_results" ("lesson" TEXT NOT NULL, "at" INTEGER NOT NULL, "mistakes" '
      'INTEGER NOT NULL, PRIMARY KEY ("lesson"))',
  'CREATE TABLE "puzzle_attempts" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, "puzzle" TEXT '
      'NOT NULL, "at" INTEGER NOT NULL, "correct" INTEGER NOT NULL CHECK ("correct" IN (0, 1)), '
      '"mode" TEXT NOT NULL, "took_ms" INTEGER NOT NULL, "rating_after" REAL NULL)',
  'CREATE TABLE "puzzle_cards" ("puzzle" TEXT NOT NULL, "state" TEXT NOT NULL, "due" INTEGER NOT '
      'NULL, PRIMARY KEY ("puzzle"))',
  'CREATE TABLE "endgame_results" ("endgame" TEXT NOT NULL, "at" INTEGER NOT NULL, "moves" INTEGER '
      'NOT NULL, PRIMARY KEY ("endgame"))',
  'PRAGMA user_version = 4',
];

/// The table the fifth version added.
const _version5 = [
  'CREATE TABLE "replays" ("id" INTEGER NOT NULL PRIMARY KEY AUTOINCREMENT, "at" INTEGER NOT NULL)',
  'PRAGMA user_version = 5',
];

void main() {
  test('progress from the first version survives, under the new card names', () async {
    final raw = sqlite3.openInMemory();
    _version1.forEach(raw.execute);
    final chapter = italian.chapters.first;
    final moves = chapter.learnerMoves.toList();
    final start = DateTime.utc(2026, 12, 1);
    final states = <String, CardState>{};
    for (final move in moves) {
      final state = MemoryScheduler(fuzz: false).review(
        CardState.fresh(0, start),
        const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 4)),
        start,
      );
      states[move.card] = state;
      final oldId = 'white|${move.keyBefore}';
      raw
        ..execute('INSERT INTO cards VALUES (?, ?, ?, ?)', [
          oldId,
          italian.id,
          jsonEncode(state.toJson()),
          state.due.millisecondsSinceEpoch ~/ 1000,
        ])
        ..execute(
          'INSERT INTO reviews (card_id, at, wrong_tries, used_hint, took_ms) VALUES (?, 1, 0, 0, 9)',
          [oldId],
        );
    }
    raw.execute('INSERT INTO learned_chapters VALUES (?, 1)', [chapter.id]);

    final database = AppDatabase(
      executor: NativeDatabase.opened(raw),
      courses: () async => [italian],
    );
    final cards = await database.watchCards().first;
    expect(cards.keys.toSet(), states.keys.toSet());
    for (final MapEntry(:key, :value) in cards.entries) {
      expect(value.toJson(), states[key]!.toJson());
    }
    final reviews = await database.select(database.reviews).get();
    expect(reviews.map((r) => r.cardId).toSet(), states.keys.toSet());
    expect((await database.watchLearned().first).keys, [chapter.id]);
    // The new tables are there too.
    await database.saveSetting('a', 'b');
    expect(await database.watchSettings().first, {'a': 'b'});
    expect(await database.watchQuizzes().first, isEmpty);
    expect(await database.watchOpenGames().first, isEmpty);
    await database.close();
  });

  test('everything from the second version survives, and games can be saved', () async {
    final raw = sqlite3.openInMemory();
    [..._version1, ..._version2].forEach(raw.execute);
    final now = DateTime.utc(2026, 12, 28);
    final move = italian.chapters.first.learnerMoves.first;
    final state = CardState.fresh(0, now);
    raw
      ..execute('INSERT INTO cards VALUES (?, ?, ?, ?)', [
        move.card,
        italian.id,
        jsonEncode(state.toJson()),
        state.due.millisecondsSinceEpoch ~/ 1000,
      ])
      ..execute("INSERT INTO settings VALUES ('recallTarget', '0.95')")
      ..execute("INSERT INTO quiz_sessions (mode, at, total, correct) VALUES ('exam', 1, 20, 18)");
    final database = AppDatabase(
      executor: NativeDatabase.opened(raw),
      courses: () => throw StateError('the courses are only needed for the first version'),
    );
    expect((await database.watchCards().first).keys, [move.card]);
    expect(await database.watchSettings().first, {'recallTarget': '0.95'});
    expect((await database.watchQuizzes().first).single.correct, 18);

    final game = await database.startGame(const GameSetup(), learner: Side.white, now: now);
    await database.saveMoves(game.id, ['e2e4'], now: now);
    expect((await database.watchOpenGames().first).single.moves, 'e2e4');
    await database.close();
  });

  test('everything from the third version survives, and lessons and puzzles can be saved', () async {
    final raw = sqlite3.openInMemory();
    [..._version1, ..._version2, ..._version3].forEach(raw.execute);
    final now = DateTime.utc(2026, 12, 28);
    raw
      ..execute("INSERT INTO learned_chapters VALUES ('italian-main', 1)")
      ..execute(
        'INSERT INTO games (started_at, played_at, moves, level, learner, with_coach, ending, '
        "winner, rating_before, rating_after, rated_as) VALUES (1, 2, 'e2e4 e7e5', 3, 'white', 0, "
        "'resignation', 'white', 800, 860, 1)",
      )
      ..execute("INSERT INTO game_reviews VALUES (1, '[]')")
      ..execute(
        "INSERT INTO mistakes VALUES ('white|x', 1, 4, 'x', NULL, NULL, 'e2e4', '[]', '[]', '{}', 5)",
      );
    final database = AppDatabase(
      executor: NativeDatabase.opened(raw),
      courses: () => throw StateError('the courses are only needed for the first version'),
    );
    expect((await database.watchLearned().first).keys, ['italian-main']);
    expect((await database.select(database.games).get()).single.ratingAfter, 860);
    expect((await database.select(database.gameReviews).get()).single.game, 1);
    expect((await database.select(database.mistakes).get()).single.played, 'e2e4');

    await database.saveLesson('rules-rook', mistakes: 2, now: now);
    await database.saveEndgame('first-skills-queen/5', moves: 12, now: now);
    await database.savePuzzle('TIWs0', isCorrect: false, mode: PuzzleMode.mixed, now: now);
    expect((await database.watchLessons().first).keys, ['rules-rook']);
    expect(await database.watchEndgames().first, {'first-skills-queen/5': 12});
    expect((await database.watchPuzzleCards().first).keys, ['TIWs0']);
    await database.saveLesson('rules-rook', mistakes: 0, now: now.add(const Duration(days: 3)));
    expect(await database.select(database.replays).get(), hasLength(1));
    await database.saveAnalysis(id: null, pgn: '1. e4 *', title: null, opening: null, now: now);
    expect(await database.watchAnalyses().first, hasLength(1));
    await database.close();
  });

  test(
    'everything from the fifth version survives, and lines of one\'s own can be added',
    () async {
      final raw = sqlite3.openInMemory();
      [..._version1, ..._version2, ..._version3, ..._version4, ..._version5].forEach(raw.execute);
      final now = DateTime.utc(2026, 12, 28);
      raw
        ..execute("INSERT INTO learned_chapters VALUES ('italian-main', 1)")
        ..execute("INSERT INTO lesson_results VALUES ('rules-rook', 1, 2)")
        ..execute('INSERT INTO replays (at) VALUES (1)');
      final database = AppDatabase(
        executor: NativeDatabase.opened(raw),
        courses: () => throw StateError('the courses are only needed for the first version'),
      );
      expect((await database.watchLearned().first).keys, ['italian-main']);
      expect((await database.watchLessons().first).keys, ['rules-rook']);
      expect(await database.select(database.replays).get(), hasLength(1));

      final line = MoveTree.fromPgn('1. e4 e5 2. Nf3 *')!.start.last.path;
      expect(await database.addOwnLines(Side.white, [(title: 'Mine', moves: line)], now), 1);
      final own = (await database.watchOwnLines().first).single;
      expect((own.title, own.side), ('Mine', Side.white));
      await database.saveAnalysis(id: null, pgn: '1. e4 *', title: null, opening: null, now: now);
      expect(await database.watchAnalyses().first, hasLength(1));
      await database.close();
    },
  );
}
