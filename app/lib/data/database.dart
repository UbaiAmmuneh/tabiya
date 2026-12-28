import 'dart:convert';

import 'package:dartchess/dartchess.dart' show Role, Side;
import 'package:drift/drift.dart';
import 'package:drift_flutter/drift_flutter.dart';
import 'package:tabiya_core/tabiya_core.dart';

part 'database.g.dart';

/// One remembered move. The id is `side|position|move` (see `cardId`), so a card belongs to the
/// position itself and survives any change to the courses that teach it.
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

/// One finished quiz of any kind.
class QuizSessions extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// A `QuizMode` name.
  TextColumn get mode => text()();
  DateTimeColumn get at => dateTime()();
  IntColumn get total => integer()();
  IntColumn get correct => integer()();
}

/// Every quiz answer, to find weak spots.
class QuizAnswers extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get session => integer().references(QuizSessions, #id)();

  /// A `QuizKind` name.
  TextColumn get kind => text()();
  TextColumn get courseId => text()();
  TextColumn get chapterId => text()();
  BoolColumn get correct => boolean()();
}

/// The learner's choices, by name.
class Settings extends Table {
  TextColumn get name => text()();
  TextColumn get value => text()();

  @override
  Set<Column<Object>> get primaryKey => {name};
}

/// One game, saved after every move so that nothing is lost when the app is closed.
@DataClassName('SavedGame')
class Games extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get startedAt => dateTime()();

  /// When a move was last made in it.
  DateTimeColumn get playedAt => dateTime()();

  /// Null for the normal start.
  TextColumn get startFen => text().nullable()();

  /// Every move in UCI, separated by spaces.
  TextColumn get moves => text().withDefault(const Constant(''))();

  /// How many of them were already on the board when the game began.
  IntColumn get givenMoves => integer().withDefault(const Constant(0))();

  /// The bot's level, or null when two people play.
  IntColumn get level => integer().nullable()();

  /// Null when two people play.
  TextColumn get learner => textEnum<Side>().nullable()();
  BoolColumn get withCoach => boolean()();

  /// A `TimeControl` such as `600+5`, with what each side has left.
  TextColumn get clock => text().nullable()();
  IntColumn get whiteLeftMs => integer().nullable()();
  IntColumn get blackLeftMs => integer().nullable()();

  /// The course being rehearsed, and the line when it is only one.
  TextColumn get courseId => text().nullable()();
  TextColumn get chapterId => text().nullable()();

  /// Null while the game goes on.
  TextColumn get ending => textEnum<GameEnding>().nullable()();
  TextColumn get winner => textEnum<Side>().nullable()();

  /// The name of its opening, kept for the list and its search.
  TextColumn get opening => text().nullable()();

  /// The learner's rating around a serious game.
  RealColumn get ratingBefore => real().nullable()();
  RealColumn get ratingAfter => real().nullable()();

  /// 1 for the first rated game that ended, 2 for the second. Games may end in another order than
  /// they began.
  IntColumn get ratedAs => integer().nullable()();
}

/// What the engine found in a game.
@DataClassName('SavedReview')
class GameReviews extends Table {
  IntColumn get game => integer()();

  /// A JSON list with one `PositionEval` for every position, null where it has not looked yet.
  TextColumn get evals => text()();

  @override
  Set<Column<Object>> get primaryKey => {game};
}

/// Positions from the learner's own games in which they went wrong, to be solved again.
class Mistakes extends Table {
  /// `side|position`, so that the same mistake made twice is one exercise.
  TextColumn get id => text()();
  IntColumn get game => integer()();
  IntColumn get ply => integer()();
  TextColumn get fen => text()();

  /// The opponent's move that led here, if there was one.
  TextColumn get lastMove => text().nullable()();

  /// What the learner was still behind in the exchange that move belongs to, from `stillLost`.
  TextColumn get lastTaken => textEnum<Role>().nullable()();
  TextColumn get played => text()();

  /// `PositionEval`s before and after the mistake, as JSON.
  TextColumn get before => text()();
  TextColumn get after => text()();
  TextColumn get state => text()();
  DateTimeColumn get due => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {id};
}

/// Finished lessons, by the id that never changes.
@DataClassName('LessonResult')
class LessonResults extends Table {
  TextColumn get lesson => text()();

  /// When it was finished for the first time.
  DateTimeColumn get at => dateTime()();

  /// The fewest wrong answers it was ever finished with.
  IntColumn get mistakes => integer()();

  @override
  Set<Column<Object>> get primaryKey => {lesson};
}

/// When a lesson or an ending was done again. Their own rows keep the first time.
class Replays extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get at => dateTime()();
}

