import 'dart:convert';
import 'dart:io' as io;
import 'dart:math';

/// Picks a balanced set of puzzles from the Lichess puzzle database.
///
///     curl -s URL | zstd -dc | dart run tabiya_content:pick_puzzles OUT.csv [--count=100000]
///
/// Half of each 100-point rating step is shared equally between themes, so that rare themes are
/// well stocked at every level. The other half is drawn at random.
Future<void> main(List<String> args) async {
  final count = int.parse(
    args.firstWhere((a) => a.startsWith('--count='), orElse: () => '--count=100000').split('=')[1],
  );
  const lowest = 400, highest = 2800, step = 100;
  const steps = (highest - lowest) ~/ step;
  final perStep = count ~/ steps;
  final random = Random(1);
  final general = List.generate(steps, (_) => _Reservoir(perStep * 2, random));
  final byTheme = List.generate(steps, (_) => <String, _Reservoir>{});
  var read = 0, good = 0;

  final lines = io.stdin.transform(utf8.decoder).transform(const LineSplitter());
  await for (final line in lines) {
    final cells = line.split(',');
    if (cells.length < 8 || cells[0] == 'PuzzleId') continue;
    read++;
    final rating = int.parse(cells[3]);
    final reliable =
        int.parse(cells[4]) <= 90 && int.parse(cells[5]) >= 88 && int.parse(cells[6]) >= 300;
    if (!reliable || rating < lowest || rating >= highest) continue;
    good++;
    final at = (rating - lowest) ~/ step;
    general[at].offer(line);
    for (final theme in cells[7].split(' ')) {
      if (_broad.contains(theme)) continue;
      (byTheme[at][theme] ??= _Reservoir(perStep ~/ 40, random)).offer(line);
    }
  }

  final picked = <String>{};
  for (var at = 0; at < steps; at++) {
    final here = <String>{};
    final themes = byTheme[at].values.toList();
    for (var i = 0; here.length < perStep ~/ 2; i++) {
      final open = themes.where((r) => i < r.items.length);
      if (open.isEmpty) break;
      here.addAll(open.map((r) => r.items[i]));
    }
    for (final line in general[at].items) {
      if (here.length >= perStep) break;
      here.add(line);
    }
    picked.addAll(here);
  }
  io.File(args.first).writeAsStringSync('${picked.join('\n')}\n');
  io.stdout.writeln('$read read, $good reliable, ${picked.length} picked');
}

/// Themes that describe length or phase, and so apply to almost every puzzle.
const _broad = {
  'short', 'long', 'veryLong', 'oneMove', 'middlegame', 'endgame', 'opening', 'crushing', //
  'advantage', 'equality', 'mate', 'master', 'masterVsMaster', 'superGM',
};

/// A fair random sample of a stream.
class _Reservoir {
  _Reservoir(this.capacity, this._random);
  final int capacity;
  final Random _random;
  final List<String> items = [];
  int _seen = 0;

  void offer(String item) {
    _seen++;
    if (items.length < capacity) {
      items.add(item);
    } else {
      final at = _random.nextInt(_seen);
      if (at < capacity) items[at] = item;
    }
  }
}
