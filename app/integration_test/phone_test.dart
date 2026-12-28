import 'dart:io';

import 'package:drift/native.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:integration_test/integration_test.dart';
import 'package:path_provider/path_provider.dart';
import 'package:tabiya/data/backup.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/ui/feel.dart';

/// The parts written for each phone: sounds, reminders, and the copy of the database.
void main() {
  IntegrationTestWidgetsFlutterBinding.ensureInitialized();

  test('every sound can be opened and played', () async {
    const channel = MethodChannel('tabiya/sound');
    for (final sound in Sound.values) {
      // Twice: the first time it is loaded, the second time it is ready.
      for (var i = 0; i < 2; i++) {
        await channel.invokeMethod<void>('play', 'assets/sounds/${sound.name}.wav');
        await Future<void>.delayed(const Duration(milliseconds: 200));
      }
    }
  });

  test('the phone takes reminders and forgets them again', () async {
    const channel = MethodChannel('tabiya/reminders');
    expect(await channel.invokeMethod<bool>('areAllowed'), isNotNull);
    final start = DateTime.now().add(const Duration(days: 1));
    await channel.invokeMethod<void>('plan', {
      'group': 'Reminders',
      'reminders': [
        for (var day = 0; day < 14; day++)
          {
            'at': [start.year, start.month, start.day + day, 19, 0],
            'title': '5 moves are waiting for you',
            'text': 'A review takes about a minute.',
          },
      ],
    });
    await channel.invokeMethod<void>('plan', {'group': 'Reminders', 'reminders': <Object>[]});
  });

  test('a copy is written, checked and brought back', () async {
    final folder = await (await getTemporaryDirectory()).createTemp('phone-test');
    AppDatabase open(String name) => AppDatabase(
      executor: NativeDatabase.createInBackground(File('${folder.path}/$name')),
      courses: () async => const [],
    );
    BackupStore storeOf(AppDatabase database) =>
        BackupStore(database, courses: () async => const [], folder: getTemporaryDirectory);
    final (mine, other) = (open('mine.sqlite'), open('other.sqlite'));
    await mine.saveSetting('goal', 'skills');
    await mine.markLearned('a-line', DateTime(2027));
    final file = await storeOf(mine).write(DateTime(2027));
    final backup = await storeOf(other).check(file.path);
    expect(backup.lines, 1);
    await storeOf(other).restore(backup);
    expect(await other.readSettings(), {'goal': 'skills'});
    await mine.close();
    await other.close();
    folder.deleteSync(recursive: true);
  });
}
