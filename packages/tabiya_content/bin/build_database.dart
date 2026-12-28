import 'dart:convert';
import 'dart:io' as io;

import 'package:dartchess/dartchess.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Packs openings, opening statistics and puzzles into the database the app ships.
///
///     dart run tabiya_content:build_database CONTENT_DIR OUT.db
void main(List<String> args) {
  final [content, out] = args;
  final file = io.File(out);
  if (file.existsSync()) file.deleteSync();
  final db = sqlite3.open(out)
    ..execute('PRAGMA page_size = 4096')
    ..execute('''
      CREATE TABLE openings (position INTEGER PRIMARY KEY, eco TEXT NOT NULL, name TEXT NOT NULL,
        moves TEXT NOT NULL, search TEXT NOT NULL, line TEXT NOT NULL);
      CREATE TABLE stats (position INTEGER PRIMARY KEY, moves BLOB NOT NULL);
      CREATE TABLE themes (id INTEGER PRIMARY KEY, name TEXT NOT NULL UNIQUE);
      CREATE TABLE puzzles (id INTEGER PRIMARY KEY, code TEXT NOT NULL, fen TEXT NOT NULL,
        moves TEXT NOT NULL, rating INTEGER NOT NULL);
      CREATE INDEX puzzles_by_rating ON puzzles (rating);
      CREATE TABLE puzzle_themes (theme INTEGER NOT NULL, rating INTEGER NOT NULL,
        puzzle INTEGER NOT NULL, PRIMARY KEY (theme, rating, puzzle)) WITHOUT ROWID;
      BEGIN;
    ''');

  final names = _openings(db, io.Directory('$content/names'));
  final positions = _stats(db, io.File('$content/generated/opening-stats.json'));
  final puzzles = _puzzles(db, io.File('$content/generated/puzzles.csv'));
  db
    ..execute('COMMIT')
    ..execute('PRAGMA user_version = ${_version(content)}')
    ..execute('VACUUM')
    ..close();
  final megabytes = (file.lengthSync() / 1e6).toStringAsFixed(1);
  io.stdout.writeln('$names openings, $positions positions, $puzzles puzzles, $megabytes MB');
}

/// Raise this when the tables change, so that installed copies are replaced.
const _layout = 3;

/// A number that changes whenever any source file does. The app compares it to know when to replace
/// its copy: the file's size is no help, because SQLite rounds that up to whole pages.
int _version(String content) {
  final files = [
    ...io.Directory('$content/names').listSync().whereType<io.File>(),
    io.File('$content/generated/opening-stats.json'),
    io.File('$content/generated/puzzles.csv'),
  ]..sort((a, b) => a.path.compareTo(b.path));
  var hash = 0x811c9dc5 ^ _layout;
  for (final file in files) {
    for (final byte in file.readAsBytesSync()) {
      hash = ((hash ^ byte) * 0x01000193) & 0xffffffff;
    }
  }
  return hash & 0x7fffffff;
}

int _openings(Database db, io.Directory folder) {
  final insert = db.prepare('INSERT OR IGNORE INTO openings VALUES (?, ?, ?, ?, ?, ?)');
  final files = folder.listSync().whereType<io.File>().toList()
    ..sort((a, b) => a.path.compareTo(b.path));
  for (final file in files.where((f) => f.path.endsWith('.tsv'))) {
    for (final line in file.readAsLinesSync().skip(1)) {
      final [eco, name, pgn] = line.split('\t');
      Position position = Chess.initial;
      final moves = <String>[];
      for (final word in pgn.split(' ')) {
        if (word.endsWith('.')) continue;
        final move = position.parseSan(word);
        if (move == null) throw FormatException('illegal move $word in $name');
        moves.add(standardUci(position, move));
        position = position.playUnchecked(move);
      }
      insert.execute([
        positionHash(positionKey(position)),
        eco,
        name,
        moves.join(' '),
        searchText('$eco $name'),
        searchMoves(pgn),
      ]);
    }
  }
  return db.select('SELECT count(*) AS n FROM openings').first['n'] as int;
}

int _stats(Database db, io.File file) {
  final insert = db.prepare('INSERT INTO stats VALUES (?, ?)');
  final data = jsonDecode(file.readAsStringSync()) as Map<String, dynamic>;
  final positions = data['positions'] as Map<String, dynamic>;
  for (final MapEntry(:key, :value) in positions.entries) {
    final moves = [
      for (final MapEntry(key: uci, value: counts) in (value as Map<String, dynamic>).entries)
        MoveStats(uci, [
          for (var band = 0; band < RatingBand.values.length; band++)
            MoveCount(
              (counts as List<dynamic>)[band * 3] as int,
              counts[band * 3 + 1] as int,
              counts[band * 3 + 2] as int,
            ),
        ]),
    ]..sort((a, b) => b.total - a.total);
    // Two different positions with one hash would fail here, not mix silently.
    insert.execute([positionHash(key), packMoves(moves)]);
  }
  return positions.length;
}

int _puzzles(Database db, io.File file) {
  final themes = <String, int>{};
  final addTheme = db.prepare('INSERT INTO themes VALUES (?, ?)');
  final addPuzzle = db.prepare('INSERT INTO puzzles VALUES (?, ?, ?, ?, ?)');
  final link = db.prepare('INSERT INTO puzzle_themes VALUES (?, ?, ?)');
  var id = 0;
  for (final line in file.readAsLinesSync()) {
    final cells = line.split(',');
    final [code, fen, moves, rating] = cells.sublist(0, 4);
    addPuzzle.execute([++id, code, fen, moves, int.parse(rating)]);
    // A puzzle from an opening is found by its name too. The first tag is the family, such as
    // `Sicilian_Defense`, and the others are its variations.
    final family = cells.length > 9 ? cells[9].split(' ').first : '';
    for (final theme in {
      ...cells[7].split(' '),
      if (family.isNotEmpty) 'opening:${family.replaceAll('_', ' ')}',
    }) {
      if (theme.isEmpty) continue;
      final number = themes.putIfAbsent(theme, () {
        addTheme.execute([themes.length + 1, theme]);
        return themes.length + 1;
      });
      link.execute([number, int.parse(rating), id]);
    }
  }
  return id;
}
