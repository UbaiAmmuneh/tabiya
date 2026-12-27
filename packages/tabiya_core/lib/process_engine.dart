/// Runs desktop engines, for the content checks and bot calibration on the Mac.
library;

import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'src/uci.dart';

class ProcessTransport implements UciTransport {
  ProcessTransport._(this._process)
    : lines = _process.stdout
          .transform(utf8.decoder)
          .transform(const LineSplitter())
          .asBroadcastStream() {
    // Engines log to stderr, and a full pipe would block them.
    _process.stderr.drain<void>();
  }

  static Future<ProcessTransport> start(String command, [List<String> arguments = const []]) async {
    final transport = ProcessTransport._(await Process.start(command, arguments));
    final ready = transport.lines.firstWhere((line) => line.trim() == 'uciok');
    transport.send('uci');
    await ready.timeout(const Duration(seconds: 30));
    return transport;
  }

  final Process _process;

  @override
  final Stream<String> lines;

  @override
  void send(String line) => _process.stdin.writeln(line);

  @override
  Future<void> dispose() async {
    send('quit');
    await _process.exitCode.timeout(
      const Duration(seconds: 5),
      onTimeout: () {
        _process.kill(ProcessSignal.sigkill);
        return -1;
      },
    );
  }
}
