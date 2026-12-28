import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Decides how hard the engines may work, from what the phone tells and from their own speed.
class EffortKeeper extends ChangeNotifier {
  EffortKeeper({Stream<DeviceState>? device, this._now = DateTime.now}) {
    _subscription = device?.listen((state) {
      this.device = state;
      _update();
    });
  }

  /// Between two looks at whether a rest is over.
  static const _step = Duration(milliseconds: 100);

  final DateTime Function() _now;
  final _speed = SpeedWatch();
  StreamSubscription<DeviceState>? _subscription;
  DeviceState device = const DeviceState();
  Effort _effort = Effort.full;

  /// The last step of long work, which the next rest is measured by.
  Duration _worked = Duration.zero;

  Effort get effort {
    _update();
    return _effort;
  }

  void _update() {
    final now = Effort.of(device, isBusy: _speed.isBusy(_now()));
    if (now == _effort) return;
    _effort = now;
    notifyListeners();
  }

  /// Takes in how long a search took.
  void learn(SearchResult result, {required int pieces, required int threads}) {
    _worked = result.took;
    _speed.add(
      pieces: pieces,
      threads: threads,
      nodes: result.nodes,
      took: result.took,
      now: _now(),
    );
    _update();
  }

  /// Lets the phone rest before the next step of long work. Ends early when the work is given up.
  Future<void> rest(Cancellation? cancellation) async {
    var rested = Duration.zero;
    while (!(cancellation?.isCancelled ?? false)) {
      final now = effort;
      if (now != Effort.waiting && rested >= _worked * now.rest) return;
      await Future<void>.delayed(_step);
      rested += _step;
    }
  }

  @override
  void dispose() {
    unawaited(_subscription?.cancel());
    super.dispose();
  }
}
