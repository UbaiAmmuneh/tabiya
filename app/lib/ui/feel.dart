import 'dart:async';

import 'package:flutter/services.dart';

/// The short sounds of the board, made for this app by `tools/make-sounds.py`.
enum Sound { move, capture, check, done }

const _channel = MethodChannel('tabiya/sound');

/// What the learner hears and feels, as far as their settings allow.
class Feel {
  bool _hasSounds = true;
  bool _vibrates = true;

  void follow({bool? hasSounds, bool? vibrates}) {
    _hasSounds = hasSounds ?? _hasSounds;
    _vibrates = vibrates ?? _vibrates;
  }

  /// Plays [sound] along with whatever else the phone plays, unless it is on silent.
  void play(Sound sound) {
    if (_hasSounds) unawaited(_play(sound));
  }

  static Future<void> _play(Sound sound) async {
    try {
      await _channel.invokeMethod<void>('play', 'assets/sounds/${sound.name}.wav');
    } on PlatformException {
      // A phone without sound is no reason to stop.
    } on MissingPluginException {
      // Tests are quiet.
    }
  }

  /// A move was made, or an answer was right.
  void light() {
    if (_vibrates) unawaited(HapticFeedback.lightImpact());
  }

  /// Something was wrong.
  void heavy() {
    if (_vibrates) unawaited(HapticFeedback.heavyImpact());
  }

  /// A square was marked.
  void tick() {
    if (_vibrates) unawaited(HapticFeedback.selectionClick());
  }
}

/// Shared by every screen, because there is one phone.
final feel = Feel();
