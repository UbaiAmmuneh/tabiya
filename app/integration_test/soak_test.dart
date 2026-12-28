import 'dart:io' show ProcessInfo;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Plays game after game with every level, with the coach looking on, searches being cancelled and
/// the engines closed now and then, as when the app is left. Nothing may fail or pile up memory.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  testWidgets('the engines play many games in a row', (tester) async {
    const howLong = Duration(seconds: int.fromEnvironment('SOAK_SECONDS', defaultValue: 75));
    // The app from the test before may still be closing its engines, and there can be only one of each.
    await Future<void>.delayed(const Duration(seconds: 3));
    final hub = EngineHub();
    final watch = Stopwatch()..start();
    int megabytes() => ProcessInfo.currentRss ~/ (1024 * 1024);
    var games = 0, moves = 0, looks = 0, cancelled = 0;
    var slowest = Duration.zero;
    // Memory just after the engines were closed. In between it depends on which ones are open.
    final atRest = <int>[];
    while (watch.elapsed < howLong) {
      final white = botLevels[(games * 7) % 20], black = botLevels[(games * 11 + 3) % 20];
      final played = <String>[];
      while (played.length < 40 && watch.elapsed < howLong) {
        final game = ChessGame(moves: played);
        final bot = played.length.isEven ? white : black;
        final started = watch.elapsed;
        final move = await hub.botMove(bot, moves: played);
        final took = watch.elapsed - started;
        if (took > slowest) slowest = took;
        final position = game.position;
        expect(
          position.isLegal(position.normalizeMove(readMove(move!)!)),
          isTrue,
          reason: '$move by level ${bot.number} after $played',
        );
        played.add(move);
        moves++;
        // The app never asks about a game that is over.
        if (ChessGame(moves: played).result != null) break;
        if (moves % 5 == 0) {
          final result = await hub.analyse(moves: played, limit: const SearchLimit(depth: 6));
          expect(result.lines, isNotEmpty);
          looks++;
        }
        if (moves % 17 == 0) {
          // The learner moves before the coach is done.
          final cancellation = Cancellation();
          final search = hub.analyse(
            moves: played,
            limit: const SearchLimit(depth: 30),
            cancellation: cancellation,
          );
          // Where the game is nearly decided, even this search may end before it is given up.
          final gaveUp = search.then((_) => false, onError: (Object e) => e is SearchCancelled);
          await Future<void>.delayed(const Duration(milliseconds: 20));
          cancellation.cancel();
          if (await gaveUp) cancelled++;
        }
      }
      games++;
      if (games % 6 == 0) {
        await hub.close();
        atRest.add(megabytes());
      }
      debugPrint(
        'SOAK ${watch.elapsed.inSeconds} s: $games games, $moves moves, $looks looks, '
        '$cancelled cancelled, slowest ${slowest.inMilliseconds} ms, ${megabytes()} MB',
      );
    }
    await hub.close();
    expect(games, greaterThan(5));
    expect(cancelled, greaterThan(3));
    debugPrint('SOAK at rest: $atRest MB');
    expect(atRest.last - atRest.first, lessThan(60), reason: 'memory keeps growing');
  }, timeout: const Timeout(Duration(minutes: 4)));
}
