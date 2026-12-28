import 'dart:async';

import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

/// An engine that answers from a script, so timing problems can be tested.
class FakeTransport implements UciTransport {
  final _out = StreamController<String>.broadcast();
  final sent = <String>[];
  bool silent = false;

  /// When set, a search only ends once this is called or the engine is told to stop.
  bool holds = false;

  @override
  Stream<String> get lines => _out.stream;

  @override
  void send(String line) {
    sent.add(line);
    if (line == 'isready') _out.add('readyok');
    if (line == 'stop') finish();
    if (line.startsWith('go') && !silent) {
      if (!holds) return finish();
    }
  }

  void finish() => _out
    ..add('info depth 1 multipv 2 score cp 10 pv d2d4')
    ..add('info depth 1 multipv 1 score cp 30 pv e2e4 e7e5')
    ..add('info depth 2 multipv 1 score cp 99 lowerbound pv g1f3')
    ..add('bestmove e2e4 ponder e7e5');

  void die() => _out.close();

  @override
  Future<void> dispose() async => _out.close();
}

void main() {
  test('reads lines in rank order and ignores unfinished bounds', () async {
    final engine = UciEngine(FakeTransport());
    final result = await engine.search(limit: const SearchLimit(depth: 2));
    expect(result.bestMove, 'e2e4');
    expect(result.lines.map((l) => l.score.value), [30, 10]);
  });

  test('searches run one after another, and options are sent only when they change', () async {
    final transport = FakeTransport();
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    await Future.wait([
      engine.search(limit: limit, options: {'MultiPV': '2'}),
      engine.search(limit: limit, options: {'MultiPV': '2'}, moves: ['e2e4']),
      engine.search(limit: limit, options: {'MultiPV': '3'}),
    ]);
    expect(transport.sent.where((l) => l.startsWith('setoption')), hasLength(2));
    expect(transport.sent.where((l) => l.startsWith('go')), hasLength(3));
  });

  test('a bot move goes ahead of everything that waits', () async {
    final transport = FakeTransport()..holds = true;
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    final order = <String>[];
    Future<void> ask(String name, SearchPriority priority) =>
        engine.search(limit: limit, priority: priority).then((_) => order.add(name));
    final all = [
      ask('review 1', SearchPriority.review),
      ask('review 2', SearchPriority.review),
      ask('hint', SearchPriority.hint),
      ask('bot', SearchPriority.bot),
      ask('coach', SearchPriority.coach),
    ];
    for (var i = 0; i < all.length; i++) {
      await pumpEventQueue();
      transport.finish();
    }
    await Future.wait(all);
    // The first was already running when the others came.
    expect(order, ['review 1', 'bot', 'coach', 'hint', 'review 2']);
  });

  test('a cancelled search ends at once, whether it runs or waits', () async {
    final transport = FakeTransport()..holds = true;
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    final (running, waiting) = (Cancellation(), Cancellation());
    final first = engine.search(limit: limit, cancellation: running);
    final second = engine.search(limit: limit, cancellation: waiting);
    final third = engine.search(limit: limit);
    final ends = [
      expectLater(first, throwsA(isA<SearchCancelled>())),
      expectLater(second, throwsA(isA<SearchCancelled>())),
    ];
    await pumpEventQueue();
    waiting.cancel();
    running.cancel();
    await Future.wait(ends);
    expect(transport.sent.where((l) => l == 'stop'), hasLength(1));
    // The engine is free for the next one.
    await pumpEventQueue();
    transport.finish();
    expect((await third).bestMove, 'e2e4');
    expect(transport.sent.where((l) => l.startsWith('go')), hasLength(2));
    // Cancelling again, or too late, does nothing.
    running.cancel();
    expect(transport.sent.where((l) => l == 'stop'), hasLength(1));
    await expectLater(
      engine.search(limit: limit, cancellation: waiting),
      throwsA(isA<SearchCancelled>()),
    );
  });

  test('the engine forgets only when somebody else uses it', () async {
    final transport = FakeTransport();
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    int forgotten() => transport.sent.where((l) => l == 'ucinewgame').length;
    await engine.search(limit: limit, memory: 'bot');
    await engine.search(limit: limit, memory: 'bot');
    expect(forgotten(), 0);
    await engine.search(limit: limit, memory: 'coach');
    await engine.search(limit: limit, memory: 'bot');
    expect(forgotten(), 2);
  });

  test('closing the engine ends every search that waits', () async {
    final engine = UciEngine(FakeTransport()..holds = true);
    const limit = SearchLimit(depth: 1);
    final ends = [
      for (var i = 0; i < 3; i++)
        expectLater(engine.search(limit: limit), throwsA(isA<EngineFailure>())),
    ];
    await pumpEventQueue();
    await engine.dispose();
    await Future.wait(ends);
    await expectLater(engine.search(limit: limit), throwsA(isA<EngineFailure>()));
  });

  test('an invalid position never reaches the engine', () {
    final transport = FakeTransport();
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    expect(() => engine.search(startFen: 'nonsense', limit: limit), throwsA(anything));
    expect(
      () => engine.search(startFen: '8/8/8/8/8/8/8/8 w - - 0 1', limit: limit),
      throwsA(anything),
    );
    expect(() => engine.search(moves: ['e2e5'], limit: limit), throwsA(anything));
    expect(transport.sent, isEmpty);
  });

  test('a position that Stockfish would end the app for never reaches it', () {
    final transport = FakeTransport();
    final engine = UciEngine(transport);
    for (final fen in [
      // Nine pawns, three knights with all pawns still there, and a king with company.
      'rnbqkbnr/pppppppp/8/8/8/3P4/PPPPPPPP/RNBQKBNR w KQkq - 0 1',
      '4k3/8/8/8/8/2N5/PPPPPPPP/RNBQKBNR w - - 0 1',
      '4k2k/8/8/8/8/8/8/4K3 w - - 0 1',
    ]) {
      expect(
        () => engine.search(startFen: fen, limit: const SearchLimit(depth: 1)),
        throwsArgumentError,
        reason: fen,
      );
    }
    expect(transport.sent, isEmpty);
  });

  test('the engine gets what was checked, not the text it was read from', () async {
    final transport = FakeTransport();
    final engine = UciEngine(transport);
    const limit = SearchLimit(depth: 1);
    await engine.search(startFen: '4k3/8/8/8/8/8/8/4K2R_w_K', moves: ['e1h1'], limit: limit);
    expect(
      transport.sent.singleWhere((line) => line.startsWith('position')),
      'position fen 4k3/8/8/8/8/8/8/4K2R w K - 0 1 moves e1g1',
    );
  });

  test('a finished game has no move and does not wake the engine', () async {
    final transport = FakeTransport();
    final result = await UciEngine(
      transport,
    ).search(moves: ['f2f3', 'e7e5', 'g2g4', 'd8h4'], limit: const SearchLimit(depth: 1));
    expect(result.bestMove, isNull);
    expect(transport.sent, isEmpty);
  });

  test('a silent engine and a dead engine both end in an error, not a hang', () async {
    final silent = FakeTransport()..silent = true;
    final first = UciEngine(silent, answerTimeout: const Duration(milliseconds: 50));
    await expectLater(
      first.search(limit: const SearchLimit(depth: 1)),
      throwsA(isA<EngineFailure>()),
    );
    final dying = FakeTransport()..silent = true;
    final second = UciEngine(dying);
    final pending = second.search(limit: const SearchLimit(depth: 1));
    Timer(const Duration(milliseconds: 20), dying.die);
    await expectLater(pending, throwsA(isA<EngineFailure>()));
  });

  test('twenty bot levels rise steadily', () {
    expect(botLevels.map((b) => b.number), List.generate(20, (i) => i + 1));
    for (var i = 1; i < botLevels.length; i++) {
      expect(botLevels[i].rating, greaterThan(botLevels[i - 1].rating));
    }
  });
}
