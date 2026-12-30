import 'package:flutter/services.dart';

const _screen = MethodChannel('tabiya/screen');

/// Hands [address] to the phone's browser. False when the phone cannot open it. The app itself never goes
/// online.
Future<bool> openWebPage(String address) async {
  try {
    return await _screen.invokeMethod<bool>('openPage', address) ?? false;
  } on MissingPluginException {
    // Tests have no browser.
    return false;
  }
}
