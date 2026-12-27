import 'dart:io';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya_core/tabiya_core.dart';

class Puzzle {
  const Puzzle({required this.id, required this.fen, required this.moves, required this.rating});

  final int id;

  /// The position before the opponent's last move, which is the first of [moves].
  final String fen;
  final List<String> moves;
  final int rating;
}

/// The read-only database of openings, opening statistics and puzzles.
class ContentDatabase {
  ContentDatabase(this._db);

  /// Copies the bundled database out of the app if needed, then opens it.
  static Future<ContentDatabase> open() async {
    final file = File(p.join((await getApplicationSupportDirectory()).path, 'content.db'));
    await install(await rootBundle.load('assets/content.db'), file);
    return ContentDatabase(sqlite3.open(file.path, mode: OpenMode.readOnly));
  }

  /// Writes [bundled] to [file], unless the same version is already there.
  static Future<void> install(ByteData bundled, File file) async {
    if (file.existsSync() && file.lengthSync() == bundled.lengthInBytes) {
      final reader = await file.open();
      await reader.setPosition(_versionAt);
      final installed = ByteData.sublistView(await reader.read(4));
      await reader.close();
      if (installed.getUint32(0) == bundled.getUint32(_versionAt)) return;
    }
    // Written beside the old file and then swapped, so a crash never leaves half a database.
    final partial = File('${file.path}.part');
    await partial.writeAsBytes(Uint8List.sublistView(bundled), flush: true);
    await partial.rename(file.path);
  }

  /// Where an SQLite file keeps the version number its author gave it.
  static const _versionAt = 60;

  final Database _db;

  /// The name of the opening at [key], if this exact position has one.
  String? openingName(String key) =>
      _db.select('SELECT name FROM openings WHERE position = ?', [
            positionHash(key),
          ]).firstOrNull?['name']
          as String?;

  /// What people play in a position, most popular first. Empty for rare positions.
  List<MoveStats> stats(String key) {
    final row = _db.select('SELECT moves FROM stats WHERE position = ?', [
      positionHash(key),
    ]).firstOrNull;
    return row == null ? const [] : unpackMoves(row['moves'] as Uint8List);
  }

  /// Random puzzles near [rating], optionally with one [theme].
  List<Puzzle> puzzles({required int rating, String? theme, int count = 10, int spread = 100}) {
    final rows = theme == null
        ? _db.select(
            'SELECT * FROM puzzles WHERE rating BETWEEN ? AND ? ORDER BY random() LIMIT ?',
            [rating - spread, rating + spread, count],
          )
        : _db.select(
            'SELECT puzzles.* FROM puzzle_themes JOIN puzzles ON puzzles.id = puzzle '
            'WHERE theme = (SELECT id FROM themes WHERE name = ?) '
            'AND puzzle_themes.rating BETWEEN ? AND ? ORDER BY random() LIMIT ?',
            [theme, rating - spread, rating + spread, count],
          );
    return [
      for (final row in rows)
        Puzzle(
          id: row['id'] as int,
          fen: row['fen'] as String,
          moves: (row['moves'] as String).split(' '),
          rating: row['rating'] as int,
        ),
    ];
  }

  void close() => _db.close();
}
