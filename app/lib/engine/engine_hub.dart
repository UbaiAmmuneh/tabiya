import 'package:tabiya_core/tabiya_core.dart';

import 'engine_files.dart';
import 'plugin_transports.dart';

/// The app's only way to reach an engine.
///
/// The plugins allow one running copy of each engine, so everyone shares these. Searches on one
/// engine wait their turn. Engines start on first use and are closed when the app is paused.
class EngineHub {
  EngineHub({EngineFiles? files, Future<UciTransport> Function(BotEngine engine)? start})
    : _files = files ?? EngineFiles(),
      _start = start ?? _startPlugin;

  final EngineFiles _files;
  final Future<UciTransport> Function(BotEngine engine) _start;
  final Map<BotEngine, Future<UciEngine>> _engines = {};

  static Future<UciTransport> _startPlugin(BotEngine engine) => switch (engine) {
    BotEngine.stockfish => StockfishTransport.start(),
    BotEngine.maia => Lc0Transport.start(),
  };

  Future<UciEngine> _engine(BotEngine kind) => _engines[kind] ??= () async {
    try {
      return UciEngine(await _start(kind));
    } catch (_) {
      // A failed start must not be remembered, or the engine could never be tried again.
      _engines.remove(kind);
      rethrow;
    }
  }();

  /// The move [level] plays after [moves].
  Future<String?> botMove(BotLevel level, {String? startFen, List<String> moves = const []}) async {
    final result = await _search(
      level.engine,
      startFen: startFen,
      moves: moves,
      limit: level.limit,
      options: {
        ...level.options,
        if (level.network != null) 'WeightsFile': await _files.network(level.network!),
      },
    );
    return result.bestMove;
  }

  /// Evaluates a position at full strength.
  Future<SearchResult> analyse({
    String? startFen,
    List<String> moves = const [],
    SearchLimit limit = const SearchLimit(time: Duration(seconds: 1)),
    int lines = 1,
    void Function(List<EngineLine>)? onUpdate,
  }) async => _search(
    BotEngine.stockfish,
    startFen: startFen,
    moves: moves,
    limit: limit,
    onUpdate: onUpdate,
    options: {
      'UCI_LimitStrength': 'false',
      'MultiPV': '$lines',
      'Threads': '2',
      'Hash': '32',
      'SyzygyPath': await _files.tablebases(),
    },
  );

  Future<SearchResult> _search(
    BotEngine kind, {
    required String? startFen,
    required List<String> moves,
    required SearchLimit limit,
    required Map<String, String> options,
    void Function(List<EngineLine>)? onUpdate,
  }) async {
    final engine = await _engine(kind);
    try {
      return await engine.search(
        startFen: startFen,
        moves: moves,
        limit: limit,
        options: options,
        onUpdate: onUpdate,
      );
    } on EngineFailure {
      // Drop a dead engine so that the next request starts a fresh one.
      _engines.remove(kind);
      await engine.dispose();
      rethrow;
    }
  }

  /// Closes every engine, freeing their memory. The next request starts them again.
  Future<void> close() async {
    final running = _engines.values.toList();
    _engines.clear();
    for (final engine in running) {
      try {
        await (await engine).dispose();
      } catch (_) {
        // It never started, so there is nothing to close.
      }
    }
  }
}
