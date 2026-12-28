import 'dart:async';
import 'dart:io';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart' show Text;
import 'package:tabiya/engine/effort_keeper.dart';
import 'package:tabiya/engine/engine_files.dart';
import 'package:tabiya/engine/engine_hub.dart';
import 'package:tabiya/play/game_setup.dart';
import 'package:tabiya/play/game_store.dart';
import 'package:tabiya/play/review_screen.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

/// An engine that always has the same answer.
class _Transport implements UciTransport {
  final _out = StreamController<String>.broadcast();
  final sent = <String>[];
  bool holds = false;
  bool isClosed = false;

  @override
  Stream<String> get lines => _out.stream;

  @override
  void send(String line) {
    sent.add(line);
    if (line == 'isready') _out.add('readyok');
    if (line.startsWith('go') && !holds) finish();
  }

  void finish() => _out
    ..add('info depth 1 nodes 250000 score cp 30 pv e2e4')
    ..add('bestmove e2e4');

  @override
  Future<void> dispose() async {
    isClosed = true;
    await _out.close();
  }
}

class _Files extends EngineFiles {
  @override
  Future<String> tablebases() async => Directory.systemTemp.path;

  @override
  Future<String> network(String name) async => name;
}

void main() {
  setUpAll(loadFonts);

  late Map<BotEngine, _Transport> engines;
  late StreamController<DeviceState> device;
  late EffortKeeper keeper;
  late EngineHub hub;
  setUp(() {
    engines = {};
    device = StreamController(sync: true);
    keeper = EffortKeeper(device: device.stream);
    hub = EngineHub(
      files: _Files(),
      keeper: keeper,
      start: (kind) async => engines[kind] = _Transport(),
    );
  });

  const limit = SearchLimit(nodes: 250000);
  List<String> commands(String start) =>
      engines[BotEngine.stockfish]!.sent.where((line) => line.startsWith(start)).toList();

  test('a warm phone gets one thread, and never a shorter search', () async {
    await hub.analyse(limit: limit);
    device.add(const DeviceState(heat: Heat.warm));
    await hub.analyse(limit: limit);
    device.add(const DeviceState());
    await hub.analyse(limit: limit);
    expect(commands('setoption name Threads'), [
      for (final threads in [2, 1, 2]) 'setoption name Threads value $threads',
    ]);
    expect(commands('go').toSet(), {'go nodes 250000'});
  });

  test('bots play the same however hot the phone is', () async {
    await hub.botMove(botLevels.last);
    final cool = [...engines[BotEngine.stockfish]!.sent];
    engines[BotEngine.stockfish]!.sent.clear();
    await hub.close();
    device.add(const DeviceState(heat: Heat.critical, battery: 3));
    await hub.botMove(botLevels.last);
    expect(engines[BotEngine.stockfish]!.sent, cool);
  });

  test('a review waits while the phone is too hot, and the coach does not', () async {
    device.add(const DeviceState(heat: Heat.critical));
    var isDone = false;
    final review = hub
        .analyse(limit: limit, priority: SearchPriority.review)
        .then((_) => isDone = true);
    await hub.analyse(limit: limit);
    await Future<void>.delayed(const Duration(milliseconds: 250));
    expect(isDone, isFalse);
    device.add(const DeviceState(heat: Heat.hot));
    await review.timeout(const Duration(seconds: 2));
  });

  test('a review that is given up does not wait any longer', () async {
    device.add(const DeviceState(heat: Heat.critical));
    final cancellation = Cancellation();
    final review = hub.analyse(
      limit: limit,
      priority: SearchPriority.review,
      cancellation: cancellation,
    );
    final gaveUp = expectLater(review, throwsA(isA<SearchCancelled>()));
    cancellation.cancel();
    await gaveUp.timeout(const Duration(seconds: 2));
  });

  test('a phone short of memory loses only the engines nobody is using', () async {
    await hub.botMove(botLevels.first);
    await hub.analyse(limit: limit);
    final (maia, stockfish) = (engines[BotEngine.maia]!, engines[BotEngine.stockfish]!);
    stockfish.holds = true;
    final running = hub.analyse(limit: limit);
    await Future<void>.delayed(const Duration(milliseconds: 20));
    await hub.closeIdle();
    expect((maia.isClosed, stockfish.isClosed), (true, false));
    stockfish.finish();
    expect((await running).bestMove, 'e2e4');
    await hub.closeIdle();
    expect(stockfish.isClosed, isTrue);
    // The next question starts it again.
    expect((await hub.analyse(limit: limit)).bestMove, 'e2e4');
  });

  testWidgets('the review says why it is slow', (tester) async {
    final hub = FakeHub()..gate = Completer();
    final app = TestApp(hub: hub);
    final saved = (await tester.runAsync(() async {
      final game = await app.database.startGame(
        const GameSetup(side: Side.white),
        learner: Side.white,
        now: app.now,
      );
      await app.database.saveMoves(game.id, ['e2e4', 'e7e5'], now: app.now);
      return app.database.finishGame(
        game.id,
        const GameResult(GameEnding.resignation, winner: Side.black),
      );
    }))!;
    await app.pump(tester, home: ReviewScreen(saved: saved));
    await settle(tester);
    String shown() => tester.widgetList<Text>(find.byType(Text)).map((t) => t.data).join(' ');
    expect(shown(), isNot(contains('phone')));
    app.device.add(const DeviceState(heat: Heat.hot));
    await tester.pump();
    expect(shown(), contains('The device is hot, so the review takes its time.'));
    app.device.add(const DeviceState(heat: Heat.critical));
    await tester.pump();
    expect(shown(), contains('The review goes on by itself when it has cooled down.'));
    app.device.add(const DeviceState(battery: 9));
    await tester.pump();
    expect(shown(), contains('The battery is low, so the review takes its time.'));
    app.device.add(const DeviceState(battery: 60, savesPower: true));
    await tester.pump();
    expect(shown(), contains('The device is saving power, so the review takes its time.'));
    hub.gate!.complete();
    hub.gate = null;
    await app.close(tester);
  });
}
