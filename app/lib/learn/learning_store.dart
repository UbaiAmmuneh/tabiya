import 'dart:convert';

import 'package:drift/drift.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';

/// The setting that holds what the learner said about their chess.
const experienceSetting = 'experience';

/// How a puzzle came up.
enum PuzzleMode {
  /// At the learner's own rating.
  mixed,

  /// One theme or one opening.
  theme,

  /// Against the clock.
  storm,

  /// Until the first miss.
  streak,

  /// Ones that went wrong before.
  again,

  /// Part of a lesson.
  lesson,

  /// The test of the first run.
  placement;

  /// Whether it changes the puzzle rating. A run gets harder than the learner is, a lesson is easier,
  /// and a puzzle seen before proves little.
  bool get isRated => this == mixed || this == theme;
}

/// Whether a puzzle that comes back at [due] may be solved on the day of [now]. The hour does not
/// count, or a puzzle missed in the evening would not be there the next morning.
bool isDueOn(DateTime now, DateTime due) =>
    due.isBefore(DateTime(now.year, now.month, now.day + 1));

/// What is saved about lessons, puzzles and endings.
extension LearningStore on AppDatabase {
  /// Finished lessons by id.
  Stream<Map<String, LessonResult>> watchLessons() =>
      select(lessonResults).watch().map((rows) => {for (final row in rows) row.lesson: row});

  /// Keeps the day a lesson was first finished, and its best result.
  Future<void> saveLesson(String lesson, {required int mistakes, required DateTime now}) =>
      transaction(() async {
        final before = await (select(
          lessonResults,
        )..where((r) => r.lesson.equals(lesson))).getSingleOrNull();
        await into(lessonResults).insertOnConflictUpdate(
          LessonResultsCompanion.insert(
            lesson: lesson,
            at: before?.at ?? now,
            mistakes: before == null || mistakes < before.mistakes ? mistakes : before.mistakes,
          ),
        );
        if (before != null) await into(replays).insert(ReplaysCompanion.insert(at: now));
      });

  /// The fewest moves for every ending done so far.
  Stream<Map<String, int>> watchEndgames() =>
      select(endgameResults)
          .watch()
          .map((rows) => {for (final row in rows) row.endgame: row.moves});

  Future<void> saveEndgame(String endgame, {required int moves, required DateTime now}) =>
      transaction(() async {
        final before = await (select(
          endgameResults,
        )..where((r) => r.endgame.equals(endgame))).getSingleOrNull();
        await into(endgameResults).insertOnConflictUpdate(
          EndgameResultsCompanion.insert(
            endgame: endgame,
            at: before?.at ?? now,
            moves: before == null || moves < before.moves ? moves : before.moves,
          ),
        );
        if (before != null) await into(replays).insert(ReplaysCompanion.insert(at: now));
      });

  /// Saves an attempt. A puzzle that went wrong comes back tomorrow, and one that is due again moves
  /// on its schedule. Returns the rating after it.
  Future<PuzzleRating> savePuzzle(
    String puzzle, {
    required bool isCorrect,
    required PuzzleMode mode,
    required DateTime now,
    int? difficulty,
    Answer? answer,
    MemoryScheduler? scheduler,
  }) => transaction(() async {
    final before = await puzzleRating();
    final after = mode.isRated && difficulty != null
        ? before.after(puzzle: difficulty, wasRight: isCorrect)
        : before;
    await into(puzzleAttempts).insert(
      PuzzleAttemptsCompanion.insert(
        puzzle: puzzle,
        at: now,
        correct: isCorrect,
        mode: mode.name,
        tookMs: answer?.took.inMilliseconds ?? 0,
        ratingAfter: Value(after == before ? null : after.value),
      ),
    );
    final card = await (select(
      puzzleCards,
    )..where((c) => c.puzzle.equals(puzzle))).getSingleOrNull();
    CardState? state;
    if (card != null && mode == PuzzleMode.again && answer != null && scheduler != null) {
      final saved = CardState.fromJson(jsonDecode(card.state) as Map<String, dynamic>);
      // Thinking for a while is what a puzzle is for, so the time says nothing. A hint gives away what
      // had to be found, so it counts as a miss.
      const usual = MemoryScheduler.fast;
      final judged = Answer(wrongTries: isCorrect ? 0 : 1, usedHint: false, took: usual);
      state = scheduler.review(saved, judged, now);
    } else if (!isCorrect && mode != PuzzleMode.placement) {
      state = CardState.fresh(0, DateTime(now.year, now.month, now.day + 1));
    }
    if (state != null) {
      await into(puzzleCards).insertOnConflictUpdate(
        PuzzleCardsCompanion.insert(
          puzzle: puzzle,
          state: jsonEncode(state.toJson()),
          due: state.due,
        ),
      );
    }
    return after;
  });