/// Every puzzle ever tried.
class PuzzleAttempts extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// Its Lichess code. Row numbers change whenever the bundled database is built again.
  TextColumn get puzzle => text()();
  DateTimeColumn get at => dateTime()();

  /// Solved without a wrong move or a hint.
  BoolColumn get correct => boolean()();

  /// A `PuzzleMode` name.
  TextColumn get mode => text()();
  IntColumn get tookMs => integer()();

  /// The learner's puzzle rating afterwards. Null when the puzzle did not count for it.
  RealColumn get ratingAfter => real().nullable()();
}

/// Puzzles that went wrong and come back until they stick.
class PuzzleCards extends Table {
  TextColumn get puzzle => text()();
  TextColumn get state => text()();
  DateTimeColumn get due => dateTime()();

  @override
  Set<Column<Object>> get primaryKey => {puzzle};
}

/// Endings played out with the right result.
@DataClassName('EndgameResult')
class EndgameResults extends Table {
  /// The lesson it belongs to and the number of the step, such as `first-skills-queen/5`.
  TextColumn get endgame => text()();
  DateTimeColumn get at => dateTime()();

  /// The fewest moves it was ever done in.
  IntColumn get moves => integer()();

  @override
  Set<Column<Object>> get primaryKey => {endgame};
}

/// Positions and moves the learner looked into by themselves.
@DataClassName('SavedAnalysis')
class Analyses extends Table {
  IntColumn get id => integer().autoIncrement()();

  /// When it was last changed.
  DateTimeColumn get at => dateTime()();

  /// The learner's name for it, or the game it came from. Null when nobody named it.
  TextColumn get title => text().nullable()();

  /// The name of its opening, kept for the list.
  TextColumn get opening => text().nullable()();

  /// Kept as text any chess program can read.
  TextColumn get pgn => text()();
}

/// Lines the learner added to what they want to remember.
@DataClassName('OwnLine')
class OwnLines extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get at => dateTime()();

  /// The side the learner plays.
  TextColumn get side => textEnum<Side>()();
  TextColumn get title => text()();

  /// One line from the first move, with the learner's comments.
  TextColumn get pgn => text()();
}

@DriftDatabase(
  tables: [
    Cards,
    Reviews,
    LearnedChapters,
    QuizSessions,
    QuizAnswers,
    Settings,
    Games,
    GameReviews,
    Mistakes,
    LessonResults,
    Replays,
    PuzzleAttempts,
    PuzzleCards,
    EndgameResults,
    Analyses,
    OwnLines,
  ],
)
class AppDatabase extends _$AppDatabase {
  /// [_courses] is only read when old progress has to be brought up to date.
  AppDatabase({QueryExecutor? executor, required this._courses})
    : super(executor ?? driftDatabase(name: 'tabiya'));

  final Future<List<Course>> Function() _courses;

  @override
  int get schemaVersion => currentVersion;

  static const currentVersion = 7;

  /// Marks a file as one of ours, "Taby" in ASCII. Every copy of the database carries it.
  static const applicationId = 0x54616279;

  @override
  MigrationStrategy get migration => MigrationStrategy(
    onCreate: (m) async {
      await m.createAll();
      await _mark();
    },
    onUpgrade: (m, from, to) async {
      if (from < 2) {
        await m.createTable(quizSessions);
        await m.createTable(quizAnswers);
        await m.createTable(settings);
        await _addMovesToCardIds(await _courses());
      }
      if (from < 3) {
        await m.createTable(games);
        await m.createTable(gameReviews);
        await m.createTable(mistakes);
      }
      if (from < 4) {
        await m.createTable(lessonResults);
        await m.createTable(puzzleAttempts);
        await m.createTable(puzzleCards);
        await m.createTable(endgameResults);
      }
      if (from < 5) await m.createTable(replays);
      if (from < 6) {
        await m.createTable(analyses);
        await m.createTable(ownLines);
      }
      if (from < 7) await _mark();
    },
  );

  Future<void> _mark() => customStatement('PRAGMA application_id = $applicationId');

  /// Version 1 named a card by its position only, so two openings could share one by mistake.
  Future<void> _addMovesToCardIds(List<Course> courses) async {
    final moves = {
      for (final course in courses)
        for (final MapEntry(key: id, value: move) in course.cards.entries)
          '${course.id}|${move.mover.name}|${move.keyBefore}': id,
    };
    for (final row in await select(cards).get()) {
      final id = moves['${row.courseId}|${row.id}'];
      if (id == null) continue;
      await (update(cards)..where((c) => c.id.equals(row.id))).write(CardsCompanion(id: Value(id)));
      await (update(
        reviews,
      )..where((r) => r.cardId.equals(row.id))).write(ReviewsCompanion(cardId: Value(id)));
    }
  }

