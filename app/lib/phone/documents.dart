import 'package:flutter/services.dart';

import '../data/database.dart';

const _channel = MethodChannel('tabiya/documents');

/// The phone's own dialogs for keeping and choosing files. The app sees nothing but what is chosen.
abstract final class Documents {
  /// Lets the learner keep the file at [path] where they like. False when they changed their mind.
  static Future<bool> keep(String path) async =>
      await _channel.invokeMethod<bool>('keep', path) ?? false;

  /// Lets them choose a file, and copies it into [folder] if it is a database of ours. Null when they
  /// changed their mind.
  static Future<String?> choose({required String folder}) async {
    try {
      return await _channel.invokeMethod<String>('choose', {
        'folder': folder,
        'mark': AppDatabase.applicationId,
      });
    } on PlatformException catch (error) {
      if (error.code == 'other') throw const NoDatabase();
      rethrow;
    }
  }
}

/// The file that was chosen is something else.
class NoDatabase implements Exception {
  const NoDatabase();
}
