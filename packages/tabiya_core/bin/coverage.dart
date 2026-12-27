import 'dart:convert';
import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';

/// Lists the replies people often play that a course does not teach an answer to.
///
///     dart run bin/coverage.dart [--top=N] file.pgn...
///
/// Percentages count from the position all chapters of the course share, with the learner playing
/// the taught moves. Needs `content/generated/authoring-stats.json` or `opening-stats.json`.
void main(List<String> args) {
  final files = args.where((a) => !a.startsWith('--')).toList();
  final top = int.parse(
    args.where((a) => a.startsWith('--top=')).firstOrNull?.split('=')[1] ?? '12',
  );
  final folder = '${File(files.first).parent.parent.path}/generated';
  final deep = File('$folder/authoring-stats.json');
  final source = deep.existsSync() ? deep : File('$folder/opening-stats.json');
  final stats =
      (jsonDecode(source.readAsStringSync()) as Map<String, dynamic>)['positions']
          as Map<String, dynamic>;

  for (final path in files) {
    final course = parseCourse(File(path).readAsStringSync()).course;
    if (course == null) {
      stdout.writeln('$path cannot be read');
      continue;
    }
    final taught = <String, Set<String>>{};
    for (final chapter in course.chapters) {
      for (final move in chapter.moves) {
        (taught[move.keyBefore] ??= {}).add(move.uci);
      }
    }
    final lines = [
      for (final c in course.chapters) [for (final m in c.moves) m.uci],
    ];
    var shared = 0;
    while (lines.every((l) => l.length > shared && l[shared] == lines.first[shared])) {
      shared++;
    }

    final holes = <(double, String)>[];
    var ends = 0.0;
    void walk(Position position, String line, double reach) {
      final key = positionKey(position);
      final known = taught[key];
      if (known == null) {
        ends += reach;
        return;
      }
      if (position.turn == course.side) {
        for (final uci in known) {
          final (next, text) = _play(position, uci, line);
          walk(next, text, reach / known.length);
        }
        return;
      }
      final counts = {
        for (final MapEntry(:key, :value)
            in (stats[key] as Map<String, dynamic>? ?? const {}).entries)
          key: (value as List<dynamic>).cast<int>().fold(0, (a, b) => a + b),
      };
      final all = counts.values.fold(0, (a, b) => a + b);
      for (final MapEntry(key: uci, value: count) in counts.entries) {
        final (next, text) = _play(position, uci, line);
        final standard = standardUci(position, Move.parse(uci)!);
        // Another move order may lead to a position that is taught elsewhere.
        if (known.contains(standard) || taught.containsKey(positionKey(next))) {
          walk(next, text, reach * count / all);
        } else {
          holes.add((reach * count / all, text));
        }
      }
    }

    var start = Chess.initial as Position;
    var opening = '';
    for (final uci in lines.first.take(shared)) {
      (start, opening) = _play(start, uci, opening);
    }
    walk(start, opening, 1);
    holes.sort((a, b) => b.$1.compareTo(a.$1));
    stdout.writeln(
      '${path.split('/').last}: from "${opening.trim()}", '
      '${(ends * 100).round()}% of games reach the end of a taught line',
    );
    for (final (reach, line) in holes.take(top)) {
      stdout.writeln('  ${(reach * 100).toStringAsFixed(1).padLeft(5)}%  ${line.trim()}');
    }
  }
}

(Position, String) _play(Position position, String uci, String line) {
  final (next, san) = position.makeSan(position.normalizeMove(Move.parse(uci)!));
  final number = position.turn == Side.white
      ? '${position.fullmoves}. '
      : line.isEmpty
      ? '${position.fullmoves}...'
      : '';
  return (next, '$line $number$san');
}
