import 'dart:convert' show jsonDecode;

import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/data/providers.dart';
import 'package:tabiya/main.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../test/support.dart' show answerFirstRun, emptyDatabase, tapMove, tapText;

/// Plays with the real engines and the real database: a game with the coach, its review, the
/// mistakes in it, and a serious game that is left and carried on.
///
/// Prints `SHOT name` and waits when a screen is worth a picture. The scripts in `tools` take it.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('play with the coach, review it, solve the mistake, carry on a game', (tester) async {
    final database = AppDatabase(courses: () async => const []);
    await emptyDatabase(database);
    await answerFirstRun(database);

    Future<ProviderContainer> open() async {
      await tester.pumpWidget(
        ProviderScope(
          key: UniqueKey(),
          overrides: [databaseProvider.overrideWithValue(database)],
          child: const TabiyaApp(),
        ),
      );
      return ProviderScope.containerOf(tester.element(find.byType(TabiyaApp)));
    }

    Future<void> waitFor(Finder finder, {int seconds = 20}) async {
      final watch = Stopwatch()..start();
      while (finder.evaluate().isEmpty) {
        if (watch.elapsed.inSeconds >= seconds) fail('never appeared: $finder');
        await tester.pump(const Duration(milliseconds: 100));
      }
    }

    Future<void> shot(String name) async {
      await tester.pump(const Duration(milliseconds: 600));
      debugPrint('SHOT $name');
      await tester.pump(const Duration(milliseconds: 1500));
    }

    Future<void> tap(String text) async {
      await waitFor(find.text(text));
      await tapText(tester, text);
      await tester.pump(const Duration(milliseconds: 500));
    }

    var container = await open();
    await waitFor(find.text('Start with one line'));
    Future<EngineLine> look(List<String> moves) async =>
        (await container
                .read(engineHubProvider)
                .analyse(moves: moves, limit: const SearchLimit(depth: 8)))
            .lines
            .first;
    Future<List<String>> moves() async {
      final open = await database.watchOpenGames().first;
      if (open.isNotEmpty) return open.first.moves.split(' ');
      final last = (await database.select(database.games).get()).last;
      fail('the game ended by ${last.ending} after ${last.moves}');
    }

    /// Plays a move and waits until it is the learner's turn again.
    Future<void> play(String uci) async {
      final before = (await moves()).length;
      await tapMove(tester, uci);
      await tester.pump(const Duration(milliseconds: 200));
      final watch = Stopwatch()..start();
      while ((await moves()).length < before + 2 || find.text('Your move').evaluate().isEmpty) {
        if (watch.elapsed.inSeconds > 20) {
          final words = tester.widgetList<Text>(find.byType(Text)).map((text) => text.data);
          fail('the bot did not answer $uci after ${(await moves()).join(' ')}. On screen: $words');
        }
        // After some replies of the bot, 1...d5 for one, the queen move is a mistake and the coach says so.
        if (find.text('Play it anyway').evaluate().isNotEmpty) {
          debugPrint('PLAY the coach warned about $uci');
          await tap('Play it anyway');
        }
        await tester.pump(const Duration(milliseconds: 100));
      }
      debugPrint('PLAY $uci and the answer: ${watch.elapsedMilliseconds} ms');
      await tester.pump(const Duration(milliseconds: 300));
    }

    /// The move the opponent likes best, or least, with its worth to them. Moves that end the game
    /// are left out: a weak bot can walk into mate on move three, and the test has to go on. With [from]
    /// only the piece on that square is asked.
    Future<(String, int)> pick({required bool forOpponent, String? from}) async {
      final played = await moves();
      final position = ChessGame(moves: played).position;
      (String, int)? picked;
      for (final MapEntry(key: start, value: targets) in position.legalMoves.entries) {
        if (from != null && start.name != from) continue;
        for (final to in targets.squares) {
          final uci = '${start.name}${to.name}';
          final move = Move.parse(uci)!;
          if (!position.isLegal(move) || position.play(move).isGameOver) continue;
          final value = (await look([...played, uci])).score.value;
          final isBetter = picked == null || (value > picked.$2) == forOpponent;
          if (isBetter) picked = (uci, value);
        }
      }
      return picked!;
    }

    Future<void> playBest() async {
      final played = await moves();
      final position = ChessGame(moves: played).position;
      final best = (await look(played)).moves.first;
      final ends = position.play(position.normalizeMove(Move.parse(best)!)).isGameOver;
      await play(ends ? (await pick(forOpponent: false)).$1 : best);
    }

    await tap('Play');
    await waitFor(find.text('Level 3'));
    await shot('p1-play');
    await tap('White');
    await tap('Start the game');
    await waitFor(find.text('Your move'));
    await tapMove(tester, 'e2e4');
    await waitFor(find.textContaining('Black played'));
    await waitFor(find.text('Your move'));

    // What Black plays is up to the bot, so the test brings the queen out and waits for a chance to lose
    // her. With quiet moves the bot can fall so far behind that no move is a mistake any more.
    await play((await pick(forOpponent: false, from: 'd1')).$1);
    var worst = await pick(forOpponent: true);
    for (var i = 0; i < 8 && worst.$2 < 600; i++) {
      await playBest();
      worst = await pick(forOpponent: true);
    }
    if (worst.$2 < 600) fail('no queen to lose after ${(await moves()).join(' ')}');
    debugPrint('PLAY blunder ${worst.$1}, worth ${worst.$2} to Black');
    final count = (await moves()).length;
    await tapMove(tester, worst.$1);
    await waitFor(find.text('Take it back'));
    await shot('p2-warning');
    await tap('Take it back');
    await waitFor(find.text('Your move'));
    expect(await moves(), hasLength(count));
    for (var step = 1; step <= 3; step++) {
      await tap('Hint');
      await tester.pump(const Duration(seconds: 1));
    }
    await waitFor(find.text('Play the marked move.'));
    await shot('p3-hint');

    // Now for real, and away from the app while the bot thinks.
    await tapMove(tester, worst.$1);
    await waitFor(find.text('Take it back'));
    await tap('Play it anyway');
    for (final state in const [
      AppLifecycleState.inactive,
      AppLifecycleState.hidden,
      AppLifecycleState.paused,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await Future<void>.delayed(const Duration(seconds: 2));
    for (final state in const [
      AppLifecycleState.hidden,
      AppLifecycleState.inactive,
      AppLifecycleState.resumed,
    ]) {
      tester.binding.handleAppLifecycleStateChanged(state);
    }
    await waitFor(find.text('Your move'));
    expect(await moves(), hasLength(count + 2));
    for (var i = 0; i < 6; i++) {
      await playBest();
    }

    final played = await moves();
    await tester.tap(find.byTooltip('More'));
    await tester.pump(const Duration(milliseconds: 500));
    await tap('Resign');
    await tap('Resign');
    await waitFor(find.text('You lost'));
    await tap('Review the game');
    final reviewing = Stopwatch()..start();
    await waitFor(find.text('Key moments'), seconds: 90);
    debugPrint('REVIEW ${played.length + 1} positions: ${reviewing.elapsedMilliseconds} ms');
    await shot('p4-review');
    final mistakes = await database.watchMistakes().first;
    expect(mistakes.map((m) => m.played), contains(worst.$1));

    await tap('Solve them');
    await waitFor(find.text('What do you play?'));
    await shot('p5-mistake');
    // Whichever mistake comes first, its best move is the answer.
    final due = (await database.dueMistakes(DateTime.now())).first;
    final before = PositionEval.fromJson(jsonDecode(due.before) as List<dynamic>);
    await tapMove(tester, before.line.first);
    await waitFor(find.textContaining('Right: '));
    await shot('p6-solved');
    await tester.tap(find.byTooltip('Close'));
    await tester.pump(const Duration(seconds: 1));
    await tester.tap(find.byTooltip('Close'));
    await tester.pump(const Duration(seconds: 1));

    // A serious game with a clock, against a level that thinks. The app is closed in the middle.
    await tap('Serious');
    await tap('3 min + 2 s');
    await tap('Start the game');
    await waitFor(find.text('Your move'));
    await tapMove(tester, 'd2d4');
    await waitFor(find.textContaining('Black played'));
    await waitFor(find.text('Your move'));
    expect(find.text('Hint'), findsNothing);
    await shot('p7-serious');
    final left = await moves();
    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    container = await open();
    await tap('Play');
    await tap('Move 2');
    await waitFor(find.text('Your move'));
    expect(await moves(), left);
    await playBest();
    expect(tester.widget<Chessboard>(find.byType(Chessboard)).orientation, Side.white);

    await tester.pumpWidget(const SizedBox());
    await tester.pump(const Duration(seconds: 1));
    await database.close();
  }, timeout: const Timeout(Duration(minutes: 5)));
}
