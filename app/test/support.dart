import 'dart:async';
import 'dart:io';
import 'dart:math' show Random;

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' hide File;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/services.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' show OpenMode, sqlite3;
import 'package:tabiya/data/backup.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/engine/effort_keeper.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya/engine/move_judge.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya/quiz/quiz_screen.dart';
import 'package:tabiya/today/session.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Loads the real font, so that text takes the space it takes on a phone.
Future<void> loadFonts() async {
  final loader = FontLoader('Barlow');
  for (final weight in ['Regular', 'Medium', 'SemiBold', 'Bold']) {
    final bytes = File('assets/fonts/Barlow-$weight.ttf').readAsBytesSync();
    loader.addFont(Future.value(ByteData.sublistView(bytes)));
  }
  await loader.load();
}

/// Loads the icon font from the Flutter SDK, for pictures of whole screens.
Future<void> loadIcons() async {
  final root = Platform.environment['FLUTTER_ROOT']!;
  final bytes = File('$root/bin/cache/artifacts/material_fonts/MaterialIcons-Regular.otf')
      .readAsBytesSync();
  await (FontLoader('MaterialIcons')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}

/// Loads a font of the Mac that has the letters of every language, in place of the ones a phone brings.
Future<void> loadEveryLetter() async {
  final bytes = File('/System/Library/Fonts/Supplemental/Arial Unicode.ttf').readAsBytesSync();
  await (FontLoader('Roboto')..addFont(Future.value(ByteData.sublistView(bytes)))).load();
}

Course _course(String id) => parseCourse(File('assets/courses/$id.pgn').readAsStringSync()).course!;

final italian = _course('italian-game');
final ruyLopez = _course('ruy-lopez');
final openGames = _course('open-games-black');

/// Every bundled course, in library order.
final allCourses = [
  for (final file in Directory('assets/courses').listSync().whereType<File>())
    parseCourse(file.readAsStringSync()).course!,
]..sort((a, b) => a.order.compareTo(b.order));

/// Tests with this in their name show the app as readers of Arabic will see it.
const mirrored = 'a phone read from right to left';

/// What every screen has to fit, with the scale of the text.
const trySizes = [
  ('a small phone with large text', Size(320, 568), 2.0),
  ('a phone on its side', Size(844, 390), 1.0),
  ('a tablet', Size(1024, 1366), 1.0),
  (mirrored, Size(390, 844), 1.0),
];

/// Every bundled group of lessons, in the order they are meant to be learned.
final allLessons = [
  for (final id in LessonGroup.order)
    if (File('assets/lessons/$id.txt').existsSync()) parseLessons(readLessons(id)).group!,
];

/// The text of a bundled group of lessons.
String readLessons(String group) => File('assets/lessons/$group.txt').readAsStringSync();

/// Taps a move on the real board, the way a learner does.
Future<void> tapMove(WidgetTester tester, String uci) async {
  await tapSquare(tester, uci.substring(0, 2));
  await tapSquare(tester, uci.substring(2, 4));
  if (uci.length < 5) return;
  // The choices hang from the last rank: queen, knight, rook, bishop.
  await settle(tester);
  final down = 'qnrb'.indexOf(uci[4]);
  await tapSquare(tester, '${uci[2]}${uci[3] == '8' ? 8 - down : 1 + down}');
}

Future<void> tapSquare(WidgetTester tester, String name) async {
  final finder = find.byType(Chessboard);
  final board = tester.getRect(finder);
  final square = board.width / 8;
  var (file, rank) = (name.codeUnitAt(0) - 97, int.parse(name[1]) - 1);
  if (tester.widget<Chessboard>(finder).orientation == Side.black) {
    (file, rank) = (7 - file, 7 - rank);
  }
  await tester.tapAt(
    Offset(board.left + (file + 0.5) * square, board.top + (7 - rank + 0.5) * square),
  );
  await tester.pump(const Duration(milliseconds: 50));
}

/// Works with the database, which needs real time and not the test's pretend clock.
Future<T> live<T>(WidgetTester tester, Future<T> Function() job) async =>
    (await tester.runAsync(() async {
      final result = await job();
      // Closing the database waits for a timer of every query, which runs in real time too.
      await Future<void>.delayed(Duration.zero);
      return result;
    })) as T;

/// Lets the opponent's replies and the board animation finish.
Future<void> settle(WidgetTester tester) async {
  for (var i = 0; i < 40; i++) {
    await tester.pump(const Duration(milliseconds: 200));
  }
}

/// Plays a chapter three times: shown, with a hint, and from memory. Starts at the idea.
Future<void> learnLine(WidgetTester tester, Chapter chapter) async {
  await settle(tester);
  // Nobody wrote an idea for lines of the learner's own.
  if (chapter.idea.isNotEmpty) expect(find.text(chapter.idea), findsOneWidget);
  await tester.tap(find.text('Start'));
  for (var pass = 0; pass < 3; pass++) {
    for (final move in chapter.learnerMoves) {
      // Moves already taught in an earlier chapter play themselves the first time.
      if (pass == 0 && move.ply < chapter.startAt) continue;
      await settle(tester);
      await tapMove(tester, move.uci);
    }
  }
  await settle(tester);
}

/// Taps an answer, scrolling to it first if the screen is small.
Future<void> tapText(WidgetTester tester, String text) async {
  // Between words that run from right to left, a move is held together by marks that nobody sees.
  final asMove = '\u2066$text\u2069';
  if (find.text(asMove).evaluate().isNotEmpty) return tapText(tester, asMove);
  if (find.text(text).evaluate().isEmpty) {
    // Not the line of stations at the top, which scrolls sideways.
    final list = find.byWidgetPredicate(
      (widget) =>
          widget is Scrollable && axisDirectionToAxis(widget.axisDirection) == Axis.vertical,
    );
    await tester.scrollUntilVisible(find.text(text), 80, scrollable: list.first);
  }
  await tester.ensureVisible(find.text(text).last);
  await tester.pump();
  await tester.tap(find.text(text).last);
  await tester.pump(const Duration(milliseconds: 50));
}

/// Answers one question on the quiz screen, right or wrong, without going on to the next.
///
/// [nextTurn] waits until the opponent has replied, in questions with several moves.
Future<void> answer(
  WidgetTester tester,
  Question question, {
  bool right = true,
  Future<void> Function()? nextTurn,
}) async {
  switch (question) {
    case MoveQuestion(:final moves):
      if (!right) {
        await tapMove(tester, _otherMove(moves.first.before, moves.first));
        return;
      }
      for (var i = 0; i < moves.length; i += 2) {
        await tapMove(tester, moves[i].uci);
        if (i + 2 < moves.length) await (nextTurn?.call() ?? settle(tester));
      }
    case ThreatQuestion(:final position, :final threat):
      await tapMove(
        tester,
        right
            ? threat.uci
            : [
                for (final MapEntry(:key, :value) in position.legalMoves.entries)
                  for (final to in value.squares) '${key.name}${to.name}',
              ].firstWhere((uci) => uci != threat.uci),
      );
    case ChoiceQuestion(:final choices, answer: final index):
      await tapText(tester, choices[right ? index : (index + 1) % choices.length].text);
    case VerdictQuestion(:final isGood):
      await tapText(tester, isGood == right ? 'Good move' : 'Mistake');
    case OrderQuestion(:final first, :final tooEarly):
      await tapText(tester, right ? first.san : tooEarly.san);
    case SquareQuestion(:final home):
      await tapSquare(tester, right ? home.name : (home.name == 'a8' ? 'b8' : 'a8'));
  }
  await tester.pump(const Duration(milliseconds: 300));
}

/// A legal move that no course teaches here.
String _otherMove(Position position, CourseMove move) {
  final known = {move.uci, for (final m in move.alternatives) m.uci};
  final taught = {
    for (final course in allCourses)
      for (final chapter in course.chapters)
        for (final m in chapter.moves)
          if (m.keyBefore == move.keyBefore) m.uci,
  };
  return [
    for (final MapEntry(:key, :value) in position.legalMoves.entries)
      for (final to in value.squares) '${key.name}${to.name}',
  ].firstWhere((uci) => !known.contains(uci) && !taught.contains(uci) && !_castles(position, uci));
}

/// The board lists castling as the king taking its rook, which is not how a learner taps it.
bool _castles(Position position, String uci) =>
    position.board.roleAt(Square.parse(uci.substring(0, 2))!) == Role.king;

/// Goes through the whole quiz on screen and closes its result. [wrong] lists questions, counted
/// from zero, to answer wrongly.
Future<List<Question>> takeQuiz(WidgetTester tester, {Set<int> wrong = const {}}) async {
  await settle(tester);
  final questions = tester.widget<QuizScreen>(find.byType(QuizScreen)).questions;
  for (final (i, question) in questions.indexed) {
    expect(find.text('Question ${i + 1} of ${questions.length}'), findsOneWidget);
    await answer(tester, question, right: !wrong.contains(i));
    await settle(tester);
    expect(
      find.text(wrong.contains(i) ? 'Not quite' : 'Right'),
      findsOneWidget,
      reason: question.id,
    );
    await tester.tap(find.text(i == questions.length - 1 ? 'See the result' : 'Next'));
    await settle(tester);
  }
  final right = questions.length - wrong.length;
  expect(find.text('$right of ${questions.length} right'), findsOneWidget);
  await tester.tap(find.text('Finish'));
  await settle(tester);
  return questions;
}

/// Stands in for the engine, with an answer for each move.
class FakeJudge implements MoveJudge {
  const FakeJudge(this.answers);

  final Map<String, Judgement> answers;

  @override
  Future<Judgement?> judge(Position position, Move move) async => answers[move.uci];
}

/// Stands in for both engines. Without answers of its own, the bot plays the first legal move and
/// every position is even.
class FakeHub implements EngineHub {
  FakeHub({this.bot, this.eval});

  /// The bot's move after the given ones.
  final String? Function(List<String> moves)? bot;

  /// The evaluation after the given moves, for the side to move.
  final PositionEval? Function(List<String> moves)? eval;

  /// While set, evaluations wait for it, as on a slow phone.
  Completer<void>? gate;

  /// The same for the bot's moves.
  Completer<void>? botGate;

  /// While set, nothing gets an answer.
  bool isBroken = false;
  int botMoves = 0;
  int looks = 0;

  static String _firstMove(String? startFen, List<String> moves) {
    final position = ChessGame(startFen: startFen, moves: moves).position;
    final MapEntry(:key, :value) = position.legalMoves.entries.firstWhere(
      (e) => e.value.isNotEmpty,
    );
    return '${key.name}${value.first!.name}';
  }

  @override
  Future<String?> botMove(
    BotLevel level, {
    String? startFen,
    List<String> moves = const [],
    Cancellation? cancellation,
  }) async {
    botMoves++;
    if (botGate case final gate?) await gate.future;
    if (isBroken) throw const EngineFailure('broken');
    return bot?.call(moves) ?? _firstMove(startFen, moves);
  }

  @override
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    Cancellation? cancellation,
  }) async {
    looks++;
    if (gate case final gate?) await gate.future;
    if (isBroken) throw const EngineFailure('broken');
    if (cancellation?.isCancelled ?? false) throw const SearchCancelled();
    final found =
        eval?.call(moves) ?? PositionEval(const Score.centipawns(0), [_firstMove(startFen, moves)]);
    return SearchResult(
      bestMove: found.line.first,
      lines: [EngineLine(rank: 1, depth: 1, score: found.score!, moves: found.line)],
    );
  }

  @override
  Future<void> close() async {}

  @override
  Future<void> closeIdle() async {}
}

