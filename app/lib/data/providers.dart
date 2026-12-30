import 'dart:async';
import 'dart:convert';
import 'dart:math';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../engine/device.dart';
import '../engine/effort_keeper.dart';
import '../engine/engine_hub.dart';
import '../engine/move_judge.dart';
import '../learn/learning_store.dart';
import '../openings/own_lines_store.dart';
import '../openings/reply_line.dart';
import '../play/game_setup.dart';
import '../play/game_store.dart';
import '../today/session.dart';
import '../ui/look.dart';
import 'content_database.dart';
import 'database.dart';
import 'language.dart';

export 'language.dart';

final databaseProvider = Provider<AppDatabase>((ref) {
  // The settings, and with them the language, can only be read once the database is up to date.
  final database = AppDatabase(courses: () => readCourses('en'));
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
    this.experience,
    this.goal = Goal.all,
    this.minutes = 10,
    this.startGroup,
    this.isWelcomed = false,
    this.reminds = false,
    this.remindsAt = 19 * 60,
    this.look = const Look(),
    this.language,
  });

  factory AppSettings.from(Map<String, String> saved) => AppSettings(
    recallTarget: double.tryParse(saved[_recallTarget] ?? '') ?? 0.9,
    chosen: saved[_chosen]?.split(' ').where((id) => id.isNotEmpty).toSet() ?? starterOpenings,
    play: GameSetup.fromJson(saved[_play]),
    turnsBoard: saved[_turnsBoard] != 'false',
    bests: {
      for (final mode in PuzzleMode.values) mode: ?int.tryParse(saved['$_best${mode.name}'] ?? ''),
    },
    experience: Experience.values.where((e) => e.name == saved[experienceSetting]).firstOrNull,
    goal: Goal.values.where((g) => g.name == saved[_goal]).firstOrNull ?? Goal.all,
    minutes: int.tryParse(saved[_minutes] ?? '') ?? 10,
    startGroup: saved[_startGroup],
    isWelcomed: saved[_welcomed] == 'true',
    reminds: saved[_reminds] == 'true',
    remindsAt: int.tryParse(saved[_remindsAt] ?? '') ?? 19 * 60,
    look: Look.from(saved),
    language: saved[_language]?.nullIfEmpty,
  );

  /// One opening as White, one against 1. e4 and one against 1. d4 cover every game.
  static const starterOpenings = {'italian-game', 'open-games-black', 'queens-gambit-declined'};
  static const _recallTarget = 'recallTarget';
  static const _chosen = 'chosenOpenings';
  static const _play = 'play';
  static const _turnsBoard = 'turnsBoard';
  static const _best = 'best.';
  static const _goal = 'goal';
  static const _minutes = 'minutes';
  static const _startGroup = 'startGroup';
  static const _welcomed = 'welcomed';
  static const _reminds = 'reminds';
  static const _remindsAt = 'remindsAt';
  static const _language = 'language';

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

  /// How much chess the learner knew at the start. Null when they did not say.
  final Experience? experience;
  final Goal goal;

  /// How long they want to practise each day.
  final int minutes;

  /// The group of lessons that suits them. Null begins at the beginning.
  final String? startGroup;

  /// Whether the questions of the first run are behind them.
  final bool isWelcomed;

  /// Whether the phone says when moves wait for review, and at which minute of the day.
  final bool reminds;
  final int remindsAt;
  final Look look;

  /// The code of the language that was chosen. Null follows the phone.
  final String? language;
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

  /// Changes one of the choices in [Look], by its name there.
  Future<void> look(String name, Object value) =>
      _database.saveSetting('${Look.prefix}$name', value is Enum ? value.name : '$value');

  Future<void> goal(Goal value) => _database.saveSetting(AppSettings._goal, value.name);

  Future<void> minutes(int value) => _database.saveSetting(AppSettings._minutes, '$value');

  /// Starts the lessons where it suits someone who says this about their chess. Puzzles they have
  /// solved say more than that.
  Future<void> experience(Experience experience) async {
    final puzzles = await _database.puzzleRating();
    final isProven = puzzles.solved >= Placement.length;
    await _level(experience, isProven ? puzzles.value : experience.guess);
  }

  /// The same after a test of the learner's level.
  Future<void> placed(Placement test, DateTime now) async {
    await _database.placePuzzleRating(test.result, now);
    // Puzzles like these cannot be solved without knowing the rules.
    final knowsRules = test.rating >= Experience.rules.guess;
    await _level(
      test.experience == Experience.none && knowsRules ? Experience.rules : test.experience,
      test.rating,
    );
  }

  Future<void> _level(Experience experience, double puzzleRating) async {
    await _database.saveSetting(experienceSetting, experience.name);
    await _database.saveSetting(AppSettings._startGroup, firstGroupFor(experience, puzzleRating));
  }

  /// Chooses the computer's level for the first game. Later the learner does that.
  Future<void> firstOpponent(double puzzleRating) => _database.changeSetting(
    AppSettings._play,
    (saved) => GameSetup.fromJson(saved).copyWith(level: botLevelFor(puzzleRating)).toJson(),
  );

  /// Takes these openings and no others.
  Future<void> openings(Set<String> ids) =>
      _database.saveSetting(AppSettings._chosen, ids.join(' '));

  Future<void> reminds({required bool on}) => _database.saveSetting(AppSettings._reminds, '$on');

  Future<void> remindsAt(int minuteOfDay) =>
      _database.saveSetting(AppSettings._remindsAt, '$minuteOfDay');

  /// Null follows the phone again.
  Future<void> language(String? code) => _database.saveSetting(AppSettings._language, code ?? '');

  /// Ends the first run.
  Future<void> welcomed() => _database.saveSetting(AppSettings._welcomed, 'true');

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

