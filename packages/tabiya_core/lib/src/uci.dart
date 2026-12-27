import 'dart:async';

import 'package:dartchess/dartchess.dart';

/// A running UCI engine: a plugin on the phone, a process on the Mac.
abstract interface class UciTransport {
  Stream<String> get lines;
  void send(String line);
  Future<void> dispose();
}

/// How long to search.
///
/// Bots use depth and node limits so they play the same on slow and fast phones. Time limits are
/// for analysis, where a better phone should give a better answer.
class SearchLimit {
  const SearchLimit({this.depth, this.nodes, this.time});

  final int? depth;
  final int? nodes;
  final Duration? time;

  String get command => [
    'go',
    if (depth != null) 'depth $depth',
    if (nodes != null) 'nodes $nodes',
    if (time != null) 'movetime ${time!.inMilliseconds}',
  ].join(' ');
}

/// An evaluation from the side to move's point of view.
class Score {
  const Score.centipawns(int this.centipawns) : mateIn = null;
  const Score.mate(int this.mateIn) : centipawns = null;

  final int? centipawns;

  /// Moves until mate. Negative when the side to move is being mated.
  final int? mateIn;

  /// A single number for comparing scores, with mates beyond any material advantage.
  int get value {
    final mate = mateIn;
    if (mate == null) return centipawns!;
    return mate > 0 ? 100000 - mate : -100000 - mate;
  }

  @override
  String toString() => mateIn != null ? '#$mateIn' : '${centipawns}cp';
}

/// One candidate line from a search.
class EngineLine {
  const EngineLine({
    required this.rank,
    required this.depth,
    required this.score,
    required this.moves,
  });

  final int rank;
  final int depth;
  final Score score;
  final List<String> moves;

  /// Parses an `info` line, or returns null for lines without a usable result.
  static EngineLine? parse(String line) {
    if (!line.startsWith('info ')) return null;
    final words = line.split(RegExp(r'\s+'));
    int? number(String name) {
      final at = words.indexOf(name);
      return at < 0 || at + 1 >= words.length ? null : int.tryParse(words[at + 1]);
    }

    final scoreAt = words.indexOf('score');
    final pvAt = words.indexOf('pv');
    if (scoreAt < 0 || pvAt < 0 || scoreAt + 2 >= words.length) return null;
    // A bound is a half-finished estimate; the exact score follows it.
    if (words.contains('lowerbound') || words.contains('upperbound')) return null;
    final amount = int.tryParse(words[scoreAt + 2]);
    if (amount == null) return null;
    return EngineLine(
      rank: number('multipv') ?? 1,
      depth: number('depth') ?? 0,
      score: words[scoreAt + 1] == 'mate' ? Score.mate(amount) : Score.centipawns(amount),
      moves: words.sublist(pvAt + 1),
    );
  }
}

class SearchResult {
  const SearchResult({required this.bestMove, required this.lines});

  /// Null when the engine found no legal move.
  final String? bestMove;

  /// The deepest line for each rank, best first.
  final List<EngineLine> lines;
}

/// Thrown when an engine stops answering or has been closed.
class EngineFailure implements Exception {
  const EngineFailure(this.message);
  final String message;
  @override
  String toString() => 'EngineFailure: $message';
}

/// Runs searches on one engine, one at a time and in order.
class UciEngine {
  UciEngine(this._transport, {this.answerTimeout = const Duration(seconds: 30)}) {
    _subscription = _transport.lines.listen(_onLine, onDone: _onClosed);
  }

  final UciTransport _transport;

  /// How long a search may stay silent before the engine is considered dead.
  final Duration answerTimeout;

  late final StreamSubscription<String> _subscription;
  Future<void> _queue = Future.value();
  Completer<void>? _ready;
  Completer<SearchResult>? _search;
  final Map<int, EngineLine> _lines = {};
  void Function(List<EngineLine>)? _onUpdate;
  final Map<String, String> _applied = {};
  bool _closed = false;

