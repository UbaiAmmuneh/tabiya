import 'dart:io';

/// Gives [search] everything that is [missing], a part at a time, and lets others have the engine in between.
///
/// Several people may write courses at the same time, and each search wants the whole processor. Nobody waits
/// when nothing is missing. [missing] is asked again on every turn, because others may have found some of it.
Future<void> takeTurns<T>(
  File lock, {
  required List<T> Function() missing,
  required Future<void> Function(List<T> part) search,
  int atOnce = 60,
}) async {
  if (missing().isEmpty) return;
  final turn = lock.openSync(mode: FileMode.append);
  try {
    while (true) {
      await turn.lock(FileLock.blockingExclusive);
      final now = missing();
      if (now.isEmpty) return;
      await search(now.take(atOnce).toList());
      await turn.unlock();
    }
  } finally {
    turn.closeSync();
  }
}
