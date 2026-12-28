import 'package:tabiya_core/tabiya_core.dart';

import 'effort_keeper.dart';

/// Why the phone gives the engine less than it could, as a word the texts know. Null when it does not.
String? whySlow(EffortKeeper keeper) => keeper.effort == Effort.full
    ? null
    : switch (keeper.device) {
        DeviceState(heat: Heat.hot || Heat.critical) => 'hot',
        DeviceState(heat: Heat.warm) => 'warm',
        DeviceState(battery: final left?, isCharging: false) when left <= 20 => 'battery',
        DeviceState(savesPower: true) => 'saving',
        _ => 'busy',
      };
