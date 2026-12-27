import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:tabiya_core/tabiya_core.dart';

part 'database.g.dart';

/// One remembered position. The id is `side|position`, so a card belongs to the position itself
/// and survives any change to the courses that teach it.
class Cards extends Table {
  TextColumn get id => text()();
  TextColumn get courseId => text()();

  /// The scheduler's state as JSON.
  TextColumn get state => text()();
  DateTimeColumn get due => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Every answer ever given, for progress charts and for tuning the scheduler later.
class Reviews extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get cardId => text()();
  DateTimeColumn get at => dateTime()();
  IntColumn get wrongTries => integer()();
  BoolColumn get usedHint => boolean()();
  IntColumn get tookMs => integer()();
}

/// Chapters the learner has finished.
class LearnedChapters extends Table {
  TextColumn get chapterId => text()();
  DateTimeColumn get at => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {chapterId};
}

@DriftDatabase(tables: [Cards, Reviews, LearnedChapters])
class AppDatabase extends _$AppDatabase {
  AppDatabase([QueryExecutor? executor]) : super(executor ?? driftDatabase(name: 'tabiya'));

  @override
  int get schemaVersion => 1;

  Stream<Map<String, CardState>> watchCards() =>
      select(cards).watch().map((rows) => {for (final row in rows) row.id: _decode(row.state)});

  Stream<Set<String>> watchLearned() =>
      select(learnedChapters).watch().map((rows) => {for (final row in rows) row.chapterId});

  /// Saves an answer and reschedules the card, creating it on its first answer.
  Future<CardState> record(
    MemoryScheduler scheduler, {
    required String cardId,
    required String courseId,
    required Answer answer,
    required DateTime now,
  }) => transaction(() async {
    final row = await (select(cards)..where((c) => c.id.equals(cardId))).getSingleOrNull();
    final before = row == null ? CardState.fresh(0, now) : _decode(row.state);
    final after = scheduler.review(before, answer, now);
    await into(cards).insertOnConflictUpdate(
      CardsCompanion.insert(
        id: cardId,
        courseId: courseId,
        state: jsonEncode(after.toJson()),
        due: after.due,
      ),
    );
    await into(reviews).insert(
      ReviewsCompanion.insert(
        cardId: cardId,
        at: now,
        wrongTries: answer.wrongTries,
        usedHint: answer.usedHint,
        tookMs: answer.took.inMilliseconds,
      ),
    );
    return after;
  });

  Future<void> markLearned(String chapterId, DateTime now) =>
      into(learnedChapters)
          .insertOnConflictUpdate(LearnedChaptersCompanion.insert(chapterId: chapterId, at: now));

  static CardState _decode(String state) =>
      CardState.fromJson(jsonDecode(state) as Map<String, dynamic>);
}
