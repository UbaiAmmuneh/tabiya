import 'package:flutter/services.dart';
import 'package:tabiya_core/tabiya_core.dart';

const _state = EventChannel('tabiya/device');
const _screen = MethodChannel('tabiya/screen');

/// How the phone is doing, now and whenever it changes. Silent where nobody can tell, as in tests.
Stream<DeviceState> watchDevice() => _state
    .receiveBroadcastStream()
    .map((event) => DeviceState.fromMap(event as Map<Object?, Object?>))
    .handleError(
      (Object _) {},
      test: (error) => error is PlatformException || error is MissingPluginException,
    );

/// Keeps the screen from going dark while someone thinks.
Future<void> keepScreenOn({required bool isOn}) async {
  try {
    await _screen.invokeMethod<void>('keepOn', isOn);
  } on MissingPluginException {
    // Tests have no screen.
  }
}
