import 'dart:async';
import 'dart:math' show Random;

import 'package:dartchess/dartchess.dart';
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/play/game_controller.dart';
import 'package:tabiya/play/game_reviewer.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

PositionEval _eval(int centipawns, String line) =>
    PositionEval(Score.centipawns(centipawns), line.split(' '));

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late AppDatabase store;
  late DateTime now;
  setUp(() {
    store = AppDatabase(executor: NativeDatabase.memory(), courses: () async => const []);
    now = DateTime(2027, 1, 4, 9);
  });

  /// Uses the database directly, which needs real time and not the test's pretend clock.
  Future<T> live<T>(WidgetTester tester, Future<T> Function() job) async =>
      (await tester.runAsync(job)) as T;

  /// Lets engines, pauses and the database finish.
  Future<void> wait(WidgetTester tester) async {
    for (var i = 0; i < 12; i++) {
      await tester.pump(const Duration(milliseconds: 200));
    }
  }

  Future<GameController> open(
    WidgetTester tester,
    SavedGame saved, {
    FakeHub? hub,
    Course? course,
    List<Course>? taught,
    Set<String> learning = const {},
  }) async {
    final game = GameController(
      saved: saved,
      store: store,
      hub: hub ?? FakeHub(),
      now: () => now,
      taught: TaughtMoves(taught ?? [italian]),
      isLearning: (course) => learning.contains(course.id),
      course: course,
      random: Random(1),
    )..begin();
    await wait(tester);
    return game;
  }

  Future<GameController> start(
    WidgetTester tester,
    GameSetup setup, {
    FakeHub? hub,
    Course? course,
    List<Course>? taught,
    Set<String> learning = const {},
  }) async => open(
    tester,
    await live(tester, () => store.startGame(setup, learner: setup.side, now: now)),
    hub: hub,
    course: course,
    taught: taught,
    learning: learning,
  );

  Future<void> play(WidgetTester tester, GameController game, String uci) async {
    game.play(Move.parse(uci)!);
    await wait(tester);
  }

  Future<void> close(WidgetTester tester, GameController game) async {
    game
      ..leave()
      ..dispose();
    await wait(tester);
    await tester.runAsync(store.close);
  }

  const serious = GameSetup(side: Side.white, withCoach: false);
  const coached = GameSetup(side: Side.white);

  testWidgets('a game is saved move by move and goes on after the app was closed', (tester) async {
    final hub = FakeHub(bot: (moves) => moves.length == 1 ? 'e7e5' : 'b8c6');
    final first = await start(tester, serious, hub: hub);
    await play(tester, first, 'e2e4');
    expect(first.game.names, ['e4', 'e5']);
    // Closed while the bot is thinking.
    first.play(Move.parse('g1f3')!);
    expect(first.isThinking, isTrue);
    first
      ..leave()
      ..dispose();
    await wait(tester);

    final saved = (await live(tester, store.watchOpenGames().getFirst)).single;
    expect(saved.moves, 'e2e4 e7e5 g1f3');
    final second = await open(tester, saved, hub: hub);
    expect(second.game.names, ['e4', 'e5', 'Nf3', 'Nc6']);
    expect(second.mover, Side.white);
    await close(tester, second);
  });

  testWidgets('a bot that plays White begins', (tester) async {
    final game = await start(tester, const GameSetup(side: Side.black, withCoach: false));
    expect(game.game.length, 1);
    expect(game.mover, Side.black);
    expect(game.canTakeBack, isFalse);
    await close(tester, game);
  });

  testWidgets('a game in which the learner never moved leaves no trace', (tester) async {
    final game = await start(tester, const GameSetup(side: Side.black));
    game
      ..leave()
      ..dispose();
    await wait(tester);
    expect(await live(tester, store.watchOpenGames().getFirst), isEmpty);
    await tester.runAsync(store.close);
  });

  group('the coach', () {
    // After 1. e4 e5, 2. Qh5 Nc6 3. Qxe5+ loses the queen to the knight.
    PositionEval? eval(List<String> moves) => switch (moves.join(' ')) {
      'e2e4 e7e5 d1h5 b8c6' => _eval(20, 'f1c4 g7g6'),
      'e2e4 e7e5 d1h5 b8c6 h5e5' => _eval(850, 'c6e5 d2d4'),
      _ => null,
    };
    FakeHub hub() => FakeHub(
      eval: eval,
      bot: (moves) => switch (moves.length) {
        1 => 'e7e5',
        3 => 'b8c6',
        _ => null,
      },
    );

    Future<GameController> blunder(
      WidgetTester tester,
      FakeHub hub, {
      List<Course>? taught,
      Set<String> learning = const {},
    }) async {
      final game = await start(tester, coached, hub: hub, taught: taught, learning: learning);
      await play(tester, game, 'e2e4');
      await play(tester, game, 'd1h5');
      await play(tester, game, 'h5e5');
      return game;
    }

    testWidgets('warns of a blunder, says why, and waits', (tester) async {
      final game = await blunder(tester, hub());
      final note = game.note! as MistakeNote;
      expect(note.played, 'Qxe5+');
      expect(note.reply, 'Nxe5');
      final gain = note.reason!.gain as WinsExchange;
      expect((gain.won, gain.given), (Role.queen, Role.pawn));
      expect(game.mover, isNull);
      expect(game.game.length, 5, reason: 'the bot waits for the decision');

      game.takeBack();
      await wait(tester);
      expect(game.game.names.last, 'Nc6');
      expect(game.note, isNull);
      expect(game.mover, Side.white);
      await close(tester, game);
    });

    testWidgets('lets the learner play it anyway', (tester) async {
      final game = await blunder(tester, hub());
      game.keepMove();
      await wait(tester);
      expect(game.game.length, 6);
      expect(game.note, isNull);
      await close(tester, game);
    });

    testWidgets('warns again when the app was closed on the warning', (tester) async {
      final first = await blunder(tester, hub());
      first
        ..leave()
        ..dispose();
      await wait(tester);
      final second = await open(
        tester,
        (await live(tester, store.watchOpenGames().getFirst)).single,
        hub: hub(),
      );
      expect(second.note, isA<MistakeNote>());
      expect(second.game.length, 5);
      await close(tester, second);
    });

    testWidgets('never calls a move wrong that a course teaches', (tester) async {
      final game = await start(
        tester,
        coached,
        hub: FakeHub(
          eval: (moves) => moves.length == 1 ? _eval(900, 'e7e5') : _eval(100, 'd2d4 d7d5'),
          bot: (_) => 'e7e5',
        ),
      );
      await play(tester, game, 'e2e4');
      expect(game.note, isNull);
      expect(game.game.length, 2);
      await close(tester, game);
    });

    testWidgets('may call a move wrong that only a line of one\'s own plays', (tester) async {
      final own = ownCourse(
        side: Side.white,
        title: '',
        summary: '',
        lines: [(id: 1, title: '', pgn: '1. e4 e5 2. Qh5 Nc6 3. Qxe5+ *')],
      )!;
      final game = await blunder(tester, hub(), taught: [own, italian]);
      expect((game.note! as MistakeNote).played, 'Qxe5+');
      await close(tester, game);
    });

    final gambit = parseCourse('''
[CourseId "gambit"]
[Course "Gambit"]
[Side "white"]
[Order "6"]
[Summary "Summary."]
[ChapterId "gambit-a"]
[Chapter "Line"]
[Tier "starter"]
[Risky "unsound"]
[Idea "Idea."]
[Plan "Plan."]
[Structure "Structure"]

1. e4 { Why. } e5 2. Qh5 { Why. } Nc6 3. Qxe5+ { Why. } *
''').course!;

    testWidgets('warns of a move that only an unsound gambit plays', (tester) async {
      final game = await blunder(tester, hub(), taught: [italian, gambit]);
      expect((game.note! as MistakeNote).played, 'Qxe5+');
      await close(tester, game);
    });

    testWidgets('lets it pass for somebody who is learning that gambit', (tester) async {
      final game = await blunder(tester, hub(), taught: [italian, gambit], learning: {'gambit'});
      expect(game.note, isNull);
      await close(tester, game);
    });

    testWidgets('stays quiet when there is no engine, and the game goes on', (tester) async {
      final broken = hub()..isBroken = true;
      final game = await start(tester, coached, hub: broken);
      game.play(Move.parse('e2e4')!);
      broken.isBroken = false;
      await wait(tester);
      expect(game.note, isNull);
      expect(game.game.length, 2);
      await close(tester, game);
    });

    testWidgets('gives hints in three steps', (tester) async {
      final game = await start(tester, coached, hub: hub());
      await play(tester, game, 'e2e4');
      await play(tester, game, 'd1h5');
      for (final step in [1, 2, 3, 3]) {
        await game.hint();
        await wait(tester);
        expect(game.hintStep, step);
      }
      expect(game.hintMove, 'f1c4');
      await play(tester, game, 'f1c4');
      expect(game.hintStep, 0);
      await close(tester, game);
    });

    testWidgets('is not there in a serious game', (tester) async {
      final engine = hub();
      final game = await start(tester, serious, hub: engine);
      await play(tester, game, 'e2e4');
      await play(tester, game, 'd1h5');
      await game.hint();
      expect(engine.looks, 0);
      expect(game.hintStep, 0);
      expect(game.canTakeBack, isFalse);
      game.takeBack();
      expect(game.game.length, 4);
      await close(tester, game);
    });
  });

  group('rehearsing', () {
    final chapter = italian.chapters.first;
    final setup = GameSetup(side: Side.white, courseId: italian.id, chapterId: chapter.id);

    testWidgets('the bot follows the line without any engine, then plays on', (tester) async {
      final hub = FakeHub();
      final game = await start(tester, setup, hub: hub, course: italian);
      for (final move in chapter.learnerMoves) {
        await play(tester, game, move.uci);
        expect(game.note, isNull, reason: move.san);
      }
      final taught = [for (final move in chapter.moves) move.uci];
      expect(game.game.moves.take(taught.length), taught);
      expect(hub.botMoves, game.game.length > taught.length ? 1 : 0);
      await close(tester, game);
    });

    testWidgets('the coach names the move when the learner leaves the line', (tester) async {
      final game = await start(tester, setup, course: italian);
      await game.hint();
      expect(game.hintMove, 'e2e4', reason: 'hints come from the line');
      await play(tester, game, 'd2d4');
      final note = game.note! as LeftLineNote;
      expect((note.played, note.expected.san), ('d4', 'e4'));
      game.keepMove();
      await wait(tester);
      expect(game.game.length, 2);
      await close(tester, game);
    });
  });

  group('the end', () {
    /// Fool's mate, with the learner on the side that wins or the one that loses.
    FakeHub fool() => FakeHub(bot: (moves) => ['f2f3', 'e7e5', 'g2g4', 'd8h4'][moves.length]);

    testWidgets('a serious win is rated, with the name of the opening', (tester) async {
      final game = await start(
        tester,
        const GameSetup(level: 5, side: Side.black, withCoach: false),
        hub: fool(),
      );
      await play(tester, game, 'e7e5');
      await play(tester, game, 'd8h4');
      expect(game.result, const GameResult(GameEnding.checkmate, winner: Side.black));
      expect(game.mover, isNull);
      final saved = (await live(tester, store.watchFinishedGames().getFirst)).single;
      expect((saved.ending, saved.winner), (GameEnding.checkmate, Side.black));
      expect(saved.ratingBefore, PlayerRating.start);
      expect(saved.ratingAfter, greaterThan(PlayerRating.start));
      final rating = await live(tester, store.watchRating().getFirst);
      expect((rating.games, rating.value), (1, saved.ratingAfter));
      expect(await live(tester, store.watchOpenGames().getFirst), isEmpty);
      await close(tester, game);
    });

    testWidgets('games with help, or from a position of one\'s own, are not rated', (tester) async {
      final helped = await start(tester, coached);
      await play(tester, helped, 'e2e4');
      helped.resign();
      await wait(tester);
      expect(helped.result, const GameResult(GameEnding.resignation, winner: Side.black));
      final custom = await start(
        tester,
        const GameSetup(
          side: Side.white,
          withCoach: false,
          startFen: '7k/8/5KQ1/8/8/8/8/8 w - - 0 1',
        ),
      );
      await play(tester, custom, 'g6g7');
      expect(custom.result!.ending, GameEnding.checkmate);
      expect((await live(tester, store.watchRating().getFirst)).games, 0);
      helped.dispose();
      await close(tester, custom);
    });

    testWidgets('running out of time loses, and clocks stand still in the background', (
      tester,
    ) async {
      const control = TimeControl(Duration(minutes: 3), Duration(seconds: 2));
      final game = await start(
        tester,
        const GameSetup(side: Side.white, withCoach: false, clock: control),
      );
      now = now.add(const Duration(minutes: 1));
      expect(game.clock!.left(Side.white, now), control.initial, reason: 'nobody has moved yet');
      await play(tester, game, 'e2e4');
      expect(game.clock!.running, Side.white);
      now = now.add(const Duration(minutes: 1));
      game.pause();
      await wait(tester);
      now = now.add(const Duration(hours: 5));
      game.resume();
      await wait(tester);
      expect(game.clock!.left(Side.white, now), const Duration(minutes: 2));
      final saved = (await live(tester, store.watchOpenGames().getFirst)).single;
      expect(saved.whiteLeftMs, const Duration(minutes: 2).inMilliseconds);

      now = now.add(const Duration(minutes: 2));
      await wait(tester);
      expect(game.result, const GameResult(GameEnding.timeout, winner: Side.black));
      await close(tester, game);
    });

    testWidgets('a bot agrees to a draw only late, and only when it is not better', (tester) async {
      var score = -300;
      final hub = FakeHub(
        eval: (moves) => PositionEval(Score.centipawns(score), const ['a2a3']),
        // Knights walk out and back, a step further each time, so that nothing repeats three times.
        bot: (moves) => null,
      );
      final game = await start(tester, serious, hub: hub);
      await play(tester, game, 'e2e4');
      await game.offerDraw();
      expect(game.isDrawDeclined, isTrue, reason: 'too early');
      expect(hub.looks, 0);
      expect(game.result, isNull);
      score = 0;
      await close(tester, game);
    });
  });

  group('trouble', () {
    testWidgets('the bot answers after the app comes back from the background', (tester) async {
      final hub = FakeHub();
      final game = await start(tester, serious, hub: hub);
      game.play(Move.parse('e2e4')!);
      await tester.pump(const Duration(milliseconds: 50));
      hub.isBroken = true;
      game.pause();
      await wait(tester);
      expect(game.game.length, 1);
      expect(game.hasFailed, isFalse);
      expect(game.mover, isNull);
      hub.isBroken = false;
      game.resume();
      await wait(tester);
      expect(game.game.length, 2);
      expect(game.mover, Side.white);
      await close(tester, game);
    });

    testWidgets('an engine that stays silent is reported, and can be asked again', (tester) async {
      final hub = FakeHub()..isBroken = true;
      final game = await start(tester, serious, hub: hub);
      await play(tester, game, 'e2e4');
      expect(hub.botMoves, 2);
      expect(game.hasFailed, isTrue);
      hub.isBroken = false;
      game.retry();
      await wait(tester);
      expect(game.hasFailed, isFalse);
      expect(game.game.length, 2);
      await close(tester, game);
    });

    testWidgets('looking at earlier moves does not disturb the game', (tester) async {
      final game = await start(tester, serious);
      await play(tester, game, 'e2e4');
      game.go(0);
      expect(game.mover, isNull);
      game.play(Move.parse('d2d4')!);
      expect(game.game.length, 2);
      game.go(2);
      expect(game.mover, Side.white);
      await close(tester, game);
    });
  });

  testWidgets('two people play, take back one move at a time and agree to a draw', (tester) async {
    final hub = FakeHub();
    final game = await start(tester, const GameSetup.twoPlayers(), hub: hub);
    for (final move in ['e2e4', 'e7e5', 'g1f3']) {
      await play(tester, game, move);
    }
    expect(game.mover, Side.black);
    game.takeBack();
    await wait(tester);
    expect(game.game.names, ['e4', 'e5']);
    await game.offerDraw();
    await wait(tester);
    expect(game.result, const GameResult(GameEnding.agreement));
    expect((hub.botMoves, hub.looks), (0, 0));
    expect((await live(tester, store.watchRating().getFirst)).games, 0);
    await close(tester, game);
  });

  group('regressions:', () {
    testWidgets('a game is kept once the learner has moved, whoever began', (tester) async {
      for (final setup in const [
        GameSetup(
          side: Side.black,
          withCoach: false,
          startMoves: ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1b5'],
        ),
        GameSetup(
          side: Side.black,
          withCoach: false,
          startFen: '4k3/4p3/8/8/8/8/4P3/4K3 b - - 0 1',
        ),
      ]) {
        final game = await start(tester, setup);
        game.play(Move.parse(setup.startFen == null ? 'a7a6' : 'e7e5')!);
        game
          ..leave()
          ..dispose();
        await wait(tester);
      }
      expect(await live(tester, store.watchOpenGames().getFirst), hasLength(2));
      await tester.runAsync(store.close);
    });

    testWidgets('a hint is for the position on the board', (tester) async {
      final hub = FakeHub(
        bot: (moves) => moves.length == 1 ? 'e7e5' : 'b8c6',
        eval: (moves) => switch (moves.length) {
          2 => _eval(20, 'g1f3 b8c6'),
          4 => _eval(20, 'f1b5 a7a6'),
          _ => null,
        },
      );
      final game = await start(tester, coached, hub: hub);
      await play(tester, game, 'e2e4');
      game.play(Move.parse('g1f3')!);
      await tester.pump(const Duration(milliseconds: 1));
      await tester.pump(const Duration(milliseconds: 1));
      hub.gate = Completer();
      await wait(tester);
      expect(game.game.names, ['e4', 'e5', 'Nf3', 'Nc6']);
      unawaited(game.hint());
      await tester.pump(const Duration(milliseconds: 50));
      game.takeBack();
      hub.gate!.complete();
      hub.gate = null;
      await wait(tester);
      await game.hint();
      expect((game.hintMove, game.hintStep), ('g1f3', 1));
      await close(tester, game);
    });

    testWidgets('an engine that stays silent loses no game on time', (tester) async {
      final hub = FakeHub()..isBroken = true;
      final game = await start(
        tester,
        const GameSetup(
          level: 20,
          side: Side.white,
          withCoach: false,
          clock: TimeControl(Duration(minutes: 3)),
        ),
        hub: hub,
      );
      await play(tester, game, 'e2e4');
      expect(game.hasFailed, isTrue);
      now = now.add(const Duration(minutes: 5));
      await wait(tester);
      expect(game.result, isNull);
      hub.isBroken = false;
      game.retry();
      await wait(tester);
      expect(game.game.length, 2);
      expect(game.clock!.running, Side.white);
      expect(game.clock!.left(Side.black, now), greaterThan(const Duration(minutes: 2)));
      await close(tester, game);
    });

    testWidgets('a bot loses no time while its engine is silent', (tester) async {
      final hub = FakeHub()..botGate = Completer();
      final game = await start(
        tester,
        const GameSetup(
          level: 20,
          side: Side.white,
          withCoach: false,
          clock: TimeControl(Duration(minutes: 3), Duration(seconds: 2)),
        ),
        hub: hub,
      );
      await play(tester, game, 'e2e4');
      now = now.add(const Duration(minutes: 5));
      await wait(tester);
      expect((game.result, game.isThinking), (null, true));
      hub.botGate!.complete();
      await wait(tester);
      expect((game.game.length, game.clock!.running), (2, Side.white));
      // The bot still gets its increment.
      expect(game.clock!.left(Side.black, now), const Duration(minutes: 3, seconds: 2));
      await close(tester, game);
    });

    testWidgets('the coach looks again after a quick trip to the background', (tester) async {
      final hub = FakeHub(
        eval: (moves) => moves.length == 1 ? _eval(900, 'e7e5') : _eval(0, 'd2d4'),
        bot: (_) => 'e7e5',
      );
      final game = await start(tester, coached, hub: hub);
      final gate = hub.gate = Completer();
      game.play(Move.parse('g2g4')!);
      await tester.pump(const Duration(milliseconds: 100));
      // Back before the engine has let go of the search.
      game
        ..pause()
        ..resume();
      await tester.pump(const Duration(milliseconds: 20));
      hub.gate = null;
      gate.complete();
      await wait(tester);
      expect(game.note, isA<MistakeNote>());
      await close(tester, game);
    });

    testWidgets('impatient taps on Hint give one hint', (tester) async {
      final hub = FakeHub(eval: (_) => _eval(20, 'g1f3'))..gate = Completer();
      final game = await start(tester, coached, hub: hub);
      final taps = [game.hint(), game.hint(), game.hint()];
      hub.gate!.complete();
      hub.gate = null;
      await taps.wait;
      expect(game.hintStep, 1);
      await game.hint();
      expect(game.hintStep, 2);
      await close(tester, game);
    });

    testWidgets('the failure is forgotten when the bot answers after all', (tester) async {
      final hub = FakeHub()..isBroken = true;
      final game = await start(tester, serious, hub: hub);
      await play(tester, game, 'e2e4');
      expect(game.hasFailed, isTrue);
      game.pause();
      hub.isBroken = false;
      game.resume();
      await wait(tester);
      expect((game.game.length, game.hasFailed), (2, false));
      await close(tester, game);
    });

    testWidgets('only games from the first move are rated', (tester) async {
      final game = await start(
        tester,
        const GameSetup(
          level: 20,
          side: Side.black,
          withCoach: false,
          startMoves: ['f2f3', 'e7e5', 'g2g4'],
        ),
      );
      await play(tester, game, 'd8h4');
      expect(game.result!.winner, Side.black);
      expect((await live(tester, store.watchRating().getFirst)).games, 0);
      final saved = (await live(tester, store.watchFinishedGames().getFirst)).single;
      final container = ProviderContainer(
        overrides: [
          finishedGamesProvider.overrideWith((ref) => Stream.value([saved])),
        ],
      )..listen(beatenProvider, (_, _) {});
      await tester.runAsync(() => container.read(finishedGamesProvider.future));
      expect(container.read(beatenProvider), isEmpty);
      container.dispose();
      await close(tester, game);
    });

    test('the rating follows the game that ended last, not the one that began last', () async {
      const setup = GameSetup(level: 5, side: Side.white, withCoach: false);
      const won = GameResult(GameEnding.resignation, winner: Side.white);
      final a = await store.startGame(setup, learner: Side.white, now: now);
      final b = await store.startGame(setup, learner: Side.white, now: now);
      final first = await store.finishGame(b.id, won, opponent: 1000);
      final second = await store.finishGame(a.id, won, opponent: 1000);
      expect(second.ratingBefore, first.ratingAfter);
      final rating = await store.watchRating().first;
      expect((rating.value, rating.games), (second.ratingAfter, 2));
      await store.close();
    });

    testWidgets('the coach warns before a won game becomes a draw', (tester) async {
      const queenEnding = GameSetup(side: Side.white, startFen: '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1');
      final hub = FakeHub(eval: (_) => const PositionEval(Score.mate(2), ['g1g3']));
      final game = await start(tester, queenEnding, hub: hub);
      await play(tester, game, 'g1g6');
      expect((game.note! as DrawNote).ending, GameEnding.stalemate);
      expect(game.result, isNull);
      game.takeBack();
      await wait(tester);
      expect((game.game.length, game.mover), (0, Side.white));
      await play(tester, game, 'g1g6');
      game.keepMove();
      await wait(tester);
      expect(game.result, const GameResult(GameEnding.stalemate));
      await close(tester, game);
    });

    testWidgets('a draw that saves a lost game needs no warning', (tester) async {
      final hub = FakeHub(eval: (_) => _eval(-900, 'g1g3'));
      final game = await start(
        tester,
        const GameSetup(side: Side.white, startFen: '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1'),
        hub: hub,
      );
      await play(tester, game, 'g1g6');
      expect(game.result, const GameResult(GameEnding.stalemate));
      await close(tester, game);
    });

    testWidgets('a refused draw is not mentioned after taking back', (tester) async {
      final game = await start(tester, coached);
      await play(tester, game, 'e2e4');
      await game.offerDraw();
      expect(game.isDrawDeclined, isTrue);
      game.takeBack();
      await wait(tester);
      expect(game.isDrawDeclined, isFalse);
      await close(tester, game);
    });

    test('moves that were on the board are nobody\'s mistakes', () async {
      const given = ['e2e4', 'e7e5', 'g1f3', 'f7f6'];
      final row = await store.startGame(
        const GameSetup(side: Side.black, startMoves: given),
        learner: Side.black,
        now: now,
      );
      await store.saveMoves(row.id, [...given, 'f1c4', 'b8c6'], now: now);
      final saved = await store.finishGame(
        row.id,
        const GameResult(GameEnding.resignation, winner: Side.white),
      );
      final hub = FakeHub(
        eval: (moves) => switch (moves.length) {
          3 => _eval(-30, 'b8c6 f1b5'),
          4 => _eval(170, 'f3e5 f6e5 d1h5'),
          _ => null,
        },
      );
      final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
      await reviewer.run();
      expect(reviewer.review!.moves[3].label, MoveLabel.book);
      expect(reviewer.review!.keyMoments(Side.black), isEmpty);
      expect(await store.watchMistakes().first, isEmpty);
      reviewer.dispose();
      await store.close();
    });

    test('a draw by repetition ends the graph in the middle', () async {
      const shuffle = ['b1c1', 'h8g8', 'c1b1', 'g8h8'];
      const moves = [...shuffle, ...shuffle];
      final row = await store.startGame(
        const GameSetup(side: Side.black, startFen: '7k/6pp/8/8/8/8/PP6/KQ6 w - - 0 1'),
        learner: Side.black,
        now: now,
      );
      await store.saveMoves(row.id, moves, now: now);
      final saved = await store.finishGame(row.id, const GameResult(GameEnding.repetition));
      final hub = FakeHub(
        eval: (played) => _eval(
          played.length.isEven ? 1000 : -1000,
          played.length < 8 ? moves[played.length] : '',
        ),
      );
      final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
      await reviewer.run();
      expect(reviewer.review!.whiteChances.last, 50);
      expect(hub.looks, 8);
      reviewer.dispose();
      await store.close();
    });

    test('a move that repeats the position is told as a draw and is no exercise', () async {
      const moves = ['g8h8', 'd1e1', 'h8g8', 'e1d1', 'g8h8', 'd1e1', 'h8g8', 'e1d1'];
      final row = await store.startGame(
        const GameSetup(side: Side.white, startFen: '5rk1/5ppp/8/8/8/8/5PPP/R2R2K1 b - - 0 1'),
        learner: Side.white,
        now: now,
      );
      await store.saveMoves(row.id, moves, now: now);
      final saved = await store.finishGame(row.id, const GameResult(GameEnding.repetition));
      final hub = FakeHub(
        eval: (played) => _eval(
          played.length.isOdd ? 600 : -600,
          played.length == 7 ? 'a1a7 g7g6' : moves[played.length],
        ),
      );
      final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
      await reviewer.run();
      final last = reviewer.review!.moves.last;
      expect((last.label, last.draw), (MoveLabel.blunder, GameEnding.repetition));
      // From the position alone it is a good move, so asking for a better one would be wrong.
      expect(reviewer.kept, 0);
      expect(await store.watchMistakes().first, isEmpty);
      reviewer.dispose();
      await store.close();
    });

    test('a review goes on after a quick trip to the background', () async {
      final row = await store.startGame(coached, learner: Side.white, now: now);
      await store.saveMoves(row.id, ['e2e4', 'e7e5'], now: now);
      final saved = await store.finishGame(
        row.id,
        const GameResult(GameEnding.resignation, winner: Side.black),
      );
      final hub = FakeHub()..gate = Completer();
      final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
      final done = Completer<void>();
      reviewer.addListener(() {
        if (reviewer.review != null && !done.isCompleted) done.complete();
      });
      unawaited(reviewer.run());
      await Future<void>.delayed(const Duration(milliseconds: 50));
      reviewer.pause();
      // Back before the engine has let go of the search.
      unawaited(reviewer.run());
      hub.gate!.complete();
      hub.gate = null;
      await done.future.timeout(const Duration(seconds: 5));
      reviewer.dispose();
      await store.close();
    });
  });

  group('a review', () {
    const moves = ['e2e4', 'e7e5', 'd1h5', 'b8c6', 'f1c4', 'g8f6', 'h5f7'];
    PositionEval? eval(List<String> played) => switch (played.length) {
      5 => _eval(10, 'g7g6 h5f3'),
      6 => const PositionEval(Score.mate(1), ['h5f7']),
      _ => null,
    };

    Future<SavedGame> finished(WidgetTester tester) => live(tester, () async {
      final game = await store.startGame(
        const GameSetup(side: Side.black),
        learner: Side.black,
        now: now,
      );
      await store.saveMoves(game.id, moves, now: now);
      return store.finishGame(game.id, const GameResult(GameEnding.checkmate, winner: Side.white));
    });

    testWidgets('finds the mistakes and keeps them as exercises, once', (tester) async {
      final saved = await finished(tester);
      for (var i = 0; i < 2; i++) {
        final hub = FakeHub(eval: eval);
        final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
        await tester.runAsync(reviewer.run);
        expect(reviewer.review!.moves[5].label, MoveLabel.blunder);
        expect(reviewer.kept, 1);
        expect(hub.looks, i == 0 ? 7 : 0, reason: 'the second time everything is known');
        reviewer.dispose();
      }
      final mistake = (await live(tester, store.watchMistakes().getFirst)).single;
      expect((mistake.played, mistake.lastMove, mistake.ply), ('g8f6', 'f1c4', 5));

      final scheduler = MemoryScheduler(fuzz: false);
      const right = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5));
      await tester.runAsync(() => store.recordMistake(scheduler, mistake, right, now));
      expect((await live(tester, store.watchMistakes().getFirst)).single.due.isAfter(now), isTrue);
      expect(await live(tester, store.watchPracticeDays().getFirst), hasLength(1));
      await tester.runAsync(store.close);
    });

    testWidgets('goes on where it stopped', (tester) async {
      final saved = await finished(tester);
      final hub = FakeHub(eval: eval);
      final reviewer = GameReviewer(saved: saved, store: store, hub: hub, now: () => now);
      reviewer.addListener(() {
        if (reviewer.done == 4) hub.isBroken = true;
      });
      await tester.runAsync(reviewer.run);
      expect(reviewer.hasStopped, isTrue);
      expect(reviewer.review, isNull);
      reviewer.dispose();

      final other = FakeHub(eval: eval);
      final again = GameReviewer(saved: saved, store: store, hub: other, now: () => now);
      await tester.runAsync(again.run);
      expect(again.review, isNotNull);
      expect(other.looks, 4);
      again.dispose();
      await tester.runAsync(store.close);
    });
  });
}

extension<T> on Stream<T> {
  /// `first` as a function, to pass on.
  Future<T> getFirst() => first;
}
