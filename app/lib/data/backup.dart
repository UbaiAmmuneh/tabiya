import 'dart:io';
import 'dart:isolate';

import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart' show OpenMode, SqliteException, sqlite3;
import 'package:tabiya_core/tabiya_core.dart';

import 'database.dart';
import 'providers.dart';

/// Why a file cannot be taken as a copy.
enum BackupTrouble { other, damaged, newer }

class BackupException implements Exception {
  const BackupException(this.trouble);

  final BackupTrouble trouble;

  @override
  String toString() => 'BackupException: ${trouble.name}';
}

/// A copy that was checked and can be restored.
typedef Backup = ({
  String path,
  DateTime? lastUsed,
  int lines,
  int lessons,
  int games,
  int puzzles,
});

/// Writes everything the learner has done into one file, and reads it back.
class BackupStore {
  const BackupStore(this._database, {required this.courses, required this.folder});

  final AppDatabase _database;
  final Future<List<Course>> Function() courses;

  /// Where files are kept while they are worked on.
  final Future<Directory> Function() folder;

  /// Writes a copy named after the day.
  Future<File> write(DateTime now) async {
    final place = await _freshFolder();
    final day = now.toIso8601String().substring(0, 10);
    final file = File(p.join(place.path, 'Tabiya $day.db'));
    await _database.customStatement('VACUUM INTO ?', [file.path]);
    return file;
  }

  /// An empty folder for the file to be chosen. What was there is no longer needed.
  Future<Directory> _freshFolder() async {
    final place = Directory(p.join((await folder()).path, 'backup'));
    if (place.existsSync()) place.deleteSync(recursive: true);
    return place..createSync(recursive: true);
  }

  Future<String> folderToRead() async => (await _freshFolder()).path;

  /// Leaves nothing behind that takes up room.
  Future<void> tidy() async {
    final place = Directory(p.join((await folder()).path, 'backup'));
    if (place.existsSync()) await place.delete(recursive: true);
  }

  /// Looks into the file at [path], which is ours to change, and brings it up to date.
  ///
  /// Throws a [BackupException] when it cannot be used. What the learner has now is not touched.
  Future<Backup> check(String path) async {
    final trouble = await Isolate.run(() => _troubleIn(path));
    if (trouble != null) throw BackupException(trouble);
    final copy = AppDatabase(
      executor: NativeDatabase.createInBackground(File(path)),
      courses: courses,
    );
    try {
      Future<int> count(String of) async =>
          (await copy.customSelect('SELECT count(*) AS n FROM $of').getSingle()).read<int>('n');
      // Reads every table that will be copied, so a missing one shows now and not halfway.
      for (final table in copy.allTables) {
        await copy.customSelect(_select(table, from: 'main', limit: 1)).get();
      }
      final days = await copy.watchPracticeDays().first;
      return (
        path: path,
        lastUsed: days.isEmpty ? null : days.reduce((a, b) => a.isAfter(b) ? a : b),
        lines: await count('learned_chapters'),
        lessons: await count('lesson_results'),
        games: await count('games WHERE ending IS NOT NULL'),
        puzzles: await count('(SELECT DISTINCT puzzle FROM puzzle_attempts WHERE correct)'),
      );
    } on Object {
      throw const BackupException(BackupTrouble.damaged);
    } finally {
      await copy.close();
    }
  }

  static BackupTrouble? _troubleIn(String path) {
    try {
      final file = sqlite3.open(path, mode: OpenMode.readOnly);
      try {
        int number(String pragma) => file.select('PRAGMA $pragma').single.values.single! as int;
        if (number('application_id') != AppDatabase.applicationId) return BackupTrouble.other;
        if (number('user_version') > AppDatabase.currentVersion) return BackupTrouble.newer;
        final sound = file.select('PRAGMA integrity_check').first.values.single;
        return sound == 'ok' ? null : BackupTrouble.damaged;
      } finally {
        file.close();
      }
    } on SqliteException catch (error) {
      // 26 means that the file is no database at all.
      return error.resultCode == 26 ? BackupTrouble.other : BackupTrouble.damaged;
    }
  }

  /// Puts what is in [backup] in place of everything the learner has now.
  ///
  /// All or nothing: when anything goes wrong on the way, what was there stays.
  Future<void> restore(Backup backup) async {
    await _database.customStatement('ATTACH DATABASE ? AS saved', [backup.path]);
    try {
      await _database.transaction(() async {
        for (final table in _database.allTables) {
          final name = table.actualTableName;
          await _database.customStatement('DELETE FROM main."$name"');
          await _database.customStatement(
            'INSERT INTO main."$name" (${_columns(table)}) ${_select(table, from: 'saved')}',
          );
        }
        // Numbers that were given once are not given again, also after deleting.
        await _database.customStatement('DELETE FROM main.sqlite_sequence');
        await _database.customStatement(
          'INSERT INTO main.sqlite_sequence SELECT * FROM saved.sqlite_sequence',
        );
      });
    } finally {
      await _database.customStatement('DETACH DATABASE saved');
    }
    _database.markTablesUpdated(_database.allTables);
  }

  // By name, because a table that was changed over the years has its columns in another order.
  static String _columns(TableInfo<Table, Object?> table) =>
      table.$columns.map((column) => '"${column.name}"').join(', ');

  static String _select(TableInfo<Table, Object?> table, {required String from, int? limit}) =>
      'SELECT ${_columns(table)} FROM $from."${table.actualTableName}"'
      '${limit == null ? '' : ' LIMIT $limit'}';
}

final backupProvider = Provider(
  (ref) => BackupStore(
    ref.watch(databaseProvider),
    courses: () => ref.read(bundledCoursesProvider.future),
    folder: getTemporaryDirectory,
  ),
);
