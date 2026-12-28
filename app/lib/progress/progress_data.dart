import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../learn/learning_store.dart';
import '../learn/puzzles_screen.dart' show puzzleThemes;
import '../play/game_store.dart';

/// Every opening the learner has begun, with how well its moves are remembered.
final masteryProvider = Provider<List<(Course, Map<Mastery, int>)>>((ref) {
  final cards = ref.watch(cardsProvider).value ?? const {};
  return [
    for (final course in ref.watch(coursesProvider).value ?? const <Course>[])
      if (masteryOf(course, cards) case final counts
          when counts[Mastery.unseen]! < course.cards.length)
        (course, counts),
  ];
});

/// How many moves fall due on each of the next seven days.
final reviewsToComeProvider = Provider<List<int>>(
  (ref) => reviewsToCome(
    reviewTimes(
      ref.watch(coursesProvider).value ?? const [],
      ref.watch(cardsProvider).value ?? const {},
    ),
    ref.watch(nowProvider),
  ),
);

typedef Rating = ({DateTime at, double value});

/// The rating against the computer at the end of every day it changed.
final gameRatingsProvider = Provider<List<Rating>>((ref) {
  final games = ref.watch(finishedGamesProvider).value ?? const <SavedGame>[];
  return dayByDay([
    for (final game in games)
      if (game.ratingAfter case final after?) (at: game.playedAt, value: after),
  ]);
});

final _puzzleRatingsProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchPuzzleRatings(),
);
final puzzleRatingsProvider = Provider<List<Rating>>(
  (ref) => dayByDay(ref.watch(_puzzleRatingsProvider).value ?? const []),
);

final _attemptsProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchPuzzleAttempts(),
);

/// The themes that went worst in the last few hundred puzzles.
final weakThemesProvider = FutureProvider<List<ThemeResult>>((ref) async {
  final attempts = await ref.watch(_attemptsProvider.future);
  final content = await ref.watch(contentProvider.future);
  const modes = [PuzzleMode.mixed, PuzzleMode.theme, PuzzleMode.storm, PuzzleMode.streak];
  final latest = attempts
      .where((attempt) => modes.any((mode) => mode.name == attempt.mode))
      .take(400);
  final results = content.themeResults({for (final a in latest) a.puzzle: a.correct});
  final known = {for (final themes in puzzleThemes.values) ...themes};
  return weakThemes(results.where((result) => known.contains(result.theme)));
});

final milestonesProvider = Provider<Milestones>((ref) {
  final beaten = <int, DateTime>{};
  // The latest game comes first, so the first win of a level is kept last.
  for (final game in ref.watch(finishedGamesProvider).value ?? const <SavedGame>[]) {
    final isWin = game.winner != null && game.winner == game.learner;
    if (isWin && game.level != null && !game.withCoach && game.isFromTheStart) {
      beaten[game.level!] = game.playedAt;
    }
  }
  final solved = [
    for (final attempt in ref.watch(_attemptsProvider).value ?? const <PuzzleAttempt>[])
      if (attempt.correct && attempt.mode != PuzzleMode.placement.name) attempt.at,
  ]..sort();
  return Milestones.of(
    learned: ref.watch(learnedProvider).value ?? const {},
    courses: ref.watch(bundledCoursesProvider).value ?? const [],
    lessons: {
      for (final result in (ref.watch(lessonResultsProvider).value ?? const {}).values)
        result.lesson: result.at,
    },
    groups: {
      for (final group in ref.watch(lessonsProvider).value ?? const <LessonGroup>[])
        group.id: [for (final lesson in group.lessons) lesson.id],
    },
    beaten: beaten,
    levels: botLevels.length,
    puzzles: solved,
    days: ref.watch(practiceDaysProvider).value ?? const [],
  );
});
