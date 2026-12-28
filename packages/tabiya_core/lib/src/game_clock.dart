import 'package:dartchess/dartchess.dart';

/// How much time each side gets.
class TimeControl {
  const TimeControl(this.initial, [this.increment = Duration.zero]);

  /// Reads the form it is saved in, `600+5`. Returns null for anything else.
  static TimeControl? parse(String text) {
    final parts = text.split('+').map(int.tryParse).toList();
    if (parts case [final initial?, final increment?] when initial > 0 && increment >= 0) {
      return TimeControl(Duration(seconds: initial), Duration(seconds: increment));
    }
    return null;
  }

  final Duration initial;

  /// Added after every move.
  final Duration increment;

  @override
  bool operator ==(Object other) =>
      other is TimeControl && other.initial == initial && other.increment == increment;

  @override
  int get hashCode => Object.hash(initial, increment);

  @override
  String toString() => '${initial.inSeconds}+${increment.inSeconds}';
}

/// Two chess clocks. The time of day is always passed in, so tests need no waiting.
class GameClock {
  GameClock(this.control, {Duration? white, Duration? black})
    : _left = {Side.white: white ?? control.initial, Side.black: black ?? control.initial};

  final TimeControl control;
  final Map<Side, Duration> _left;
  Side? _running;
  DateTime? _since;

  Side? get running => _running;

  /// What [side] has left. Never below zero.
  Duration left(Side side, DateTime now) {
    final spent = _running == side ? _elapsed(now) : Duration.zero;
    final left = _left[side]! - spent;
    return left.isNegative ? Duration.zero : left;
  }

  /// The side whose time has run out, if any.
  Side? flagged(DateTime now) =>
      _running != null && left(_running!, now) == Duration.zero ? _running : null;

  /// Lets the time of [side] run.
  void run(Side side, DateTime now) {
    pause(now);
    _running = side;
    _since = now;
  }

  /// [side] has moved: it gets its increment, and the other clock runs.
  ///
  /// The clocks start with the first move, so nobody loses time while they are still settling in.
  void moved(Side side, DateTime now) {
    if (_running == side) {
      pause(now);
      _left[side] = _left[side]! + control.increment;
    }
    run(side.opposite, now);
  }

  /// Stops both clocks, when the game ends or the app is left.
  void pause(DateTime now) {
    final side = _running;
    if (side == null) return;
    _left[side] = left(side, now);
    _running = null;
    _since = null;
  }

  Duration _elapsed(DateTime now) {
    final elapsed = now.difference(_since!);
    // The phone's clock may be set back during a game.
    return elapsed.isNegative ? Duration.zero : elapsed;
  }
}
