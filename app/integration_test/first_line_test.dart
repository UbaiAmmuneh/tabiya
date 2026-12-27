import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Chess;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Uses the real app the way a new learner does: learns a line, then reviews it days later.
///
/// Prints `SHOT name` and waits when a screen is worth a picture. The scripts in `tools` take it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('learn the first line, then review it', (tester) async {
    final database = AppDatabase(courses: () async => const []);
    await database.delete(database.cards).go();
    await database.delete(database.reviews).go();
    await database.delete(database.learnedChapters).go();
    var now = DateTime.now();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          databaseProvider.overrideWithValue(database),
          clockProvider.overrideWithValue(() => now),
          schedulerProvider.overrideWithValue(MemoryScheduler(fuzz: false)),
        ],
        child: const TabiyaApp(),
      ),
    );

    Future<void> waitFor(Finder finder) async {
      for (var i = 0; i < 150; i++) {
        if (finder.evaluate().isNotEmpty) return;
        await tester.pump(const Duration(milliseconds: 100));
      }
      fail('never appeared: $finder');
    }

    Future<void> shot(String name) async {
      await tester.pump(const Duration(milliseconds: 600));
      debugPrint('SHOT $name');
      // Real waiting, while the script outside takes the picture.
      await tester.pump(const Duration(milliseconds: 1500));
    }

    /// Waits for the learner's turn, then taps the move on the board.
    Future<void> play(String uci) async {
      final board = find.byType(Chessboard);
      for (var i = 0; i < 100; i++) {
        final controller = tester.widget<Chessboard>(board).controller;
        if (controller.game.playerSide != PlayerSide.none) break;
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(milliseconds: 300));
      final area = tester.getRect(board);
      final square = area.width / 8;
      Offset at(String name) => Offset(
        area.left + (name.codeUnitAt(0) - 97 + 0.5) * square,
        area.top + (8 - int.parse(name[1]) + 0.5) * square,
      );
      await tester.tapAt(at(uci.substring(0, 2)));
      await tester.pump(const Duration(milliseconds: 100));
      await tester.tapAt(at(uci.substring(2, 4)));
      await tester.pump(const Duration(milliseconds: 100));
    }

    const moves = ['e2e4', 'g1f3', 'f1c4', 'c2c3', 'd2d3'];
    await waitFor(find.text('Start with one line'));
    await shot('1-first-day');
    await tester.tap(find.text('Learn this line'));
    await waitFor(find.text('The idea'));
    await shot('2-idea');
    await tester.tap(find.text('Start'));
    await play(moves[0]);
    await play(moves[1]);
    await waitFor(find.text('Play 3. Bc4'));
    await shot('3-shown');
    for (final move in moves.skip(2)) {
      await play(move);
    }
    await play(moves[0]);
    await play(moves[1]);
    await waitFor(find.text('Where does the marked piece go?'));
    await shot('4-marked-piece');
    for (final move in moves.skip(2)) {
      await play(move);
    }
    for (final move in moves.take(3)) {
      await play(move);
    }
    await play('f3g5');
    await waitFor(find.text('Ng5 is a mistake here'));
    await shot('5-mistake');
    await play(moves[3]);
    await play(moves[4]);
    await waitFor(find.text('Finish'));
    await shot('6-done');
    await tester.tap(find.text('Finish'));
    await waitFor(find.text('Nothing to review right now'));

    // Three days later the app comes back to the front.
    now = now.add(const Duration(days: 3));
    ProviderScope.containerOf(tester.element(find.byType(HomeShell)))
        .read(nowProvider.notifier)
        .refresh();
    await waitFor(find.text('5 moves to review'));
    await shot('7-review-due');
    await tester.tap(find.text('Review now'));
    await waitFor(find.byType(Chessboard));
    for (final move in moves) {
      await play(move);
    }
    await waitFor(find.text('Continue'));
    await tester.tap(find.text('Continue'));
    await waitFor(find.text('Nothing to review right now'));

    // The finished review is still sliding away, and taps are ignored until it has gone.
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Openings'));
    await waitFor(find.text('1 of 5 lines learned'));
    await tester.tap(find.text('Italian Game').last);
    await waitFor(find.text('Learn the next line'));
    await shot('8-map');
    expect(await database.select(database.reviews).get(), hasLength(10));
    await database.close();
  });

  testWidgets('the bundled content opens and answers fast', (tester) async {
    final watch = Stopwatch()..start();
    final content = await ContentDatabase.open();
    debugPrint('CONTENT open: ${watch.elapsedMilliseconds} ms');
    final start = positionKey(Chess.initial);
    void timed(String name, void Function() work) {
      watch.reset();
      work();
      debugPrint('CONTENT $name: ${watch.elapsedMicroseconds / 1000} ms');
      expect(watch.elapsedMilliseconds, lessThan(100), reason: name);
    }

    timed('first moves', () => expect(content.stats(start).first.uci, 'e2e4'));
    timed('puzzles by rating', () => expect(content.puzzles(rating: 900), hasLength(10)));
    timed('puzzles by theme', () {
      final forks = content.puzzles(rating: 1300, theme: 'fork');
      expect(forks, hasLength(10));
      expect(forks.every((p) => (p.rating - 1300).abs() <= 100), isTrue);
    });
    content.close();
  });
}
