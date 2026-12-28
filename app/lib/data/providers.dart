import 'dart:async';
import 'dart:math';

import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../engine/device.dart';
import '../engine/effort_keeper.dart';
import '../engine/engine_hub.dart';
import '../engine/move_judge.dart';
import '../learn/learning_store.dart';
import '../play/game_setup.dart';
import '../play/game_store.dart';
import '../today/session.dart';
import 'content_database.dart';
import 'database.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  final database = AppDatabase(courses: () => ref.read(coursesProvider.future));
  ref.onDispose(database.close);
  return database;
});

/// The learner's choices, with their defaults.
class AppSettings {
  const AppSettings({
    this.recallTarget = 0.9,
    this.chosen = starterOpenings,
    this.play = const GameSetup(),
    this.turnsBoard = true,
    this.bests = const {},
  });

  factory AppSettings.from(Map<String, String> saved) => AppSettings(
    recallTarget: double.tryParse(saved[_recallTarget] ?? '') ?? 0.9,
    chosen: saved[_chosen]?.split(' ').where((id) => id.isNotEmpty).toSet() ?? starterOpenings,
    play: GameSetup.fromJson(saved[_play]),
    turnsBoard: saved[_turnsBoard] != 'false',
    bests: {
      for (final mode in PuzzleMode.values) mode: ?int.tryParse(saved['$_best${mode.name}'] ?? ''),
    },
  );

  /// One opening as White, one against 1. e4 and one against 1. d4 cover every game.
  static const starterOpenings = {'italian-game', 'open-games-black', 'queens-gambit-declined'};
  static const _recallTarget = 'recallTarget';
  static const _chosen = 'chosenOpenings';
  static const _play = 'play';
  static const _turnsBoard = 'turnsBoard';
  static const _best = 'best.';

  /// The share of moves the learner should still know when they come back for review.
  final double recallTarget;

  /// Ids of the courses that new lines are taken from.
  final Set<String> chosen;

  /// The choices for the last game, offered again for the next.
  final GameSetup play;

  /// Whether the board turns to the player to move when two people share it.
  final bool turnsBoard;

  /// The most puzzles solved in one run, for the modes that are played as runs.
  final Map<PuzzleMode, int> bests;

  int best(PuzzleMode mode) => bests[mode] ?? 0;
}

final settingsProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchSettings().map(AppSettings.from),
);

/// Changes the learner's choices.
class SettingsWriter {
  const SettingsWriter(this._database);

  final AppDatabase _database;

  Future<void> recallTarget(double value) =>
      _database.saveSetting(AppSettings._recallTarget, '$value');

  Future<void> play(GameSetup setup) => _database.saveSetting(AppSettings._play, setup.toJson());

  Future<void> turnsBoard({required bool on}) =>
      _database.saveSetting(AppSettings._turnsBoard, '$on');

  /// Keeps the best result of a run.
  Future<void> best(PuzzleMode mode, int solved) => _database.changeSetting(
    '${AppSettings._best}${mode.name}',
    (saved) => '${max(int.tryParse(saved ?? '') ?? 0, solved)}',
  );

  /// Adds an opening to the ones being learned, or takes it out.
  Future<void> choose(String courseId, {required bool isLearning}) =>
      _database.changeSetting(AppSettings._chosen, (saved) {
        final ids = {
          ...AppSettings.from({AppSettings._chosen: ?saved}).chosen,
        };
        isLearning ? ids.add(courseId) : ids.remove(courseId);
        return ids.join(' ');
      });
}

final settingsWriterProvider = Provider((ref) => SettingsWriter(ref.watch(databaseProvider)));

final schedulerProvider = Provider((ref) {
  final target = ref.watch(settingsProvider.select((s) => s.value?.recallTarget));
  return MemoryScheduler(targetRecall: target ?? 0.9);
});

/// For puzzles that went wrong.
final puzzleSchedulerProvider = Provider((ref) => MemoryScheduler(inDays: true));

/// Listens to how the phone is doing.
final effortKeeperProvider = Provider((ref) {
  final keeper = EffortKeeper(device: watchDevice());
  ref.onDispose(keeper.dispose);
  return keeper;
});

final engineHubProvider = Provider((ref) {
  final hub = EngineHub(keeper: ref.watch(effortKeeperProvider));
  ref.onDispose(hub.close);
  return hub;
});

/// Null in tests, which then behave as if there were no engine.
final moveJudgeProvider = Provider<MoveJudge?>((ref) => MoveJudge(ref.watch(engineHubProvider)));

/// The time, replaceable in tests.
final clockProvider = Provider<DateTime Function()>((ref) => DateTime.now);

/// The current time, refreshed every minute so that moves falling due appear by themselves.
class Now extends Notifier<DateTime> {
  @override
  DateTime build() {
    final timer = Timer.periodic(const Duration(minutes: 1), (_) => refresh());
    ref.onDispose(timer.cancel);
    return ref.watch(clockProvider)();
  }

  /// Timers stop while the app is in the background, so this is also called when it returns.
  void refresh() => state = ref.read(clockProvider)();
}

final nowProvider = NotifierProvider<Now, DateTime>(Now.new);

