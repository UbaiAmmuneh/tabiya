import 'package:lc0/lc0.dart';
import 'package:multistockfish/multistockfish.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Stockfish 19 with its small built-in network, running inside the app.
class StockfishTransport implements UciTransport {
  StockfishTransport._(this._engine);

  static Future<StockfishTransport> start() async => StockfishTransport._(await Stockfish.create());

  final Stockfish _engine;

  @override
  Stream<String> get lines => _engine.stdout;

  @override
  void send(String line) => _engine.stdin = line;

  @override
  Future<void> dispose() => _engine.dispose();
}

/// Lc0 running inside the app, used for the Maia networks.
class Lc0Transport implements UciTransport {
  Lc0Transport._(this._engine);

  static Future<Lc0Transport> start() async => Lc0Transport._(await Lc0.create());

  final Lc0 _engine;

  @override
  Stream<String> get lines => _engine.stdout;

  @override
  void send(String line) => _engine.stdin = line;

  @override
  Future<void> dispose() => _engine.dispose();
}
