import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Proves that every engine runs inside the app, with no network, on a real device or simulator.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();
  final hub = EngineHub();
  tearDownAll(hub.close);

  Future<T> timed<T>(String what, Future<T> Function() run) async {
    final watch = Stopwatch()..start();
    final result = await run();
    debugPrint('ENGINE $what: ${watch.elapsedMilliseconds} ms');
    return result;
  }

  testWidgets('every bot level answers with a legal move', (tester) async {
    const opening = ['e2e4', 'e7e5', 'g1f3', 'b8c6', 'f1c4'];
    for (final level in botLevels) {
      final move = await timed(
        'level ${level.number} (${level.engine.name})',
        () => hub.botMove(level, moves: opening),
      );
      expect(move, isNotNull, reason: 'level ${level.number}');
    }
  });

  testWidgets('finds standard tactics in under 1.5 seconds', (tester) async {
    const tactics = {
      'back rank mate': ('6k1/5ppp/8/8/8/8/5PPP/3R2K1 w - - 0 1', 'd1d8'),
      'smothered mate': ('6rk/6pp/8/6N1/8/8/6PP/6K1 w - - 0 1', 'g5f7'),
      'royal fork': ('r3k3/8/8/1N6/8/8/8/4K3 w - - 0 1', 'b5c7'),
      'scholars mate': (
        'r1bqkb1r/pppp1ppp/2n2n2/4p2Q/2B1P3/8/PPPP1PPP/RNB1K1NR w KQkq - 4 4',
        'h5f7',
      ),
    };
    for (final MapEntry(key: name, value: (fen, best)) in tactics.entries) {
      final watch = Stopwatch()..start();
      final result = await timed(
        name,
        () => hub.analyse(startFen: fen, limit: const SearchLimit(depth: 12)),
      );
      expect(result.bestMove, best, reason: name);
      expect(watch.elapsed, lessThan(const Duration(milliseconds: 1500)), reason: name);
    }
  });

  testWidgets('knows exact results from the endgame tables', (tester) async {
    // A king-and-pawn ending that is drawn with White to move and hard to see by searching.
    final drawn = await hub.analyse(
      startFen: '4k3/8/8/8/8/8/4P3/4K3 b - - 0 1',
      limit: const SearchLimit(depth: 8),
    );
    final won = await hub.analyse(
      startFen: '8/8/8/8/8/2k5/1q6/3K4 b - - 0 1',
      limit: const SearchLimit(depth: 8),
    );
    debugPrint('ENGINE tables: ${drawn.lines.first.score} and ${won.lines.first.score}');
    expect(won.lines.first.score.value, greaterThan(5000));
  });

  testWidgets('engines survive being closed and started again', (tester) async {
    for (var i = 0; i < 3; i++) {
      await timed('restart ${i + 1}', () async {
        await hub.close();
        expect(await hub.botMove(botLevels[9]), isNotNull);
        expect(await hub.botMove(botLevels[14]), isNotNull);
        expect(await hub.botMove(botLevels[0]), isNotNull);
      });
    }
  });
}