  /// Sets the rating a placement test found.
  Future<void> placePuzzleRating(PuzzleRating rating, DateTime now) => into(puzzleAttempts).insert(
    PuzzleAttemptsCompanion.insert(
      puzzle: '',
      at: now,
      correct: true,
      mode: PuzzleMode.placement.name,
      tookMs: 0,
      ratingAfter: Value(rating.value),
    ),
  );

  Stream<PuzzleRating> watchPuzzleRating() => (select(
    puzzleAttempts,
  )..where((a) => a.ratingAfter.isNotNull())).watch().asyncMap((_) => puzzleRating());

  Future<PuzzleRating> puzzleRating() async {
    final rated =
        await (select(puzzleAttempts)
              ..where((a) => a.ratingAfter.isNotNull())
              ..orderBy([(a) => OrderingTerm.desc(a.id)]))
            .get();
    if (rated.isEmpty) {
      // Without any puzzles yet, what the learner said about themselves is the best guess.
      final said = await (select(
        settings,
      )..where((s) => s.name.equals(experienceSetting))).getSingleOrNull();
      final experience = Experience.values.where((e) => e.name == said?.value).firstOrNull;
      return experience == null ? const PuzzleRating() : PuzzleRating(value: experience.guess);
    }
    // A placement test is worth as many puzzles as it had.
    final placed = rated.where((a) => a.mode == PuzzleMode.placement.name).length;
    return PuzzleRating(
      value: rated.first.ratingAfter!,
      solved: rated.length - placed + placed * Placement.length,
    );
  }

  /// How many puzzles the learner has solved or missed since [start], apart from lessons and tests.
  Stream<int> watchPuzzleCount(DateTime start) {
    final count = puzzleAttempts.id.count();
    return (selectOnly(puzzleAttempts)
          ..addColumns([count])
          ..where(
            puzzleAttempts.at.isBiggerOrEqualValue(start) &
                puzzleAttempts.mode.isNotIn([PuzzleMode.lesson.name, PuzzleMode.placement.name]),
          ))
        .watchSingle()
        .map((row) => row.read(count) ?? 0);
  }

  /// Puzzles tried since then, so that none comes back too soon.
  Future<Set<String>> puzzlesSince(DateTime since) async {
    final rows = await (select(
      puzzleAttempts,
    )..where((a) => a.at.isBiggerOrEqualValue(since))).get();
    return {for (final row in rows) row.puzzle};
  }

  /// When each puzzle that went wrong is due again.
  Stream<Map<String, DateTime>> watchPuzzleCards() =>
      select(puzzleCards).watch().map((rows) => {for (final row in rows) row.puzzle: row.due});

  /// The puzzles due again, the longest overdue first.
  Future<List<String>> puzzlesDue(DateTime now) async {
    final rows = await (select(puzzleCards)..orderBy([(c) => OrderingTerm.asc(c.due)])).get();
    return [
      for (final row in rows)
        if (isDueOn(now, row.due)) row.puzzle,
    ];
  }

  /// The puzzle rating after every puzzle or test that changed it.
  Stream<List<({DateTime at, double value})>> watchPuzzleRatings() =>
      (select(puzzleAttempts)..where((a) => a.ratingAfter.isNotNull())).watch().map(
        (rows) => [for (final row in rows) (at: row.at, value: row.ratingAfter!)],
      );

  Stream<List<PuzzleAttempt>> watchPuzzleAttempts() =>
      (select(puzzleAttempts)
            ..where((a) => a.puzzle.isNotValue(''))
            ..orderBy([(a) => OrderingTerm.desc(a.id)]))
          .watch();
}