/// Chance, for the order of answers. Replaceable in tests.
final randomProvider = Provider<Random>((ref) => Random());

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

/// All files of one folder in [language], asked for at once. English stands in where a translation is
/// missing.
Future<List<ByteData>> _bundled(String folder, String language) async {
  final manifest = await AssetManifest.loadFromAssetBundle(rootBundle);
  final files = manifest.listAssets().where((file) => file.startsWith(folder)).toSet();
  return Future.wait([
    for (final file in files)
      if (file.substring(folder.length) case final name when !name.contains('/'))
        rootBundle.load(files.contains('$folder$language/$name') ? '$folder$language/$name' : file),
  ]);
}

String _textOf(ByteData file) => utf8.decode(Uint8List.sublistView(file));

/// Waits for the settings, because reading everything in the wrong language first would take twice as long.
Future<String> _language(Ref ref) async {
  final phone = ref.watch(phoneLanguagesProvider);
  String? chosen;
  try {
    chosen = await ref.watch(settingsProvider.selectAsync((settings) => settings.language));
  } on Object {
    // Whoever cannot read the settings says so.
  }
  return languageFor(chosen, phone).languageCode;
}

/// Every bundled course, in library order.
final bundledCoursesProvider = FutureProvider<List<Course>>(
  (ref) async => readCourses(await _language(ref)),
);

Future<List<Course>> readCourses(String language) async {
  final files = await _bundled('assets/courses/', language);
  // Reading them plays through thousands of moves. Side by side it is done before anyone waits for it.
  const helpers = 3;
  final parts = await Future.wait([
    for (var i = 0; i < helpers; i++)
      compute(_parseCourses, [for (var n = i; n < files.length; n += helpers) files[n]]),
  ]);
  return parts.expand((part) => part).toList()..sort((a, b) => a.order.compareTo(b.order));
}

/// The learner's own lines, as one course for each colour.
final ownCoursesProvider = Provider<List<Course>>((ref) {
  final lines = ref.watch(_ownLinesProvider).value ?? const [];
  final strings = ref.watch(stringsProvider);
  return [
    for (final side in Side.values)
      ?ownCourse(
        side: side,
        title: strings.yourLines(side.name),
        summary: strings.yourLinesAbout,
        lines: [
          for (final line in lines)
            if (line.side == side) (id: line.id, title: line.title, pgn: line.pgn),
        ],
      ),
  ];
});

