import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;

/// Prints bundled puzzles as `find` steps, to choose lesson positions from.
///
///     dart run tabiya_core:scout_puzzles THEME LOWEST HIGHEST [COUNT] [--pieces=N] [--moves=N]
///
/// `--pieces` limits how many pieces are on the board, `--moves` how many the learner makes. The
/// simplest boards come first, because they show an idea best.
void main(List<String> args) {
  int? option(String name) => switch (args.where((a) => a.startsWith('--$name=')).firstOrNull) {
    final given? => int.parse(given.split('=')[1]),
    null => null,
  };
  final [theme, lowest, highest, ...rest] = args.where((a) => !a.startsWith('--')).toList();
  final (low, high) = (int.parse(lowest), int.parse(highest));
  final (pieces, moves) = (option('pieces') ?? 32, option('moves'));

  final found = <(int, String)>[];
  for (final line in File('../../content/generated/puzzles.csv').readAsLinesSync()) {
    final cells = line.split(',');
    final rating = int.parse(cells[3]);
    final played = cells[2].split(' ');
    if (rating < low || rating > high || !cells[7].split(' ').contains(theme)) continue;
    if (moves != null && played.length != moves * 2) continue;
    Position at = Chess.fromSetup(Setup.parseFen(cells[1]));
    at = at.play(at.normalizeMove(Move.parse(played.first)!));
    final size = at.board.occupied.size;
    if (size > pieces) continue;
    final fen = at.fen;
    final solution = <String>[];
    for (final uci in played.skip(1)) {
      final (after, san) = at.makeSan(at.normalizeMove(Move.parse(uci)!));
      solution.add(san);
      at = after;
    }
    found.add((
      size,
      '// $rating, $size pieces, ${cells[7]}\n## find\nfen: $fen\nline: ${solution.join(' ')}\n'
          'from: ${cells[0]}\n',
    ));
  }
  found.sort((a, b) => a.$1.compareTo(b.$1));
  final count = rest.isEmpty ? 10 : int.parse(rest.first);
  stdout.writeln('${found.length} found');
  found.take(count).forEach((puzzle) => stdout.writeln(puzzle.$2));
}
