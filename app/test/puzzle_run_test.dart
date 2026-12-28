import 'package:dartchess/dartchess.dart' show Move;
import 'package:drift/native.dart';
import 'package:fake_async/fake_async.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_controller.dart';
import 'package:tabiya/learn/puzzle_run.dart';
import 'package:tabiya_core/tabiya_core.dart';

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late ContentDatabase content;
  late AppDatabase database;
  var now = DateTime(2027, 1, 4, 9);
  setUp(() {
    now = DateTime(2027, 1, 4, 9);
    content = ContentDatabase(sqlite3.open('assets/content.db', mode: OpenMode.readOnly));
    database = AppDatabase(executor: NativeDatabase.memory(), courses: () async => const []);
  });
  tearDown(() async {
    await database.close();
    content.close();
  });

  Future<void> wait([int turns = 20]) async {
    for (var i = 0; i < turns; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  Future<PuzzleRun> start(PuzzleMode mode, {String? theme, int? length}) async {
    final run = PuzzleRun(
      mode: mode,
      theme: theme,
      length: length,
      content: content,
      database: database,
      scheduler: MemoryScheduler(fuzz: false, inDays: true),
      clock: () => now,
      pause: Duration.zero,
    );
    addTearDown(run.dispose);
    await run.start();
    await wait();
    return run;
  }

  Future<void> solve(PuzzleController puzzle) async {
    final moves = puzzle.puzzle.moves;
    for (var i = 1; i < moves.length && !puzzle.isSolved; i += 2) {
      puzzle.play(Move.parse(moves[i])!);
      await wait();
    }
  }

  /// A legal move that is not the answer and does not mate.
  Future<void> miss(PuzzleRun run) async {
    final puzzle = run.current!;
    final position = puzzle.position;
    final wrong = legalMovesOf(position)
        .map(position.normalizeMove)
        .firstWhere((m) => m != puzzle.expected && !position.play(m).isCheckmate);
    puzzle.play(wrong);
    await wait();
  }

  test('a mixed run follows the rating, and the first miss decides', () async {
    final run = await start(PuzzleMode.mixed, length: 3);
    expect((run.current!.puzzle.rating - 800).abs(), lessThanOrEqualTo(100));
    await solve(run.current!);
    expect(run.results, [true]);
    expect(run.change, greaterThan(20));
    final up = run.rating.value;
    run.next();
    await wait();
    await miss(run);
    expect(run.results, [true, false]);
    expect(run.change, lessThan(-20));
    expect(run.rating.value, lessThan(up));
    final down = run.rating.value;
    await miss(run);
    await solve(run.current!);
    expect(run.results, [true, false], reason: 'finishing it later changes nothing');
    expect(run.rating.value, down);
    run.next();
    await wait();
    run.current!.hint();
    await wait();
    expect(run.results, [true, false, false], reason: 'a hint counts like a miss');
    await solve(run.current!);
    expect((run.isLast, run.isOver), (true, false));
    run.next();
    expect(run.isOver, isTrue);
    expect(await database.watchPuzzleCards().first, hasLength(2));
  });

  test('one theme stays with it and never repeats', () async {
    final run = await start(PuzzleMode.theme, theme: 'enPassant');
    final codes = <String>{};
    for (var i = 0; i < 12; i++) {
      expect(codes.add(run.current!.puzzle.code), isTrue);
      await solve(run.current!);
      run.next();
      await wait(4);
    }
    final again = await start(PuzzleMode.theme, theme: 'enPassant');
    expect(codes, isNot(contains(again.current!.puzzle.code)));
  });

  test('a streak gets harder and ends at the first miss', () async {
    var saved = -1;
    final run = PuzzleRun(
      mode: PuzzleMode.streak,
      content: content,
      database: database,
      scheduler: MemoryScheduler(fuzz: false, inDays: true),
      clock: () => now,
      pause: Duration.zero,
      onOver: (run) => saved = run.solved,
    );
    addTearDown(run.dispose);
    await run.start();
    await wait();
    final first = run.current!.puzzle.rating;
    for (var i = 0; i < 14; i++) {
      await solve(run.current!);
      await wait();
    }
    expect(run.solved, 14);
    expect(run.current!.puzzle.rating, greaterThan(first + 150));
    await miss(run);
    expect((run.isOver, run.solved, saved), (true, 14, 14));
    expect(run.current!.expectedSan, isNotNull);
    expect(run.rating.solved, 0, reason: 'a run does not change the rating');
  });

  test('missed puzzles come back when they are due, and later each time', () async {
    final run = await start(PuzzleMode.mixed);
    final missed = run.current!.puzzle.code;
    await miss(run);
    expect((await start(PuzzleMode.again)).isEmpty, isTrue);

    now = now.add(const Duration(days: 1, minutes: 1));
    final again = await start(PuzzleMode.again);
    expect(again.current!.puzzle.code, missed);
    await solve(again.current!);
    expect(again.isLast, isTrue);
    again.next();
    expect((again.isOver, again.isEmpty, again.solved), (true, false, 1));
    await wait();
    final due = (await database.watchPuzzleCards().first)[missed]!;
    expect(due.difference(now).inDays, greaterThanOrEqualTo(2));

    now = due;
    final third = await start(PuzzleMode.again);
    await miss(third);
    final soon = (await database.watchPuzzleCards().first)[missed]!;
    expect(soon.difference(now), const Duration(days: 1), reason: 'missed again');
  });

  test('a storm runs for three minutes, a miss costs ten seconds', () {
    fakeAsync((async) {
      final run = PuzzleRun(
        mode: PuzzleMode.storm,
        content: content,
        database: database,
        scheduler: MemoryScheduler(fuzz: false, inDays: true),
        clock: () => now,
      );
      run.start();
      async.elapse(const Duration(seconds: 1));
      expect(run.storm.left.inSeconds, inInclusiveRange(178, 180));
      final puzzle = run.current!;
      final position = puzzle.position;
      puzzle.play(
        legalMovesOf(position)
            .map(position.normalizeMove)
            .firstWhere((m) => m != puzzle.expected && !position.play(m).isCheckmate),
      );
      async.elapse(const Duration(seconds: 1));
      expect(run.results, [false]);
      expect(run.storm.left.inSeconds, inInclusiveRange(167, 169));
      expect(run.current, isNot(same(puzzle)));

      run.pause();
      final left = run.storm.left;
      async.elapse(const Duration(minutes: 5));
      expect(run.storm.left, left);
      run.resume();
      async.elapse(const Duration(minutes: 3));
      expect(run.isOver, isTrue);
      expect(run.solved, 0);
      run.dispose();
      async.flushTimers();
    });
  });
}
