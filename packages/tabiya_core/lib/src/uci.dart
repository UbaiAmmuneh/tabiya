import 'dart:async';

import 'package:dartchess/dartchess.dart';

import 'game.dart';
import 'position_key.dart';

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

  /// The same evaluation from the other side.
  Score get flipped => mateIn == null ? Score.centipawns(-centipawns!) : Score.mate(-mateIn!);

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
  const SearchResult({
    required this.bestMove,
    required this.lines,
    this.nodes = 0,
    this.took = Duration.zero,
  });

  /// Null when the engine found no legal move.
  final String? bestMove;

  /// The deepest line for each rank, best first.
  final List<EngineLine> lines;

  /// How many positions the engine looked at, and for how long. Waiting for its turn is not counted.
  final int nodes;
  final Duration took;
}

/// Thrown when an engine stops answering or has been closed.
class EngineFailure implements Exception {
  const EngineFailure(this.message);
  final String message;
  @override
  String toString() => 'EngineFailure: $message';
}

/// Who is waiting for the engine, most urgent first.
enum SearchPriority {
  /// The opponent's move. Everything else waits for it.
  bot,

  /// Whether the learner's move is a blunder, asked while the move is on the board.
  coach,

  hint,

  /// Going through a finished game, which nobody is waiting for move by move.
  review,
}

/// Lets go of searches whose answers are no longer wanted.
class Cancellation {
  bool _cancelled = false;
  final List<void Function()> _onCancel = [];

  bool get isCancelled => _cancelled;

  void cancel() {
    if (_cancelled) return;
    _cancelled = true;
    for (final letGo in _onCancel) {
      letGo();
    }
  }
}

/// How a cancelled search ends.
class SearchCancelled implements Exception {
  const SearchCancelled();
}

class _Request {
  _Request(
    this.startFen,
    this.moves,
    this.limit,
    this.options,
    this.onUpdate,
    this.priority,
    this.memory,
    this.cancellation,
  );

  final String? startFen;
  final List<String> moves;
  final SearchLimit limit;
  final Map<String, String> options;
  final void Function(List<EngineLine>)? onUpdate;
  final SearchPriority priority;
  final String memory;
  final Cancellation? cancellation;
  final done = Completer<SearchResult>();
}

/// Runs searches on one engine, one at a time and the most urgent first.
class UciEngine {
  UciEngine(this._transport, {this.answerTimeout = const Duration(seconds: 30)}) {
    _subscription = _transport.lines.listen(_onLine, onDone: _onClosed);
  }

  final UciTransport _transport;

  /// How long a search may stay silent before the engine is considered dead.
  final Duration answerTimeout;

  late final StreamSubscription<String> _subscription;
  final List<_Request> _waiting = [];
  bool _working = false;
  Completer<void>? _ready;
  Completer<SearchResult>? _search;
  final Map<int, EngineLine> _lines = {};
  int _nodes = 0;
  final _watch = Stopwatch();
  void Function(List<EngineLine>)? _onUpdate;
  final Map<String, String> _applied = {};
  String? _memory;
  bool _closed = false;

  /// Searches the position reached by [moves] from [startFen].
  ///
  /// The position is checked first: Stockfish 19 exits on an invalid position, which on a phone
  /// would take the app with it.
  ///
  /// Searches with the same [memory] may use what earlier ones found. The engine forgets it when
  /// the name changes, so that a bot cannot play better for what the coach has just looked at.
  Future<SearchResult> search({
    String? startFen,
    List<String> moves = const [],
    required SearchLimit limit,
    Map<String, String> options = const {},
    void Function(List<EngineLine>)? onUpdate,
    SearchPriority priority = SearchPriority.coach,
    String memory = '',
    Cancellation? cancellation,
  }) {
    final checked = _validate(startFen, moves);
    if (checked.position.legalMoves.values.every((targets) => targets.isEmpty)) {
      return Future.value(const SearchResult(bestMove: null, lines: []));
    }
    if (_closed) return Future.error(const EngineFailure('engine closed'));
    if (cancellation?.isCancelled ?? false) return Future.error(const SearchCancelled());
    final request = _Request(
      checked.startFen,
      checked.moves,
      limit,
      options,
      onUpdate,
      priority,
      memory,
      cancellation,
    );
    cancellation?._onCancel.add(() => _cancel(request));
    // After everything as urgent as itself, before everything less urgent.
    final at = _waiting.indexWhere((other) => other.priority.index > priority.index);
    _waiting.insert(at < 0 ? _waiting.length : at, request);
    unawaited(_work());
    return request.done.future;
  }

