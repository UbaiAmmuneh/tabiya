import 'dart:async';
import 'dart:math';

import 'package:dartchess/dartchess.dart';
import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../engine/engine_hub.dart';

/// What the engine says about a position: its best lines, the first one best, for the side to move.
class Opinion {
  const Opinion(this.lines, {required this.effort, this.isFinal = false});

  final List<EngineLine> lines;

  /// Which step of [EngineWatch.steps] it comes from.
  final int effort;

  /// Whether that step is over.
  final bool isFinal;
}

/// Keeps an engine looking at the position on the board.
///
/// It stops by itself after a number of positions, so that a phone left on the table does not go hot.
/// The learner can send it deeper.
class EngineWatch extends ChangeNotifier {
  EngineWatch(this._hub);

  /// How many positions it looks at, for each time it is sent deeper.
  static const steps = [1000000, 4000000, 16000000, 64000000];

  /// Even a slow phone gets a rest after this.
  static const _longest = [
    Duration(seconds: 8),
    Duration(seconds: 25),
    Duration(seconds: 60),
    Duration(minutes: 3),
  ];

  /// A threat is a simple thing or it is not a threat.
  static const _threatNodes = 200000;

  /// How often the screen changes while it thinks.
  static const _pace = Duration(milliseconds: 200);

  final EngineHub _hub;
  final Map<String, Opinion> _opinions = {};
  final Map<String, String> _threats = {};
  MoveNode? _node;
  String? _startFen;
  Cancellation? _running;
  Timer? _later;
  bool _isPaused = false;
  bool _disposed = false;

  /// Whether the learner wants its opinion.
  bool get isOn => _isOn;
  bool _isOn = false;

  /// Whether the screen needs its moves although it is off.
  bool _isAsked = false;

  int get lines => _lines;
  int _lines = 1;

  bool get showsThreat => _showsThreat;
  bool _showsThreat = false;

  /// Whether the engine failed to answer.
  bool get isBroken => _isBroken;
  bool _isBroken = false;

  bool get isThinking => _running != null;

  /// What it has found here so far.
  Opinion? get opinion => _node == null ? null : _opinions[_keyOf(_node!)];

  /// The move the side that is not to move would play if it could, as UCI.
  String? get threat => _showsThreat && _node != null ? _threats[_node!.position.fen] : null;

  bool get canGoDeeper =>
      !isThinking && (opinion?.isFinal ?? false) && opinion!.effort < steps.length - 1;

  int get _wanted => _isAsked ? max(_lines, 3) : _lines;

  String _keyOf(MoveNode node) => '$_wanted|${node.position.fen}';

  /// Moves on to another position. [startFen] is where the moves to it begin.
  void look(MoveNode node, {required String? startFen, bool isAsked = false}) {
    final isSame = identical(node, _node) && isAsked == _isAsked;
    _node = node;
    _startFen = startFen;
    _isAsked = isAsked;
    if (!isSame) _restart();
  }

  void turn({required bool on}) {
    if (on == _isOn) return;
    _isOn = on;
    _restart();
  }

  void showLines(int count) {
    if (count == _lines) return;
    _lines = count;
    _restart();
  }

  void showThreat({required bool on}) {
    _showsThreat = on;
    _restart();
  }

  void deeper() => _think(effort: (opinion?.effort ?? -1) + 1);

  void retry() => _restart();

  /// Lets the engine go, because the app or another screen is in front.
  void pause() {
    _isPaused = true;
    _stop();
  }

  void resume() {
    if (!_isPaused) return;
    _isPaused = false;
    _restart();
  }

  void _stop() {
    _running?.cancel();
    _running = null;
    _later?.cancel();
    _later = null;
  }

  void _restart() {
    _stop();
    _isBroken = false;
    final known = opinion;
    final needsThreat = _showsThreat && !_threats.containsKey(_node?.position.fen);
    if (known == null || !known.isFinal || needsThreat) {
      unawaited(_think(effort: known?.effort ?? 0));
    }
    _tell();
  }

  Future<void> _think({required int effort}) async {
    final node = _node;
    if (node == null || _isPaused || _disposed || !(_isOn || _isAsked)) return;
    if (node.position.isGameOver) return;
    _stop();
    final running = _running = Cancellation();
    final key = _keyOf(node);
    void keep(List<EngineLine> lines, {bool isFinal = false}) {
      if (lines.isEmpty || !identical(running, _running)) return;
      _opinions[key] = Opinion(lines, effort: effort, isFinal: isFinal);
      // Not every change is worth drawing. The first one is.
      _later ??= Timer(_pace, () {
        _later = null;
        _tell();
      });
    }

    _tell();
    try {
      if (_showsThreat && !_threats.containsKey(node.position.fen)) {
        await _findThreat(node.position, running);
      }
      final known = _opinions[key];
      if (known == null || !known.isFinal || known.effort < effort) {
        final result = await _hub.analyse(
          startFen: _startFen,
          moves: node.moves,
          limit: SearchLimit(nodes: steps[effort], time: _longest[effort]),
          lines: _wanted,
          priority: SearchPriority.hint,
          cancellation: running,
          onUpdate: keep,
        );
        keep(result.lines, isFinal: true);
      }
    } on SearchCancelled {
      return;
    } catch (_) {
      // Whatever it is, such as a plugin that cannot start: asking again is all there is to do.
      if (identical(running, _running)) _isBroken = true;
    }
    if (!identical(running, _running)) return;
    _stop();
    _tell();
  }

  Future<void> _findThreat(Position position, Cancellation running) async {
    final fen = afterPassing(position);
    if (fen == null) return;
    final result = await _hub.analyse(
      startFen: fen,
      limit: const SearchLimit(nodes: _threatNodes),
      priority: SearchPriority.hint,
      cancellation: running,
    );
    if (result.bestMove case final move?) _threats[position.fen] = move;
  }

  void _tell() {
    if (!_disposed) notifyListeners();
  }

  @override
  void dispose() {
    _disposed = true;
    _stop();
    super.dispose();
  }
}