/// Forgets everything, as if the app had just been installed.
Future<void> emptyDatabase(AppDatabase database) async {
  for (final table in database.allTables) {
    await database.delete(table).go();
  }
}

/// What the first run saves for someone who wants openings only.
Future<void> answerFirstRun(AppDatabase database) async {
  final write = SettingsWriter(database);
  await write.goal(Goal.openings);
  await write.minutes(5);
  await write.welcomed();
}

class TestApp {
  /// The learner has opened the app before and wants openings only, unless [isNew].
  TestApp({
    DateTime? start,
    List<Course>? courses,
    this.judge,
    FakeHub? hub,
    this.isNew = false,
    this.readLessons,
    ReplyBook? replies,
  }) : replies = replies ?? ReplyBook(const []),
       now = start ?? DateTime(2027, 1, 4, 9),
       courses = courses ?? [italian],
       hub = hub ?? FakeHub() {
    // Every test has its own database in memory, so they cannot disturb each other.
    driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  }

  final database = AppDatabase(executor: NativeDatabase.memory(), courses: () async => const []);
  late final _folder = Directory.systemTemp.createTempSync('tabiya-test');
  late final backups = BackupStore(
    database,
    courses: () async => courses,
    folder: () async => _folder,
  );
  final content = ContentDatabase(sqlite3.open('assets/content.db', mode: OpenMode.readOnly));
  final List<Course> courses;

