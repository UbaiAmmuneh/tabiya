import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/learn/learning_store.dart';
import 'package:tabiya/learn/puzzle_screen.dart';
import 'package:tabiya/learn/step_runner.dart';
import 'package:tabiya/learn/step_screen.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../test/support.dart' show emptyDatabase, tapMove, tapText;

/// Opens the app for the first time, finds the level, solves the puzzles of the day, and wins an
/// ending against the real engine. The database, the lessons and the puzzles are the real ones.
///
/// Prints `SHOT name` and waits when a screen is worth a picture. The scripts in `tools` take it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('first run, puzzles of the day, a won ending', (tester) async {
    final database = AppDatabase(courses: () async => const []);
    await emptyDatabase(database);
    await tester.pumpWidget(
      ProviderScope(
        overrides: [databaseProvider.overrideWithValue(database)],
        child: const TabiyaApp(),
      ),
    );
    final container = ProviderScope.containerOf(tester.element(find.byType(TabiyaApp)));

    Future<void> waitUntil(bool Function() isReady, String what, {int seconds = 20}) async {
      final watch = Stopwatch()..start();
      while (!isReady()) {
        if (watch.elapsed.inSeconds >= seconds) fail('never appeared: $what');
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> waitFor(Finder finder) => waitUntil(() => finder.evaluate().isNotEmpty, '$finder');

    Future<void> shot(String name) async {
      await tester.pump(const Duration(milliseconds: 600));
      debugPrint('SHOT $name');
      await tester.pump(const Duration(milliseconds: 1500));
    }

    /// Taps a text once it is there. With [isBelow] it may have to be scrolled to first.
    Future<void> tap(String text, {bool isBelow = false}) async {
      if (!isBelow) await waitFor(find.text(text));
      // Taps are ignored while a page is still sliding in.
      await tester.pump(const Duration(milliseconds: 500));
      await tapText(tester, text);
      await tester.pump(const Duration(milliseconds: 500));
    }

    /// Finds every move of the puzzle on screen.
    Future<void> solvePuzzle() async {
      await waitFor(find.byType(PuzzleBoard));
      final puzzle = tester.widget<PuzzleBoard>(find.byType(PuzzleBoard)).puzzle;
      for (var i = 1; i < puzzle.puzzle.moves.length; i += 2) {
        await waitUntil(() => puzzle.isAsking, 'a turn in ${puzzle.puzzle.code}');
        await tester.pump(const Duration(milliseconds: 300));
        await tapMove(tester, puzzle.puzzle.moves[i]);
      }
      await waitUntil(() => puzzle.isSolved, '${puzzle.puzzle.code} solved');
    }

    await waitFor(find.text('How much chess do you know?'));
    await shot('20-welcome');
    await tap('I know the rules');
    await tap('Play better');
    await tap('5 minutes');
    await waitFor(find.text('Italian Game'));
    await shot('21-openings');
    await tap('Learn these');
    await tap('Solve 12 puzzles');
    for (var i = 0; i < Placement.length; i++) {
      await waitFor(find.text('Puzzle ${i + 1} of ${Placement.length}'));
      if (i == 0) await shot('22-level');
      if (i.isEven) {
        await solvePuzzle();
      } else {
        await tap("I don't know");
      }
    }
    await waitFor(find.textContaining('Your puzzle rating is about'));
    await shot('23-level-found');
    await tap('Finish');
    await waitFor(find.text('Start with one lesson'));
    await shot('24-first-lesson');
    final placed = await database.puzzleRating();
    debugPrint('LEVEL ${placed.value.round()} after ${placed.solved} puzzles');
    expect(placed.solved, Placement.length);

    // An ending, with the moves of the engine that also defends it.
    await tap('Learn');
    await waitFor(find.text('The rules'));
    await tap('Endings', isBelow: true);
    await shot('25-endings');
    final ending = container
        .read(lessonsProvider)
        .requireValue
        .expand((g) => g.lessons)
        .firstWhere((l) => l.steps.any((s) => s is PlayStep));
    await tap(ending.title, isBelow: true);
    await waitFor(find.byType(StepBoard));
    final play = tester.widget<StepBoard>(find.byType(StepBoard)).runner as PlayRunner;
    final hub = container.read(engineHubProvider);
    final watch = Stopwatch()..start();
    for (var i = 0; i < 60 && !play.isDone; i++) {
      await waitUntil(() => play.isAsking || play.isDone, 'the learner to move', seconds: 30);
      if (play.isDone) break;
      final best = await hub.analyse(
        startFen: play.position.fen,
        limit: const SearchLimit(nodes: 200000),
      );
      await tapMove(tester, best.bestMove!);
      await tester.pump(const Duration(milliseconds: 200));
      expect(play.isBroken, isFalse);
      if (i == 2) await shot('26-ending');
    }
    expect(play.isDone, isTrue);
    debugPrint('ENDING ${ending.id}: ${play.moves} moves in ${watch.elapsed.inSeconds} s');
    await shot('27-ending-won');
    expect(await database.watchEndgames().first, hasLength(1));

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await database.close();
  }, timeout: const Timeout(Duration(minutes: 6)));
}
