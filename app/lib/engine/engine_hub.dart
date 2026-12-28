import 'package:tabiya_core/tabiya_core.dart';

import 'effort_keeper.dart';
import 'engine_files.dart';
import 'plugin_transports.dart';

/// The app's only way to reach an engine.
///
/// The plugins allow one running copy of each engine, so everyone shares these. Searches on one
/// engine wait their turn. Engines start on first use and are closed when the app is paused.
class EngineHub {
  EngineHub({
    EngineFiles? files,
    Future<UciTransport> Function(BotEngine engine)? start,
    EffortKeeper? keeper,
  }) : _files = files ?? EngineFiles(),
       _start = start ?? _startPlugin,
       _keeper = keeper ?? EffortKeeper();

  final EngineFiles _files;
  final Future<UciTransport> Function(BotEngine engine) _start;
  final EffortKeeper _keeper;
  final Map<BotEngine, Future<UciEngine>> _engines = {};

  /// Searches running or waiting, for each engine.
  final Map<BotEngine, int> _busy = {};
  Future<void> _closing = Future.value();

  static Future<UciTransport> _startPlugin(BotEngine engine) => switch (engine) {
    BotEngine.stockfish => StockfishTransport.start(),
    BotEngine.maia => Lc0Transport.start(),
  };

  Future<UciEngine> _engine(BotEngine kind) => _engines[kind] ??= () async {
    // The plugins refuse a second copy while the first one is still shutting down.
    await _closing;
    try {
      return UciEngine(await _start(kind));
    } catch (_) {
      // A failed start must not be remembered, or the engine could never be tried again.
      _engines.remove(kind);
      rethrow;
    }
  }();

  /// The move [level] plays after [moves].
  Future<String?> botMove(
    BotLevel level, {
    String? startFen,
    List<String> moves = const [],
    Cancellation? cancellation,
  }) async {
    final result = await _search(
      level.engine,
      startFen: startFen,
      moves: moves,
      limit: level.limit,
      priority: SearchPriority.bot,
      memory: 'bot',
      cancellation: cancellation,
      options: {
        ...level.options,
        if (level.network != null) 'WeightsFile': await _files.network(level.network!),
      },
    );
    return result.bestMove;
  }

  /// Evaluates a position at full strength. How fast depends on how the phone is doing, and reviews
  /// rest between their steps when it is warm or low on battery.
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(time: Duration(seconds: 1)),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    Cancellation? cancellation,
  }) async {
    if (priority == SearchPriority.review) await _keeper.rest(cancellation);
    final threads = _keeper.effort.threads;
    final result = await _search(
      BotEngine.stockfish,
      startFen: startFen,
      moves: moves,
      limit: limit,
      onUpdate: onUpdate,
      priority: priority,
      memory: 'analysis',
      cancellation: cancellation,
      options: {
        'UCI_LimitStrength': 'false',
        'MultiPV': '$lines',
        'Threads': '$threads',
        'Hash': '32',
        'SyzygyPath': await _files.tablebases(),
      },
    );
    final pieces = ChessGame(startFen: startFen, moves: moves).position.board.occupied.size;
    _keeper.learn(result, pieces: pieces, threads: threads);
    return result;
  }

  Future<SearchResult> _search(
    BotEngine kind, {
    required String? startFen,
    required List<String> moves,
    required SearchLimit limit,
    required Map<String, String> options,
    required SearchPriority priority,
    required String memory,
    Cancellation? cancellation,
    void Function(List<EngineLine>)? onUpdate,
  }) async {
    final started = _engine(kind);
    final engine = await started;
    _busy[kind] = (_busy[kind] ?? 0) + 1;
    try {
      return await engine.search(
        startFen: startFen,
        moves: moves,
        limit: limit,
        options: options,
        onUpdate: onUpdate,
        priority: priority,
        memory: memory,
        cancellation: cancellation,
      );
    } on EngineFailure {
      // Drop a dead engine so that the next request starts a fresh one, unless one already has.
      if (identical(_engines[kind], started)) _engines.remove(kind);
      await engine.dispose();
      rethrow;
    } finally {
      _busy[kind] = _busy[kind]! - 1;
    }
  }

  /// Closes the engines nobody is using, when the phone runs short of memory.
  Future<void> closeIdle() async {
    for (final kind in _engines.keys.toList()) {
      if ((_busy[kind] ?? 0) == 0) await _close([_engines.remove(kind)!]);
    }
  }

  /// Closes every engine, freeing their memory. The next request starts them again.
  Future<void> close() {
    final running = _engines.values.toList();
    _engines.clear();
    return _close(running);
  }

  Future<void> _close(List<Future<UciEngine>> running) => _closing = _closing.then((_) async {
    for (final engine in running) {
      try {
        await (await engine).dispose();
      } catch (_) {
        // It never started, so there is nothing to close.
      }
    }
  });
}
