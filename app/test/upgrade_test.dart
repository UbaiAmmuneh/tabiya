import 'dart:convert';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/data/database.dart';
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
}
