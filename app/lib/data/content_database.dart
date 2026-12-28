import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:flutter/services.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';
import 'package:sqlite3/sqlite3.dart';
import 'package:tabiya_core/tabiya_core.dart';

class Puzzle {
  const Puzzle({required this.code, required this.fen, required this.moves, required this.rating});

  /// Its code on Lichess. Progress is saved under it, because it never changes.
  final String code;

  /// The position before the opponent's last move, which is the first of [moves].
  final String fen;
  final List<String> moves;
  final int rating;
}

/// An entry in the library of named openings.
class NamedOpening {
  const NamedOpening({required this.eco, required this.name, required this.moves});

  /// Its code in the Encyclopaedia of Chess Openings, such as `C50`.
  final String eco;
  final String name;
  final List<String> moves;
}

/// An opening with puzzles from its games, and the theme they are found under.
typedef PuzzleOpening = ({String name, String theme, int puzzles});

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

  /// Openings whose name or code contains [query], or whose moves begin with it. Shortest first.
  List<NamedOpening> searchOpenings(String query, {int limit = 60}) {
    String escape(String text) => text.replaceAllMapped(RegExp(r'[%_\\]'), (m) => '\\${m[0]}');
    final name = escape(searchText(query.trim()));
    final moves = escape(searchMoves(query.trim()));
    if (name.isEmpty) return const [];
    return [
      for (final row in _db.select(
        r"SELECT eco, name, moves FROM openings WHERE search LIKE ? ESCAPE '\' "
        r"OR line LIKE ? ESCAPE '\' ORDER BY length(moves), name LIMIT ?",
        ['%$name%', moves.isEmpty ? name : '$moves%', limit],
      ))
        NamedOpening(
          eco: row['eco'] as String,
          name: row['name'] as String,
          moves: (row['moves'] as String).split(' '),
        ),
    ];
  }

  /// What people play in a position, most popular first. Empty for rare positions.
  List<MoveStats> stats(String key) {
    final row = _db.select('SELECT moves FROM stats WHERE position = ?', [
      positionHash(key),
    ]).firstOrNull;
    return row == null ? const [] : unpackMoves(row['moves'] as Uint8List);
  }

  /// The puzzles that fit [course], if there are enough: those of the opening that at least two in five of
  /// its lines go through, and reach last.
  PuzzleOpening? puzzlesFor(Course course) {
    final puzzles = {for (final opening in puzzleOpenings()) opening.name: opening};
    final (lines, latest) = (<String, int>{}, <String, int>{});
    for (final chapter in course.chapters) {
      final reached = <String, int>{};
      for (final move in chapter.moves) {
        final name = openingName(move.keyAfter)?.split(':').first;
        if (puzzles.containsKey(name)) reached.putIfAbsent(name!, () => move.ply);
      }
      for (final MapEntry(key: name, value: ply) in reached.entries) {
        lines.update(name, (n) => n + 1, ifAbsent: () => 1);
        latest.update(name, (at) => max(at, ply), ifAbsent: () => ply);
      }
    }
    final fitting = [
      for (final MapEntry(key: name, value: count) in lines.entries)
        if (count * 5 >= course.chapters.length * 2) name,
    ]..sort((a, b) => latest[b]!.compareTo(latest[a]!));
    return puzzles[fitting.firstOrNull];
  }

  /// The openings that have puzzles of their own, most first.
  ///
  /// Puzzles name them without apostrophes and colons, so the list of openings gives the spelling.
  List<PuzzleOpening> puzzleOpenings() => _puzzleOpenings;

  /// Kept, because finding them takes a while and they never change.
  late final List<PuzzleOpening> _puzzleOpenings = _findPuzzleOpenings();

  List<PuzzleOpening> _findPuzzleOpenings({int atLeast = 40}) {
    final spelling = {
      for (final row in _db.select('SELECT DISTINCT name FROM openings'))
        (row['name'] as String).replaceAll(RegExp("['’:,.]"), ''): row['name'] as String,
    };
    return [
      for (final row in _db.select(
        'SELECT name, COUNT(*) AS n FROM puzzle_themes JOIN themes ON themes.id = theme '
        'WHERE name LIKE ? GROUP BY theme HAVING n >= ? ORDER BY n DESC, name',
        ['$_opening%', atLeast],
      ))
        if ((row['name'] as String).substring(_opening.length) case final name)
          (name: spelling[name] ?? name, theme: row['name'] as String, puzzles: row['n'] as int),
    ];
  }

  static const _opening = 'opening:';

  /// Puzzles by their codes, in no particular order.
  List<Puzzle> puzzlesByCode(Iterable<String> codes) => [
    for (final row in _db.select(
      'SELECT * FROM puzzles WHERE code IN (SELECT value FROM json_each(?))',
      [jsonEncode(codes.toList())],
    ))
      _puzzle(row),
  ];

  /// What a puzzle is about.
  Set<String> themesOf(Puzzle puzzle) => {
    // Naming every theme lets the database go straight to the rows, instead of reading them all.
    for (final row in _db.select(
      'SELECT name FROM puzzle_themes JOIN themes ON themes.id = theme '
      'WHERE theme IN (SELECT id FROM themes) AND puzzle_themes.rating = ? '
      'AND puzzle = (SELECT id FROM puzzles WHERE rating = ? AND code = ?)',
      [puzzle.rating, puzzle.rating, puzzle.code],
    ))
      row['name'] as String,
  };

  /// How often puzzles of each theme were solved, from the results of single puzzles by their code.
  List<ThemeResult> themeResults(Map<String, bool> results) {
    final (tried, solved) = (<String, int>{}, <String, int>{});
    for (final row in _db.select(
      // The themes go first: with one of them and a rating, their rows are found at once.
      'SELECT code, name FROM puzzles CROSS JOIN themes CROSS JOIN puzzle_themes '
      'WHERE code IN (SELECT value FROM json_each(?)) AND name NOT LIKE ? '
      'AND theme = themes.id AND puzzle_themes.rating = puzzles.rating AND puzzle = puzzles.id',
      [jsonEncode(results.keys.toList()), '$_opening%'],
    )) {
      final theme = row['name'] as String;
      tried.update(theme, (n) => n + 1, ifAbsent: () => 1);
      if (results[row['code']]!) solved.update(theme, (n) => n + 1, ifAbsent: () => 1);
    }
    return [
      for (final MapEntry(key: theme, value: count) in tried.entries)
        (theme: theme, solved: solved[theme] ?? 0, tried: count),
    ];
  }

  /// Random puzzles near [rating], optionally with one [theme], but none of those in [seen].
  ///
  /// Where a theme has too few near the rating, it looks further away.
  List<Puzzle> puzzles({
    required int rating,
    String? theme,
    int count = 10,
    int spread = 100,
    Set<String> seen = const {},
  }) {
    final without = jsonEncode(seen.toList());
    final rows = theme == null
        ? _db.select(
            'SELECT * FROM puzzles WHERE rating BETWEEN ? AND ? '
            'AND code NOT IN (SELECT value FROM json_each(?)) ORDER BY random() LIMIT ?',
            [rating - spread, rating + spread, without, count],
          )
        : _db.select(
            'SELECT puzzles.* FROM puzzle_themes JOIN puzzles ON puzzles.id = puzzle '
            'WHERE theme = (SELECT id FROM themes WHERE name = ?) '
            'AND puzzle_themes.rating BETWEEN ? AND ? '
            'AND code NOT IN (SELECT value FROM json_each(?)) ORDER BY random() LIMIT ?',
            [theme, rating - spread, rating + spread, without, count],
          );
    if (rows.length < count && spread < _widest) {
      return puzzles(rating: rating, theme: theme, count: count, spread: spread * 2, seen: seen);
    }
    return [for (final row in rows) _puzzle(row)];
  }

  /// From here the search covers every puzzle there is.
  static const _widest = 2400;

  static Puzzle _puzzle(Row row) => Puzzle(
    code: row['code'] as String,
    fen: row['fen'] as String,
    moves: (row['moves'] as String).split(' '),
    rating: row['rating'] as int,
  );

  void close() => _db.close();
}