/// Every bundled course, in library order.
final coursesProvider = FutureProvider<List<Course>>((ref) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final texts = [
    for (final file in manifest.listAssets())
      if (file.startsWith('assets/courses/')) await rootBundle.loadString(file),
  ];
  // Reading them plays through every move and checks every claim, too much for the first frame.
  return compute(_parseCourses, texts);
});

List<Course> _parseCourses(List<String> texts) =>
    [for (final text in texts) parseCourse(text).course].nonNulls.toList()
      ..sort((a, b) => a.order.compareTo(b.order));

/// Every bundled group of lessons, in the order they are meant to be learned.
final lessonsProvider = FutureProvider<List<LessonGroup>>((ref) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final texts = [
    for (final file in manifest.listAssets())
      if (file.startsWith('assets/lessons/')) await rootBundle.loadString(file),
  ];
  return compute(_parseLessons, texts);
});

List<LessonGroup> _parseLessons(List<String> texts) {
  int place(LessonGroup group) => LessonGroup.order.indexOf(group.id);
  return [for (final text in texts) parseLessons(text).group].nonNulls.toList()
    ..sort((a, b) => place(a).compareTo(place(b)));
}

/// Finished lessons by id.
final lessonResultsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchLessons());

/// The fewest moves for every ending done so far, by its id.
final endgamesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchEndgames());
final puzzleRatingProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchPuzzleRating(),
);
final _puzzleCardsProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchPuzzleCards(),
);

/// How many puzzles that went wrong are due again.
final duePuzzlesProvider = Provider<int>((ref) {
  final now = ref.watch(nowProvider);
  final cards = ref.watch(_puzzleCardsProvider).value ?? const {};
  return cards.values.where((due) => !due.isAfter(now)).length;
});

final taughtProvider = Provider((ref) => TaughtMoves(ref.watch(coursesProvider).value ?? const []));

final contentProvider = FutureProvider<ContentDatabase>((ref) async {
  final content = await ContentDatabase.open();
  ref.onDispose(content.close);
  return content;
});

final quizMakerProvider = FutureProvider<QuizMaker>((ref) async {
  final courses = await ref.watch(coursesProvider.future);
  final content = await ref.watch(contentProvider.future);
  return QuizMaker(courses, openingName: content.openingName);
});

final cardsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchCards());

/// When each finished line was first learned, by chapter id.
final learnedProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchLearned());
final quizzesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchQuizzes());
final practiceDaysProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchPracticeDays(),
);

final openGamesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchOpenGames());
final finishedGamesProvider = StreamProvider(
  (ref) => ref.watch(databaseProvider).watchFinishedGames(),
);
final ratingProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchRating());
final mistakesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchMistakes());

/// Mistakes from the learner's games that are due to be solved again.
final dueMistakesProvider = Provider<List<Mistake>>((ref) {
  final now = ref.watch(nowProvider);
  final all = ref.watch(mistakesProvider).value ?? const [];
  return [
    for (final mistake in all)
      if (!mistake.due.isAfter(now)) mistake,
  ];
});

/// How far each level has been beaten.
final beatenProvider = Provider<Map<int, Mastery>>((ref) {
  final beaten = <int, Mastery>{};
  for (final game in ref.watch(finishedGamesProvider).value ?? const <SavedGame>[]) {
    if (game.level == null || game.winner == null || game.winner != game.learner) continue;
    if (beaten[game.level] == Mastery.solid || !game.isFromTheStart) continue;
    // Drawn like a half and a fully remembered move on the opening map.
    beaten[game.level!] = game.withCoach ? Mastery.familiar : Mastery.solid;
  }
  return beaten;
});

/// The ids of every card due now.
final dueCardsProvider = Provider<Set<String>>((ref) {
  final cards = ref.watch(cardsProvider).value ?? const {};
  final now = ref.watch(nowProvider);
  return {
    for (final MapEntry(:key, :value) in cards.entries)
      if (value.isDue(now)) key,
  };
});

/// Line replays that cover every move due now.
final dueRunsProvider = Provider<List<ReviewRun>>(
  (ref) => planReviews(ref.watch(coursesProvider).value ?? const [], ref.watch(dueCardsProvider)),
);

/// Today's work. Null until progress has been read.
final sessionProvider = Provider<Session?>((ref) {
  final courses = ref.watch(coursesProvider).value;
  final learned = ref.watch(learnedProvider).value;
  final settings = ref.watch(settingsProvider).value;
  final quizzes = ref.watch(quizzesProvider).value;
  final days = ref.watch(practiceDaysProvider).value;
  if (courses == null ||
      learned == null ||
      settings == null ||
      quizzes == null ||
      days == null ||
      !ref.watch(cardsProvider).hasValue) {
    return null;
  }
  final now = ref.watch(nowProvider);
  return Session.of(
    due: ref.watch(dueRunsProvider),
    reviewedToday: days.any((d) => isSameDay(d, now)),
    nextLine: nextLine(courses, settings.chosen, learned.keys.toSet()),
    learned: learned,
    quizzedToday: quizzes.any((q) => q.mode == QuizMode.daily.name && isSameDay(q.at, now)),
    now: now,
  );
});

/// The ways a quiz can be started.
enum QuizMode {
  /// Part of today's session.
  daily,

  /// Right after learning a line.
  lesson,

  /// Asked for by the learner.
  practice,

  /// Moves against the clock, until the first miss.
  speed,

  /// Everything learned, once a week.
  exam,
}