  /// Searches the position reached by [moves] from [startFen].
  ///
  /// The position is checked first: Stockfish 19 exits on an invalid position, which on a phone
  /// would take the app with it.
  Future<SearchResult> search({
    String? startFen,
    List<String> moves = const [],
    required SearchLimit limit,
    Map<String, String> options = const {},
    void Function(List<EngineLine>)? onUpdate,
  }) {
    final position = _validate(startFen, moves);
    if (position.legalMoves.values.every((targets) => targets.isEmpty)) {
      return Future.value(const SearchResult(bestMove: null, lines: []));
    }
    final result = _queue.then((_) => _run(startFen, moves, limit, options, onUpdate));
    _queue = result.then((_) {}, onError: (_) {});
    return result;
  }

  /// Ends the running search early. It still completes, with the best move so far.
  void stop() {
    if (_search != null && !_closed) _transport.send('stop');
  }

  /// Clears what the engine remembers from the previous game.
  Future<void> newGame() {
    final done = _queue.then((_) async {
      _transport.send('ucinewgame');
      await _sync();
    });
    _queue = done.then((_) {}, onError: (_) {});
    return done;
  }

  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    await _transport.dispose();
    await _subscription.cancel();
    _fail('engine closed');
  }

  static Position _validate(String? startFen, List<String> moves) {
    Position position = startFen == null
        ? Chess.initial
        : Chess.fromSetup(Setup.parseFen(startFen));
    for (final uci in moves) {
      final move = Move.parse(uci);
      if (move == null) throw ArgumentError.value(uci, 'moves', 'not a move');
      position = position.play(position.normalizeMove(move));
    }
    return position;
  }

  Future<SearchResult> _run(
    String? startFen,
    List<String> moves,
    SearchLimit limit,
    Map<String, String> options,
    void Function(List<EngineLine>)? onUpdate,
  ) async {
    if (_closed) throw const EngineFailure('engine closed');
    for (final MapEntry(:key, :value) in options.entries) {
      if (_applied[key] == value) continue;
      _transport.send('setoption name $key value $value');
      _applied[key] = value;
    }
    await _sync();
    _lines.clear();
    _onUpdate = onUpdate;
    final search = _search = Completer<SearchResult>();
    final from = startFen == null ? 'startpos' : 'fen $startFen';
    _transport.send('position $from${moves.isEmpty ? '' : ' moves ${moves.join(' ')}'}');
    _transport.send(limit.command);
    try {
      return await search.future.timeout(
        answerTimeout + (limit.time ?? Duration.zero),
        onTimeout: () => throw const EngineFailure('no answer from the engine'),
      );
    } finally {
      _search = null;
      _onUpdate = null;
    }
  }

  Future<void> _sync() {
    final ready = _ready = Completer<void>();
    _transport.send('isready');
    return ready.future.timeout(
      answerTimeout,
      onTimeout: () => throw const EngineFailure('engine is not ready'),
    );
  }

  void _onLine(String raw) {
    final line = raw.trim();
    if (line == 'readyok') {
      if (_ready?.isCompleted == false) _ready!.complete();
      return;
    }
    final search = _search;
    if (search == null || search.isCompleted) return;
    if (line.startsWith('bestmove')) {
      final words = line.split(RegExp(r'\s+'));
      final best = words.length > 1 && words[1] != '(none)' ? words[1] : null;
      search.complete(SearchResult(bestMove: best, lines: _sorted()));
      return;
    }
    final parsed = EngineLine.parse(line);
    if (parsed == null) return;
    _lines[parsed.rank] = parsed;
    _onUpdate?.call(_sorted());
  }

  List<EngineLine> _sorted() => _lines.values.toList()..sort((a, b) => a.rank.compareTo(b.rank));

  void _onClosed() {
    _closed = true;
    _fail('engine stopped');
  }

  void _fail(String reason) {
    final failure = EngineFailure(reason);
    if (_ready?.isCompleted == false) _ready!.completeError(failure);
    if (_search?.isCompleted == false) _search!.completeError(failure);
  }
}
