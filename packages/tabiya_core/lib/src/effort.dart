/// How hot the phone says it is.
enum Heat { normal, warm, hot, critical }

/// What the phone tells about itself.
class DeviceState {
  const DeviceState({
    this.heat = Heat.normal,
    this.savesPower = false,
    this.battery,
    this.isCharging = false,
  });

  /// Reads what the native side sends. Anything missing counts as fine.
  factory DeviceState.fromMap(Map<Object?, Object?> map) => DeviceState(
    heat: Heat.values[((map['heat'] as int?) ?? 0).clamp(0, Heat.values.length - 1)],
    savesPower: map['savesPower'] == true,
    battery: map['battery'] as int?,
    isCharging: map['isCharging'] == true,
  );

  final Heat heat;

  /// Low power mode on iPhones, battery saver on Android.
  final bool savesPower;

  /// From 0 to 100, or null when unknown.
  final int? battery;
  final bool isCharging;

  @override
  String toString() =>
      '${heat.name}, battery ${battery ?? '?'}%${isCharging ? ' charging' : ''}'
      '${savesPower ? ', saving power' : ''}';
}

/// How hard the engines may work. Less effort makes them slower and never weaker: every search still
/// looks at as many positions as before.
enum Effort {
  full(threads: 2, rest: 0),
  eased(threads: 1, rest: 1),
  low(threads: 1, rest: 3),

  /// Long work, such as a review, waits until the phone has cooled down.
  waiting(threads: 1, rest: 3);

  const Effort({required this.threads, required this.rest});

  factory Effort.of(DeviceState device, {bool isBusy = false}) {
    final battery = device.isCharging ? 100 : device.battery ?? 100;
    if (device.heat == Heat.critical) return waiting;
    if (device.heat == Heat.hot || battery <= 10) return low;
    if (device.heat == Heat.warm || battery <= 20 || device.savesPower || isBusy) return eased;
    return full;
  }

  final int threads;

  /// The pause after each step of long work, as a multiple of the step.
  final int rest;
}

/// Notices from the engine's speed that the phone has little time for it: other apps are at work, or
/// the phone has slowed itself down because of the heat.
class SpeedWatch {
  /// Speeds are steady only while many pieces are on the board. Endings run up to four times faster.
  static const minPieces = 20;

  /// Shorter searches say little.
  static const _minNodes = 40000;
  static const _window = 4;

  /// Below this share of the best speed so far the phone counts as busy.
  static const _slow = 0.6;

  /// How long that lasts. Then the full effort is tried again.
  static const _calm = Duration(seconds: 30);

  final Map<int, List<double>> _recent = {};
  final Map<int, double> _best = {};
  DateTime? _busyUntil;

  void add({
    required int pieces,
    required int threads,
    required int nodes,
    required Duration took,
    required DateTime now,
  }) {
    if (pieces < minPieces || nodes < _minNodes || took <= Duration.zero) return;
    final recent = _recent[threads] ??= [];
    recent.add(nodes / took.inMicroseconds);
    if (recent.length > _window) recent.removeAt(0);
    if (recent.length < _window) return;
    final speed = recent.reduce((a, b) => a + b) / _window;
    final best = _best[threads] ??= speed;
    if (speed > best) _best[threads] = speed;
    if (speed >= best * _slow) return;
    _busyUntil = now.add(_calm);
    // The next verdict needs new measurements.
    recent.clear();
  }

  bool isBusy(DateTime now) => _busyUntil?.isAfter(now) ?? false;
}
