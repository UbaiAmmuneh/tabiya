import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/engine/move_judge.dart';
import 'package:tabiya/learn/puzzle_controller.dart';
import 'package:tabiya/learn/step_runner.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'learn_support.dart';
import 'support.dart';

Move move(String uci) => Move.parse(uci)!;

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();
  late final ContentDatabase content;
  setUpAll(
    () => content = ContentDatabase(sqlite3.open('assets/content.db', mode: OpenMode.readOnly)),
  );
  tearDownAll(() => content.close());

  final solved = <PuzzleController>[];
  LessonTools tools({FakeHub? hub, MoveJudge? judge}) => LessonTools(
    hub: hub ?? FakeHub(),
    judge: judge,
    pause: Duration.zero,
    random: Random(1),
    puzzles: (step) async => content.puzzles(
      rating: (step.lowest + step.highest) ~/ 2,
      theme: step.theme,
      count: step.count,
    ),
    onPuzzle: solved.add,
  );
  T run<T extends StepRunner>(LessonStep step, {FakeHub? hub, MoveJudge? judge}) {
    final runner = StepRunner.of(step, tools(hub: hub, judge: judge))..start();
    addTearDown(runner.dispose);
    return runner as T;
  }

  Future<void> wait() async {
    for (var i = 0; i < 6; i++) {
      await Future<void>.delayed(Duration.zero);
    }
  }

  test('every step of every lesson can be finished without a mistake', () async {
    var steps = 0;
    for (final lesson in allLessons.expand((g) => g.lessons)) {
      for (final (i, step) in lesson.steps.indexed) {
        if (step is PlayStep) continue; // Needs an engine that defends, so it is tested on devices.
        final runner = run<StepRunner>(step);
        switch (runner) {
          case TapRunner():
            (step as TapStep).squares.squares.forEach(runner.tap);
          case DoRunner():
            runner.play(move((step as DoStep).accepted.last));
          case FindRunner():
            for (var n = 0; n < (step as FindStep).line.length; n += 2) {
              runner.play(move(step.line[n]));
              await wait();
            }
          case ChooseRunner():
            runner.choose(runner.options.firstWhere((o) => o.isRight));
          case CollectRunner():
            var from = (step as CollectStep).piece;
            for (final to in wayToStars(step)) {
              runner.play(NormalMove(from: from, to: to));
              from = to;
            }
            expect(runner.isShortest, isTrue, reason: lesson.id);
          case PuzzlesRunner():
            await wait();
            for (final puzzle in runner.puzzles) {
              await wait();
              for (var n = 1; n < puzzle.moves.length; n += 2) {
                runner.play(move(puzzle.moves[n]));
                await wait();
              }
            }
          case _:
            break;
        }
        expect(runner.isDone, isTrue, reason: '${lesson.id} step ${i + 1}');
        expect(runner.mistakes, 0, reason: '${lesson.id} step ${i + 1}');
        steps++;
      }
    }
    expect(steps, greaterThan(115));
    expect(solved, isNotEmpty);
    expect(solved.every((p) => p.isClean), isTrue);
  });

  test('every other move of a do step is refused, and the board stays as it was', () async {
    for (final lesson in allLessons.expand((g) => g.lessons)) {
      for (final step in lesson.steps.whereType<DoStep>()) {
        final position = step.position!;
        for (final other in legalMovesOf(position)) {
          final uci = position.normalizeMove(other).uci;
          if (step.accepted.contains(uci)) continue;
          final runner = run<DoRunner>(step)..play(other);
          expect(runner.isDone, isFalse, reason: '${lesson.id} $uci');
          expect(runner.note!.kind, NoteKind.wrong);
          expect(runner.position.fen, position.fen);
        }
      }
    }
  });

  group('finding a move', () {
    const mate = FindStep(
      fen: '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1',
      ask: 'Mate.',
      done: 'Done.',
      line: ['g1g7'],
      wrong: {'g1g6': 'Stalemate.'},
    );
    const fork = FindStep(
      fen: 'r3k3/8/8/1N6/8/8/8/4K3 w - - 0 1',
      ask: 'Win a rook.',
      done: 'Done.',
      line: ['b5c7', 'e8d8', 'c7a8'],
    );

    test('the reason of the lesson comes first, without asking the engine', () async {
      final runner = run<FindRunner>(mate, judge: const FakeJudge({'g1g6': Judgement(loss: 900)}));
      runner.play(move('g1g6'));
      await wait();
      expect(runner.note!.text, 'Stalemate.');
      expect(runner.note!.judgement, isNull);
      expect(runner.mistakes, 1);
    });

    test('in a mate lesson a slower win is not good enough', () async {
      final runner = run<FindRunner>(mate, judge: const FakeJudge({'g1a7': Judgement(loss: 0)}));
      runner.play(move('g1a7'));
      await wait();
      expect(runner.isDone, isFalse);
      expect(runner.note!.kind, NoteKind.wrong);
    });

    test('elsewhere a move the engine finds as good is accepted', () async {
      final runner = run<FindRunner>(fork, judge: const FakeJudge({'b5d6': Judgement(loss: 10)}));
      runner.play(move('b5d6'));
      await wait();
      expect(runner.isDone, isTrue);
      expect(runner.note!.kind, NoteKind.alsoGood);
      expect(runner.mistakes, 0);
    });

    test('a move the engine did not answer in time does not count', () async {
      final runner = run<FindRunner>(fork, judge: const FakeJudge({}))..play(move('b5d6'));
      await wait();
      expect((runner.note!.kind, runner.note!.played), (NoteKind.unchecked, 'Nd6+'));
      expect((runner.mistakes, runner.isAsking), (0, true));
      expect(runner.position.fen, fork.fen);
    });

    test('a bad move is answered on the board and taken back', () async {
      final runner = run<FindRunner>(
        fork,
        judge: FakeJudge({'b5a3': Judgement(loss: 500, reply: move('a8a3'), replySan: 'Rxa3')}),
      );
      runner.play(move('b5a3'));
      await wait();
      expect(runner.note!.judgement!.replySan, 'Rxa3');
      expect(runner.position.fen, fork.fen);
      expect(runner.isAsking, isTrue);
      runner.play(move('b5c7'));
      await wait();
      expect(runner.position.board.kingOf(Side.black), Square.d8);
      runner.play(move('c7a8'));
      expect(runner.isDone, isTrue);
    });

    test('hints show the piece, then the move, and count as one mistake', () {
      final runner = run<FindRunner>(fork)
        ..hint()
        ..hint();
      expect(runner.pointer.$2, move('b5c7'));
      expect(runner.canHint, isFalse);
      expect(runner.mistakes, 1);
    });
  });

  test('a wrong answer can be followed by the right one', () {
    final step = allLessons.first.lessons
        .expand((l) => l.steps)
        .whereType<ChooseStep>()
        .firstWhere((s) => s.options.length == 3);
    final runner = run<ChooseRunner>(step);
    final wrong = runner.options.firstWhere((o) => !o.isRight);
    runner
      ..choose(wrong)
      ..choose(wrong);
    expect((runner.isDone, runner.mistakes, runner.note!.text), (false, 1, wrong.whyNot));
    runner.choose(runner.options.firstWhere((o) => o.isRight));
    expect(runner.isDone, isTrue);
  });

  group('playing an ending', () {
    const win = PlayStep(
      fen: '7k/8/5K2/8/8/8/8/6Q1 w - - 0 1',
      ask: 'Win.',
      done: 'Done.',
      goal: PlayGoal.win,
    );
    // After each number of half-moves the runner starts a search from the position itself, so the
    // answers depend on the position and not on the moves.
    FakeHub hub(Map<String, PositionEval> byFen) => _FenHub(byFen);

    test('mate ends it', () async {
      final runner = run<PlayRunner>(win, hub: hub(const {}))..play(move('g1g7'));
      await wait();
      expect(runner.isDone, isTrue);
      expect(runner.moves, 1);
    });

    test('stalemate is taken back and explained', () async {
      final runner = run<PlayRunner>(win, hub: hub(const {}))..play(move('g1g6'));
      await wait();
      expect(runner.isDone, isFalse);
      expect(runner.note!.slip!.isStalemate, isTrue);
      expect(runner.position.fen, win.fen);
      expect(runner.moves, 0);
    });

    test('a move that gives the win away is taken back, with the answer to it', () async {
      final position = win.position!;
      final after = position.play(move('g1g2'));
      final runner = run<PlayRunner>(
        win,
        hub: hub({
          win.fen!: const PositionEval(Score.mate(1), ['g1g7']),
          after.fen: const PositionEval(Score.centipawns(0), ['h8h7']),
        }),
      );
      await wait();
      runner.play(move('g1g2'));
      await wait();
      expect(runner.note!.slip!.reply, 'Kh7');
      expect(runner.position.fen, win.fen);
      expect(runner.isAsking, isTrue);
    });

    test('a move that keeps the win is answered, and the game goes on', () async {
      final after = win.position!.play(move('g1g2'));
      final runner = run<PlayRunner>(
        win,
        hub: hub({
          after.fen: const PositionEval(Score.mate(-2), ['h8h7']),
        }),
      )..play(move('g1g2'));
      await wait();
      expect(runner.note, isNull);
      expect(runner.position.board.kingOf(Side.black), Square.h7);
      expect((runner.moves, runner.isAsking), (1, true));
    });

    test('a quick first move that gives a win away is noticed too', () async {
      // With five pieces there is no table, so only the drop from the first position shows it.
      const step = PlayStep(
        fen: '7k/8/5K2/8/8/p7/P7/6Q1 w - - 0 1',
        ask: 'Win.',
        done: 'Done.',
        goal: PlayGoal.win,
      );
      final after = step.position!.play(move('g1g2'));
      final slow = hub({
        step.fen!: const PositionEval(Score.centipawns(900), ['g1g7']),
        after.fen: const PositionEval(Score.centipawns(0), ['h8h7']),
      });
      final runner = run<PlayRunner>(step, hub: slow)..play(move('g1g2'));
      await wait();
      expect(runner.note!.slip!.reply, 'Kh7');
      expect(runner.position.fen, step.fen);
    });

    test('a silent engine does not hold up the lesson', () async {
      final broken = hub(const {})..isBroken = true;
      final runner = run<PlayRunner>(win, hub: broken);
      await wait();
      expect(runner.isBroken, isTrue);
      broken.isBroken = false;
      runner.retry();
      await wait();
      expect(runner.isBroken, isFalse);
    });

    test('a move the engine did not answer is made again after the app returns', () async {
      final after = win.position!.play(move('g1g2'));
      final closing = hub({
        after.fen: const PositionEval(Score.mate(-2), ['h8h7']),
      });
      final runner = run<PlayRunner>(win, hub: closing);
      await wait();
      closing.isBroken = true;
      runner.play(move('g1g2'));
      await wait();
      expect((runner.isBroken, runner.moves, runner.position.fen), (true, 0, win.fen));
      closing.isBroken = false;
      runner.retry();
      await wait();
      expect((runner.isBroken, runner.moves, runner.isAsking), (false, 1, true));
      expect(runner.position.board.kingOf(Side.black), Square.h7);
    });
  });
}

class _FenHub extends FakeHub {
  _FenHub(this.byFen);

  final Map<String, PositionEval> byFen;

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
    if (isBroken) throw const EngineFailure('broken');
    final known = byFen[startFen];
    if (known == null) return super.analyse(startFen: startFen, moves: moves);
    return SearchResult(
      bestMove: known.line.first,
      lines: [EngineLine(rank: 1, depth: 1, score: known.score!, moves: known.line)],
    );
  }
}
