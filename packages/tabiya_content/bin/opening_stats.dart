import 'dart:convert';
import 'dart:io' as io;

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Counts opening moves in a stream of Lichess games.
///
///     curl -s URL | zstd -dc | dart run tabiya_content:opening_stats OUT.json [--min=60] [--plies=24]
///
/// Uses rated blitz, rapid and classical games between people. Moves are first counted by move
/// text, which is fast, and only the common lines are replayed to merge transpositions.
Future<void> main(List<String> args) async {
  int option(String name, int fallback) {
    final given = args.where((a) => a.startsWith('--$name=')).firstOrNull;
    return given == null ? fallback : int.parse(given.split('=')[1]);
  }

  final minimum = option('min', 60);
  final plies = option('plies', 24);
  final root = _Node();
  var games = 0, skipped = 0;
  var event = '', result = '';
  var white = 0, black = 0;
  var bot = false;

  final lines = io.stdin
      .transform(const Utf8Decoder(allowMalformed: true))
      .transform(const LineSplitter());
  try {
    await for (final line in lines) {
      if (line.startsWith('[')) {
        String value() => line.substring(line.indexOf('"') + 1, line.length - 2);
        if (line.startsWith('[Event ')) {
          event = value();
          bot = false;
        } else if (line.startsWith('[Result ')) {
          result = value();
        } else if (line.startsWith('[WhiteElo ')) {
          white = int.tryParse(value()) ?? 0;
        } else if (line.startsWith('[BlackElo ')) {
          black = int.tryParse(value()) ?? 0;
        } else if (line.endsWith('Title "BOT"]')) {
          bot = true;
        }
        continue;
      }
      if (!line.startsWith('1.')) continue;
      final timed =
          event.contains('Blitz') || event.contains('Rapid') || event.contains('Classical');
      final outcome = const {'1-0': 0, '1/2-1/2': 1, '0-1': 2}[result];
      // Players far apart in rating say little about either band.
      if (!timed ||
          bot ||
          outcome == null ||
          white == 0 ||
          black == 0 ||
          (white - black).abs() > 300) {
        skipped++;
        continue;
      }
      games++;
      final slot = RatingBand.of((white + black) / 2).index * 3 + outcome;
      var node = root;
      var depth = 0;
      for (final san in _moves(line)) {
        if (depth++ >= plies) break;
        // A branch is only opened under a position seen often, which keeps memory bounded.
        if (node.visits < 12 && !identical(node, root)) break;
        node = node.children[san] ??= _Node();
        node.visits++;
        node.counts[slot]++;
      }
    }
  } on FormatException catch (e) {
    // The download is cut at a byte limit, so the stream can end in the middle of a block.
    io.stderr.writeln('stream ended early: ${e.message}');
  }

  final positions = <String, Map<String, List<int>>>{};
  void walk(_Node node, Position position) {
    final here = positions[positionKey(position)] ??= {};
    for (final MapEntry(key: san, value: child) in node.children.entries) {
      if (child.visits < minimum ~/ 4) continue;
      final move = position.parseSan(san);
      if (move == null) continue;
      final counts = here[standardUci(position, move)] ??= List.filled(12, 0);
      for (var i = 0; i < 12; i++) {
        counts[i] += child.counts[i];
      }
      walk(child, position.playUnchecked(move));
    }
  }

  walk(root, Chess.initial);
  int total(List<int> counts) => counts.reduce((a, b) => a + b);
  positions.removeWhere((_, moves) {
    moves.removeWhere((_, counts) => total(counts) < minimum);
    return moves.isEmpty;
  });
  io.File(args.first).writeAsStringSync(jsonEncode({'games': games, 'positions': positions}));
  io.stdout.writeln('$games games counted, $skipped skipped, ${positions.length} positions kept');
}

class _Node {
  final Map<String, _Node> children = {};
  final List<int> counts = List.filled(12, 0);
  int visits = 0;
}

final _clockComment = RegExp(r'\{[^}]*\}');
final _moveNumber = RegExp(r'^\d+\.+');

/// The moves of a game's movetext, without clocks, numbers, marks or the result.
Iterable<String> _moves(String line) sync* {
  // Only the opening is needed, so the rest of a long game is never scanned.
  final head = line.length > 1400 ? line.substring(0, 1400) : line;
  for (final raw in head.replaceAll(_clockComment, ' ').split(' ')) {
    if (raw.isEmpty || raw.startsWith('{')) continue;
    var san = raw.replaceFirst(_moveNumber, '');
    if (san.isEmpty) continue;
    if (san == '1-0' || san == '0-1' || san.startsWith('1/2') || san == '*') return;
    while (san.endsWith('!') || san.endsWith('?')) {
      san = san.substring(0, san.length - 1);
    }
    yield san;
  }
}
