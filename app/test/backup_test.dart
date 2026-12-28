import 'dart:io';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:drift/drift.dart' show driftRuntimeOptions;
import 'package:drift/native.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:sqlite3/sqlite3.dart' hide Row;
import 'package:tabiya/data/backup.dart';
import 'package:tabiya/data/database.dart';
import 'package:tabiya/openings/own_lines_store.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'support.dart';

final _now = DateTime(2027, 1, 4, 9);

void main() {
  driftRuntimeOptions.dontWarnAboutMultipleDatabases = true;
  late Directory folder;
  late AppDatabase database;
  late BackupStore store;

  BackupStore storeOf(AppDatabase database) =>
      BackupStore(database, courses: () async => [italian], folder: () async => folder);
  AppDatabase open(String name) => AppDatabase(
    executor: NativeDatabase(File('${folder.path}/$name')),
    courses: () async => [italian],
  );

  setUp(() {
    folder = Directory.systemTemp.createTempSync('backup-test');
    database = open('app.sqlite');
    store = storeOf(database);
  });
  tearDown(() async {
    await database.close();
    folder.deleteSync(recursive: true);
  });

  /// Everything that is stored, table by table.
  Future<Map<String, List<Map<String, Object?>>>> everything(AppDatabase database) async => {
    for (final table in [
      ...database.allTables.map((table) => table.actualTableName),
      'sqlite_sequence',
    ])
      table: [
        for (final row in await database.customSelect('SELECT * FROM "$table" ORDER BY 1').get())
          row.data,
      ],
  };

  Future<void> learn(AppDatabase database, Chapter chapter) async {
    await database.markLearned(chapter.id, _now);
    for (final move in chapter.learnerMoves) {
      await database.record(
        MemoryScheduler(fuzz: false),
        cardId: move.card,
        courseId: italian.id,
        answer: const Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 4)),
        now: _now,
      );
    }
  }

  Future<void> addLine(AppDatabase database, String title, String pgn) => database
      .into(database.ownLines)
      .insert(OwnLinesCompanion.insert(at: _now, side: Side.white, title: title, pgn: pgn));

  test('a copy brings everything back, on another phone too', () async {
    await learn(database, italian.chapters.first);
    await database.saveSetting('goal', 'skills');
    await addLine(database, 'First', '1. e4 *');
    await addLine(database, 'Second', '1. c4 *');
    // The number of a deleted line must not be given again, also after a copy.
    await database.deleteOwnLine(2);
    final before = await everything(database);
    final file = await store.write(_now);
    expect(file.path, endsWith('Tabiya 2027-01-04.db'));
    final kept = file.copySync('${folder.path}/kept.db').path;

    final other = open('other.sqlite');
    addTearDown(other.close);
    await learn(other, italian.chapters.last);
    await other.saveSetting('minutes', '30');
    final shown = <int>[];
    final watching = other.watchLearned().listen((learned) => shown.add(learned.length));
    final backup = await storeOf(other).check(kept);
    expect(backup.lines, 1);
    expect(backup.lastUsed, _now);
    await storeOf(other).restore(backup);
    expect(await everything(other), before);
    await pumpEventQueue();
    expect(shown.last, 1);
    await watching.cancel();
    await addLine(other, 'Third', '1. d4 *');
    expect((await other.watchOwnLines().first).map((line) => line.id), contains(3));
  });

  test('a copy of an older version is brought up to date', () async {
    await learn(database, italian.chapters.first);
    final path = (await store.write(_now)).path;
    // Version 3 knew neither lessons, puzzles, analyses nor lines of one's own.
    sqlite3.open(path)
      ..execute('DROP TABLE lesson_results; DROP TABLE puzzle_attempts; DROP TABLE puzzle_cards;')
      ..execute('DROP TABLE endgame_results; DROP TABLE replays; DROP TABLE analyses;')
      ..execute('DROP TABLE own_lines; PRAGMA user_version = 3;')
      ..close();
    final backup = await store.check(path);
    await store.restore(backup);
    expect(await database.watchLearned().first, hasLength(1));
    expect(await database.watchOwnLines().first, isEmpty);
  });

  group('is refused, and nothing changes, when the file', () {
    Future<void> refuses(String path, BackupTrouble trouble) async {
      final before = await everything(database);
      await expectLater(
        store.check(path),
        throwsA(isA<BackupException>().having((e) => e.trouble, 'trouble', trouble)),
      );
      expect(await everything(database), before);
    }

    setUp(() => learn(database, italian.chapters.first));

    test('is no database', () async {
      final path = '${folder.path}/letter.db';
      File(path).writeAsStringSync('Dear diary. ' * 500);
      await refuses(path, BackupTrouble.other);
      File(path).writeAsStringSync('');
      await refuses(path, BackupTrouble.other);
    });

    test('belongs to another app', () async {
      final path = '${folder.path}/other.db';
      sqlite3.open(path)
        ..execute('CREATE TABLE cards (id TEXT)')
        ..close();
      await refuses(path, BackupTrouble.other);
    });

    test('comes from a newer version', () async {
      final path = (await store.write(_now)).path;
      sqlite3.open(path)
        ..execute('PRAGMA user_version = ${AppDatabase.currentVersion + 1}')
        ..close();
      await refuses(path, BackupTrouble.newer);
    });

    test('is cut off or scrambled', () async {
      final whole = File((await store.write(_now)).path).readAsBytesSync();
      final path = '${folder.path}/bad.db';
      for (final share in [0.1, 0.5, 0.9]) {
        File(path).writeAsBytesSync(whole.sublist(0, (whole.length * share).round()));
        await refuses(path, BackupTrouble.damaged);
      }
      File(path)
          .writeAsBytesSync([...whole.sublist(0, 4096), ...List.filled(whole.length - 4096, 7)]);
      await refuses(path, BackupTrouble.damaged);
    });

    test('has lost a table', () async {
      final path = (await store.write(_now)).path;
      sqlite3.open(path)
        ..execute('DROP TABLE games')
        ..close();
      await refuses(path, BackupTrouble.damaged);
    });
  });

  test('when bringing it back fails halfway, what was there stays', () async {
    await learn(database, italian.chapters.first);
    final backup = await store.check((await store.write(_now)).path);
    await learn(database, italian.chapters.last);
    final before = await everything(database);
    // The last of the tables cannot be read any more.
    sqlite3.open(backup.path)
      ..execute('DROP TABLE own_lines')
      ..close();
    await expectLater(store.restore(backup), throwsA(anything));
    expect(await everything(database), before);
    // And the app goes on as if nothing had happened.
    await database.saveSetting('minutes', '20');
    await store.restore(await store.check((await store.write(_now)).path));
  });

  test('every database is marked as ours, new or upgraded', () async {
    Future<int> mark(AppDatabase database) async =>
        (await database.customSelect('PRAGMA application_id').getSingle()).data.values.single
            as int;
    expect(await mark(database), AppDatabase.applicationId);
    final old = await store.write(_now);
    sqlite3.open(old.path)
      ..execute('PRAGMA application_id = 0; PRAGMA user_version = 6;')
      ..close();
    final upgraded = AppDatabase(executor: NativeDatabase(old), courses: () async => [italian]);
    addTearDown(upgraded.close);
    expect(await mark(upgraded), AppDatabase.applicationId);
  });
}