  Stream<Map<String, CardState>> watchCards() => select(cards).watch().map(_cardsById);
  Future<Map<String, CardState>> readCards() async => _cardsById(await select(cards).get());

  static Map<String, CardState> _cardsById(List<Card> rows) => {
    for (final row in rows) row.id: _decode(row.state),
  };

  /// When each finished chapter was first learned.
  Stream<Map<String, DateTime>> watchLearned() =>
      select(learnedChapters)
          .watch()
          .map((rows) => {for (final row in rows) row.chapterId: row.at});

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

  /// Starts counting a move's lapses afresh, once it has been taught again.
  Future<void> markRetaught(String cardId) => transaction(() async {
    final row = await (select(cards)..where((c) => c.id.equals(cardId))).getSingleOrNull();
    if (row == null) return;
    await (update(cards)..where((c) => c.id.equals(cardId))).write(
      CardsCompanion(state: Value(jsonEncode(_decode(row.state).retaught().toJson()))),
    );
  });

  Future<void> saveQuiz(
    String mode,
    DateTime now,
    List<({Question question, bool correct})> answers,
  ) => transaction(() async {
    final session = await into(quizSessions).insert(
      QuizSessionsCompanion.insert(
        mode: mode,
        at: now,
        total: answers.length,
        correct: answers.where((a) => a.correct).length,
      ),
    );
    await batch(
      (b) => b.insertAll(quizAnswers, [
        for (final (:question, :correct) in answers)
          QuizAnswersCompanion.insert(
            session: session,
            kind: question.kind.name,
            courseId: question.course.id,
            chapterId: question.chapter.id,
            correct: correct,
          ),
      ]),
    );
  });

  /// Finished quizzes, newest first.
  Stream<List<QuizSession>> watchQuizzes() =>
      (select(quizSessions)..orderBy([(q) => OrderingTerm.desc(q.at)])).watch();

  /// How often the latest answers about each chapter were wrong, from 0 to 1.
  Future<Map<String, double>> quizMisses() async {
    final rows =
        await (select(quizAnswers)
              ..orderBy([(a) => OrderingTerm.desc(a.id)])
              ..limit(200))
            .get();
    final byChapter = <String, List<bool>>{};
    for (final row in rows) {
      (byChapter[row.chapterId] ??= []).add(row.correct);
    }
    return {
      for (final MapEntry(:key, :value) in byChapter.entries)
        key: value.where((right) => !right).length / value.length,
    };
  }

  /// One time from every day on which something was practised.
  Stream<List<DateTime>> watchPracticeDays() => customSelect(
    "SELECT MAX(at) AS last FROM (SELECT at FROM reviews UNION ALL SELECT at FROM quiz_sessions "
    "UNION ALL SELECT at FROM lesson_results UNION ALL SELECT at FROM puzzle_attempts "
    "WHERE mode <> 'placement' "
    "UNION ALL SELECT at FROM endgame_results UNION ALL SELECT at FROM replays) GROUP BY date(at, 'unixepoch', 'localtime')",
    readsFrom: {reviews, quizSessions, lessonResults, puzzleAttempts, endgameResults, replays},
  ).watch().map((rows) => [for (final row in rows) row.read<DateTime>('last')]);

  Stream<Map<String, String>> watchSettings() => select(settings).watch().map(_settingsByName);
  Future<Map<String, String>> readSettings() async => _settingsByName(await select(settings).get());

  static Map<String, String> _settingsByName(List<Setting> rows) => {
    for (final row in rows) row.name: row.value,
  };

  Future<void> saveSetting(String name, String value) =>
      into(settings).insertOnConflictUpdate(SettingsCompanion.insert(name: name, value: value));

  /// Changes a setting starting from what is saved now, so that quick taps cannot undo each other.
  Future<void> changeSetting(String name, String Function(String? saved) change) =>
      transaction(() async {
        final row = await (select(settings)..where((s) => s.name.equals(name))).getSingleOrNull();
        await saveSetting(name, change(row?.value));
      });

  Future<void> markLearned(String chapterId, DateTime now) => into(learnedChapters).insert(
    LearnedChaptersCompanion.insert(chapterId: chapterId, at: now),
    // Learning a line again must not look like a new line learned today.
    mode: InsertMode.insertOrIgnore,
  );

  static CardState _decode(String state) =>
      CardState.fromJson(jsonDecode(state) as Map<String, dynamic>);
}