final _ownLinesProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchOwnLines());

/// Everything there is to learn: the learner's own lines, then the bundled courses.
final coursesProvider = Provider<AsyncValue<List<Course>>>((ref) {
  final own = ref.watch(ownCoursesProvider);
  if (ref.watch(_ownLinesProvider) case AsyncLoading(hasValue: false)) return const AsyncLoading();
  final courses = ref.watch(bundledCoursesProvider);
  // As one text, so that nothing is worked out again when only the times have changed.
  final known = ref.watch(
    learnedRepliesProvider.select((replies) => replies.value?.keys.join('\n') ?? ''),
  );
  // Nobody has to wait for the book who has learned nothing from it.
  if (known.isEmpty) return courses.whenData((bundled) => [...own, ...bundled]);
  final book = ref.watch(replyBookProvider);
  if (book.isLoading && !book.hasValue) return const AsyncLoading();
  final strings = ref.watch(stringsProvider);
  return courses.whenData(
    (bundled) => withLearnedReplies(
      [...own, ...bundled],
      book.value ?? ReplyBook(const []),
      known.split('\n').toSet(),
      strings,
    ),
  );
});

/// What opponents play beside the lines of the courses, and the answers.
final replyBookProvider = FutureProvider<ReplyBook>(
  (ref) async => compute(_parseReplies, await rootBundle.load('assets/replies.txt')),
);

ReplyBook _parseReplies(ByteData file) => ReplyBook.parse(_textOf(file));

/// The answers to learn next, as many as a long day asks for.
final nextRepliesProvider = Provider<List<ReplyLine>>((ref) {
  final learned = ref.watch(learnedProvider).value ?? const {};
  if (learned.isEmpty) return const [];
  final book = ref.watch(replyBookProvider).value;
  if (book == null) return const [];
  return nextReplies(book, ref.watch(coursesProvider).value ?? const [], learned.keys.toSet(), {
    ...?ref.watch(learnedRepliesProvider).value?.keys,
  }, DayPlan.mostReplies);
});

/// The openings new lines come from. Nobody adds a line of their own without wanting to learn it.
final chosenProvider = Provider<Set<String>>(
  (ref) => {
    ...?ref.watch(settingsProvider).value?.chosen,
    for (final course in ref.watch(ownCoursesProvider)) course.id,
  },
);

List<Course> _parseCourses(List<ByteData> files) => [
  for (final file in files) ?parseCourse(_textOf(file), isProven: true).course,
];

/// Every bundled group of lessons, in the order they are meant to be learned.
final lessonsProvider = FutureProvider<List<LessonGroup>>(
  (ref) async => compute(_parseLessons, await _bundled('assets/lessons/', await _language(ref))),
);

List<LessonGroup> _parseLessons(List<ByteData> files) {
  int place(LessonGroup group) => LessonGroup.order.indexOf(group.id);
  return [for (final file in files) parseLessons(_textOf(file)).group].nonNulls.toList()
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
  return cards.values.where((due) => isDueOn(now, due)).length;
});

/// Puzzles solved or missed today, outside lessons and tests.
final _puzzlesTodayProvider = StreamProvider((ref) {
  final day = ref.watch(nowProvider.select((now) => DateTime(now.year, now.month, now.day)));
  return ref.watch(databaseProvider).watchPuzzleCount(day);
});

final taughtProvider = Provider((ref) => TaughtMoves(ref.watch(coursesProvider).value ?? const []));

final contentProvider = FutureProvider<ContentDatabase>((ref) async {
  final content = await ContentDatabase.open();
  ref.onDispose(content.close);
  return content;
});

final quizMakerProvider = FutureProvider<QuizMaker>((ref) async {
  final courses = ref.watch(coursesProvider);
  final own = ref.watch(ownCoursesProvider);
  final bundled = await ref.watch(bundledCoursesProvider.future);
  final content = await ref.watch(contentProvider.future);
  return QuizMaker(courses.value ?? [...own, ...bundled], openingName: content.openingName);
});

final cardsProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchCards());

final _finishedProvider = StreamProvider((ref) => ref.watch(databaseProvider).watchLearned());

AsyncValue<Map<String, DateTime>> _finished(Ref ref, {required bool replies}) => ref
    .watch(_finishedProvider)
    .whenData(
      (all) => {
        for (final MapEntry(:key, :value) in all.entries)
          if (Reply.isId(key) == replies) key: value,
      },
    );

/// When each finished line was first learned, by chapter id.
final learnedProvider = Provider((ref) => _finished(ref, replies: false));

/// The same for answers to other replies. They are kept apart, because nobody needs all of them to know an
/// opening.
final learnedRepliesProvider = Provider((ref) => _finished(ref, replies: true));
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
  // Replies that appear a moment later would push everything down.
  if (learned.isNotEmpty && ref.watch(replyBookProvider).isLoading) return null;
  final groups = ref.watch(lessonsProvider).value;
  final lessons = ref.watch(lessonResultsProvider).value;
  final puzzlesToday = ref.watch(_puzzlesTodayProvider).value;
  if (groups == null || lessons == null || puzzlesToday == null) return null;
  final now = ref.watch(nowProvider);
  return Session.of(
    plan: _isBeginner(settings, groups, lessons.keys.toSet())
        ? DayPlan.forBeginner(settings.minutes)
        : DayPlan.of(settings.goal, settings.minutes),
    progress: Progress(
      dueMoves: ref.watch(dueRunsProvider).fold(0, (n, run) => n + run.asked.length),
      learned: learned,
      replies: ref.watch(learnedRepliesProvider).value ?? const {},
      lessons: {for (final result in lessons.values) result.lesson: result.at},
      puzzlesToday: puzzlesToday,
      quizzedToday: quizzes.any((q) => q.mode == QuizMode.daily.name && isSameDay(q.at, now)),
      practisedToday: days.any((d) => isSameDay(d, now)),
    ),
    lines: nextLines(courses, ref.watch(chosenProvider), learned.keys.toSet(), 2),
    replies: ref.watch(nextRepliesProvider),
    lessons: nextLessons(groups, lessons.keys.toSet(), from: settings.startGroup, count: 7),
    now: now,
  );
});

/// Whether the learner is new to chess and has not finished the rules.
bool _isBeginner(AppSettings settings, List<LessonGroup> groups, Set<String> done) =>
    settings.experience == Experience.none &&
    groups.where((g) => g.id == 'rules').any((g) => g.lessons.any((l) => !done.contains(l.id)));

/// Whether to ask the questions of the first run. Null until that is known.
///
/// Someone who used the app before there were any has shown what they want already.
final needsWelcomeProvider = Provider<bool?>((ref) {
  final settings = ref.watch(settingsProvider).value;
  if (settings == null) return null;
  if (settings.isWelcomed) return false;
  final days = ref.watch(practiceDaysProvider).value;
  final open = ref.watch(openGamesProvider).value;
  final finished = ref.watch(finishedGamesProvider).value;
  if (days == null || open == null || finished == null) return null;
  return days.isEmpty && open.isEmpty && finished.isEmpty;
});

/// Whether something every screen waits for cannot be read: saved progress, the courses or the
/// lessons.
final hasTroubleProvider = Provider<bool>(
  (ref) => <AsyncValue<Object?>>[
    ref.watch(settingsProvider),
    ref.watch(coursesProvider),
    ref.watch(lessonsProvider),
    ref.watch(learnedProvider),
    ref.watch(cardsProvider),
    ref.watch(quizzesProvider),
    ref.watch(practiceDaysProvider),
    ref.watch(lessonResultsProvider),
    ref.watch(_puzzlesTodayProvider),
    ref.watch(openGamesProvider),
    ref.watch(finishedGamesProvider),
  ].any((source) => source.hasError && !source.hasValue),
);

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

extension on String {
  String? get nullIfEmpty => isEmpty ? null : this;
}