  /// What opponents play beside the lines. Nothing, unless a test is about it.
  final ReplyBook replies;
  final MoveJudge? judge;
  final FakeHub hub;
  final bool isNew;

  /// Replaces the bundled lessons, or fails to read them.
  final List<LessonGroup> Function()? readLessons;
  bool _isReady = false;

  /// The phone, which a test can heat up.
  final device = StreamController<DeviceState>(sync: true);
  late final keeper = EffortKeeper(device: device.stream, now: () => now);
  DateTime now;

  Future<void> pump(
    WidgetTester tester, {
    Size size = const Size(390, 844),
    TextDirection? direction,
    Widget? home,
  }) async {
    tester.view
      ..physicalSize = size * 3
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);
    if (!isNew && !_isReady) {
      _isReady = true;
      await live(tester, () => answerFirstRun(database));
    }
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          backupProvider.overrideWithValue(backups),
          clockProvider.overrideWithValue(() => now),
          randomProvider.overrideWith((ref) => Random(3)),
          bundledCoursesProvider.overrideWith((ref) => courses),
          lessonsProvider.overrideWith((ref) => readLessons?.call() ?? allLessons),
          contentProvider.overrideWith((ref) => content),
          replyBookProvider.overrideWith((ref) => replies),
          moveJudgeProvider.overrideWithValue(judge),
          engineHubProvider.overrideWithValue(hub),
          effortKeeperProvider.overrideWithValue(keeper),
          quizMakerProvider.overrideWith(
            (ref) => QuizMaker(
              ref.watch(coursesProvider).value ?? [...ref.watch(ownCoursesProvider), ...courses],
              openingName: content.openingName,
              random: Random(3),
            ),
          ),
          schedulerProvider.overrideWithValue(MemoryScheduler(fuzz: false)),
          puzzleSchedulerProvider.overrideWithValue(MemoryScheduler(fuzz: false, inDays: true)),
        ],
        child: TabiyaApp(
          direction:
              direction ?? (tester.testDescription.contains(mirrored) ? TextDirection.rtl : null),
          home: home,
        ),
      ),
    );
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 50));
  }

  /// Lets a day or more go by with the app still open.
  Future<void> wait(WidgetTester tester, Duration time) async {
    now = now.add(time);
    await tester.pump(const Duration(minutes: 1));
    await tester.pump();
  }

  /// Ends the app and lets drift's stream timers finish.
  Future<void> close(WidgetTester tester) async {
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await database.close();
    content.close();
  }
}

/// The usual sizes for things to tap, but not for the squares of a board: eight of them have to fit
/// next to each other, which makes them 40 points wide on the smallest phone. Moves can be typed
/// instead (docs/DECISIONS.md).
const androidTapTargets = _TapTargets(size: Size(48, 48), link: 'https://support.google.com');
const iOSTapTargets = _TapTargets(size: Size(44, 44), link: 'https://developer.apple.com');

class _TapTargets extends MinimumTapTargetGuideline {
  const _TapTargets({required super.size, required super.link});

  @override
  bool shouldSkipNode(SemanticsNode node) =>
      super.shouldSkipNode(node) || node.getSemanticsData().identifier.startsWith('square-');
}
