import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart' show Chess, Side;
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/data/content_database.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya/openings/named_opening_screen.dart';
import 'package:tabiya/quiz/quiz_screen.dart';
import 'package:tabiya/ui/page_list.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../test/support.dart' show answer, answerFirstRun, emptyDatabase, tapMove;

/// Uses the real app the way a new learner does: learns a line, answers questions about it, reviews
/// it days later, and looks up an opening. The engine and the database are the real ones.
///
/// Prints `SHOT name` and waits when a screen is worth a picture. The scripts in `tools` take it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('learn the first line, then review it', (tester) async {
    final database = AppDatabase(courses: () async => const []);
    await emptyDatabase(database);
    await answerFirstRun(database);
    var now = DateTime.now();
    final sinceStart = Stopwatch()..start();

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

    Future<void> learnersTurn() async {
      final board = find.byType(Chessboard);
      for (var i = 0; i < 100; i++) {
        final controller = tester.widget<Chessboard>(board).controller;
        if (controller.game.playerSide != PlayerSide.none) break;
        await tester.pump(const Duration(milliseconds: 100));
      }
      await tester.pump(const Duration(milliseconds: 300));
    }

    /// Waits for the learner's turn, then taps the move on the board.
    Future<void> play(String uci) async {
      await learnersTurn();
      await tapMove(tester, uci);
      await tester.pump(const Duration(milliseconds: 100));
    }

    /// Answers every question right and closes the result.
    Future<void> takeQuiz({String? picture}) async {
      await waitFor(find.byType(QuizScreen));
      await tester.pump(const Duration(seconds: 1));
      final questions = tester.widget<QuizScreen>(find.byType(QuizScreen)).questions;
      for (final (i, question) in questions.indexed) {
        await waitFor(find.text('Question ${i + 1} of ${questions.length}'));
        if (picture != null) await shot('$picture-${i + 1}-${question.kind.name}');
        await answer(tester, question, nextTurn: learnersTurn);
        await waitFor(find.text('Right'));
        await tester.tap(find.text(i == questions.length - 1 ? 'See the result' : 'Next'));
        await tester.pump(const Duration(milliseconds: 300));
      }
      await waitFor(find.text('${questions.length} of ${questions.length} right'));
      await tester.tap(find.text('Finish'));
      await tester.pump(const Duration(seconds: 1));
    }

    const moves = ['e2e4', 'g1f3', 'f1c4', 'c2c3', 'd2d3'];
    await waitFor(find.text('Start with one line'));
    // Every course has been read by now. The target is under 2 seconds in a release build.
    debugPrint('START today: ${sinceStart.elapsedMilliseconds} ms');
    await shot('1-first-day');
    await tester.tap(find.text('Start'));
    await waitFor(find.text('The idea'));
    await tester.pump(const Duration(seconds: 1));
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
    // The course says nothing about this move, so the engine has to show what is wrong with it.
    await play('f3e5');
    await waitFor(find.textContaining('Nxe5 allows Nxe5'));
    await shot('5-engine');
    await play(moves[3]);
    await play(moves[4]);
    await waitFor(find.text('Finish'));
    await shot('6-done');
    await tester.tap(find.text('Finish'));
    await takeQuiz(picture: '6-quiz');
    await waitFor(find.text('Done for today'));

    // Three days later the app comes back to the front.
    now = now.add(const Duration(days: 3));
    ProviderScope.containerOf(tester.element(find.byType(HomeShell)))
        .read(nowProvider.notifier)
        .refresh();
    await waitFor(find.text('Review 5 moves'));
    await shot('7-review-due');
    await tester.tap(find.text('Start'));
    await waitFor(find.byType(Chessboard));
    for (final move in moves) {
      await play(move);
    }
    await waitFor(find.text('Continue'));
    await tester.tap(find.text('Continue'));

    // Next comes a new line, this time for Black. The session can be left here.
    await waitFor(find.text('The idea'));
    await tester.pump(const Duration(seconds: 1));
    expect(tester.widget<Chessboard>(find.byType(Chessboard)).orientation, Side.black);
    await shot('7-black');
    await tester.tap(find.byTooltip('Close'));
    await waitFor(find.text('Carry on'));

    // The lesson is still sliding away, and taps are ignored until it has gone.
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.text('Openings'));
    await waitFor(find.textContaining('1 of '));
    await tester.tap(find.text('Italian Game').last);
    await waitFor(find.text('Learn the next line'));
    await shot('8-map');
    // Moves missed only by the course count as wrong tries, not as extra answers.
    expect(await database.select(database.reviews).get(), hasLength(10));
    expect(await database.select(database.quizAnswers).get(), hasLength(3));

    await tester.pageBack();
    await tester.pump(const Duration(seconds: 1));
    await tester.enterText(find.byType(EditableText), 'najdorf');
    await waitFor(find.textContaining('Najdorf Variation'));
    await tester.tap(find.textContaining('Najdorf Variation').first);
    await waitFor(find.byType(NamedOpeningScreen));
    await tester.pump(const Duration(seconds: 1));
    // Under the large board of a tablet, the list has to be moved to get there.
    await tester.dragUntilVisible(
      find.text('What people play here'),
      find.byType(PageList).last,
      const Offset(0, -60),
    );
    await shot('9-named-opening');

    // The app must be gone first: closing waits for ever while a screen still watches the data.
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await database.close();
  }, timeout: const Timeout(Duration(minutes: 5)));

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