  void _cancel(_Request request) {
    if (_waiting.remove(request)) {
      request.done.completeError(const SearchCancelled());
    } else if (!request.done.isCompleted && _search != null && !_closed) {
      // The engine has to finish before it can take the next search.
      _transport.send('stop');
    }
  }

  Future<void> _work() async {
    if (_working) return;
    _working = true;
    while (_waiting.isNotEmpty) {
      final request = _waiting.removeAt(0);
      try {
        final result = await _run(request);
        if (request.cancellation?.isCancelled ?? false) throw const SearchCancelled();
        request.done.complete(result);
      } catch (error, stack) {
        request.done.completeError(error, stack);
      }
    }
    _working = false;
  }

  Future<void> dispose() async {
    if (_closed) return;
    _closed = true;
    await _transport.dispose();
    await _subscription.cancel();
    _fail('engine closed');
  }

  /// What to tell the engine, written anew: dartchess reads texts at which Stockfish gives up.
  static ({String? startFen, List<String> moves, Position position}) _validate(
    String? startFen,
    List<String> moves,
  ) {
    Position position = Chess.initial;
    if (startFen != null) {
      final setup = Setup.parseFen(startFen);
      if (faultIn(setup) case final fault?) {
        throw ArgumentError.value(startFen, 'startFen', fault.what.name);
      }
      position = Chess.fromSetup(setup);
    }
    final fen = startFen == null ? null : position.fen;
    final played = <String>[];
    for (final uci in moves) {
      final move = readMove(uci);
      if (move == null) throw ArgumentError.value(uci, 'moves', 'not a move');
      final normal = position.normalizeMove(move);
      played.add(standardUci(position, normal));
      position = position.play(normal);
    }
    return (startFen: fen, moves: played, position: position);
  }

  Future<SearchResult> _run(_Request request) async {
    if (_closed) throw const EngineFailure('engine closed');
    for (final MapEntry(:key, :value) in request.options.entries) {
      if (_applied[key] == value) continue;
      _transport.send('setoption name $key value $value');
      _applied[key] = value;
    }
    if (_memory != null && _memory != request.memory) _transport.send('ucinewgame');
    _memory = request.memory;
    await _sync();
    if (request.cancellation?.isCancelled ?? false) throw const SearchCancelled();
    _lines.clear();
    _nodes = 0;
    _onUpdate = request.onUpdate;
    final search = _search = Completer<SearchResult>();
    final from = request.startFen == null ? 'startpos' : 'fen ${request.startFen}';
    final moves = request.moves;
    _transport.send('position $from${moves.isEmpty ? '' : ' moves ${moves.join(' ')}'}');
    _transport.send(request.limit.command);
    _watch
      ..reset()
      ..start();
    try {
      return await search.future.timeout(
        answerTimeout + (request.limit.time ?? Duration.zero),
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
      search.complete(
        SearchResult(bestMove: best, lines: _sorted(), nodes: _nodes, took: _watch.elapsed),
      );
      return;
    }
    if (_nodesIn.firstMatch(line)?[1] case final nodes?) _nodes = int.parse(nodes);
    final parsed = EngineLine.parse(line);
    if (parsed == null) return;
    _lines[parsed.rank] = parsed;
    _onUpdate?.call(_sorted());
  }

  static final _nodesIn = RegExp(r'^info .*\bnodes (\d+)');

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
