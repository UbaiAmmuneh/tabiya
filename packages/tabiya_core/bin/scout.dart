import 'dart:convert';
import 'dart:io' as io;

import 'package:dartchess/dartchess.dart';
import 'package:tabiya_core/process_engine.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'src/turns.dart';

/// Shows the facts needed to write a chapter: how common each reply is, what the opponent
/// threatens, which moves are mistakes, and which plans are good or bad at the end.
///
///     dart run tabiya_core:scout white "e4 e5 Nf3 Nc6 Bc4 Bc5" ...
///
/// Uses the full desktop Stockfish on purpose. Lessons deserve the strongest check there is.
Future<void> main(List<String> args) async {
  final side = Side.values.byName(args.first);
  // A deeper count, made only for writing lessons, when there is one.
  const folder = '../../content/generated';
  final deep = io.File('$folder/authoring-stats.json');
  final counted = deep.existsSync() ? deep : io.File('$folder/opening-stats.json');
  final stats =
      (jsonDecode(counted.readAsStringSync()) as Map<String, dynamic>)['positions']
          as Map<String, dynamic>;
  final names = <String, String>{};
  for (final file in io.Directory('../../content/names').listSync().whereType<io.File>()) {
    for (final line in file.readAsLinesSync().skip(1)) {
      final [_, name, moves] = line.split('\t');
      Position p = Chess.initial;
      for (final word in moves.split(' ').where((w) => !w.endsWith('.'))) {
        p = p.play(p.parseSan(word)!);
      }
      names[positionKey(p)] = name;
    }
  }

  final jobs = <String, int>{};
  final lines = [for (final text in args.skip(1)) _positions(text)];
  Position? idle(Position p) => p.turn == side ? p : passTurn(p);
  for (final line in lines) {
    for (final (p, _) in line) {
      // Our choices and the opponent's threats need a few moves each.
      if (p.turn == side && p.fullmoves > 1) {
        jobs[positionKey(p)] = 7;
        final threat = passTurn(p);
        if (threat != null) jobs[positionKey(threat)] = 1;
      }
    }
    final end = idle(line.last.$1);
    if (end != null) jobs[positionKey(end)] = 60;
  }
  final cacheFile = io.File('../../content/.scout-cache.json');
  var cache = <String, dynamic>{};
  final found = <String, List<EngineLine>>{};
  List<MapEntry<String, int>> missing() {
    if (cacheFile.existsSync()) {
      cache = jsonDecode(cacheFile.readAsStringSync()) as Map<String, dynamic>;
    }
    final todo = <MapEntry<String, int>>[];
    for (final job in jobs.entries) {
      final saved = cache['${job.value}|${job.key}'] as List<dynamic>?;
      if (saved == null) {
        todo.add(job);
      } else {
        found[job.key] = [
          for (final line in saved.cast<List<dynamic>>())
            EngineLine(
              rank: 1,
              depth: 0,
              score: Score.centipawns(line[1] as int),
              moves: [line[0] as String],
            ),
        ];
      }
    }
    return todo;
  }

  Future<void> search(List<MapEntry<String, int>> todo) async {
    await Future.wait([
      for (var i = 0; i < 6 && i < todo.length; i++)
        () async {
          final engine = UciEngine(await ProcessTransport.start('stockfish'));
          while (todo.isNotEmpty) {
            final MapEntry(:key, :value) = todo.removeLast();
            final result = await engine.search(
              startFen: fenFromKey(key),
              limit: SearchLimit(nodes: const {1: 150000, 7: 400000}[value] ?? 600000),
              options: {'Threads': '1', 'Hash': '64', 'MultiPV': '$value'},
            );
            found[key] = result.lines;
            cache['$value|$key'] = [
              for (final line in result.lines) [line.moves.first, line.score.value],
            ];
          }
          await engine.dispose();
        }(),
    ]);

    // In one step, so that nobody ever reads half a file.
    io.File('${cacheFile.path}.new')
      ..writeAsStringSync(jsonEncode(cache))
      ..renameSync(cacheFile.path);
  }

  await takeTurns(io.File('../../content/.engine.lock'), missing: missing, search: search);

  String san(Position p, String uci) => p.makeSan(p.normalizeMove(Move.parse(uci)!)).$2;
  final shown = <String>{};
  for (final (n, line) in lines.indexed) {
    io.stdout.writeln('\n=== ${args[n + 1]}');
    for (final (i, (p, played)) in line.indexed) {
      final key = positionKey(p);
      if (played == null || !shown.add('$key$played')) continue;
      final counts = stats[key] as Map<String, dynamic>?;
      int total(dynamic v) => (v as List).fold(0, (a, b) => a + (b as int));
      if (p.turn != side) {
        final all = counts?.values.fold(0, (a, v) => a + total(v)) ?? 0;
        final top = (counts?.entries.toList() ?? [])
          ..sort((a, b) => total(b.value) - total(a.value));
        final shares = [
          for (final e in top.take(6)) '${san(p, e.key)} ${(100 * total(e.value) / all).round()}',
        ];
        io.stdout.writeln('${_number(i)}${san(p, played)}   % of $all: ${shares.join(', ')}');
        final next = line[i + 1].$1;
        final free = passTurn(next);
        final now = found[positionKey(next)]?.firstOrNull;
        final threat = free == null ? null : found[positionKey(free)]?.firstOrNull;
        if (now != null && threat != null && threat.score.value + now.score.value > 70) {
          io.stdout.writeln(
            '      threat ${san(free!, threat.moves.first)}'
            ' (+${threat.score.value + now.score.value})',
          );
        }
      } else {
        final options = found[key];
        final best = options?.firstOrNull?.score.value;
        io.stdout.writeln(
          '${_number(i)}${san(p, played)}'
          '${best == null ? '' : '   eval $best: ${options!.map((l) => '${san(p, l.moves.first)}'
                    '${l.score.value == best ? '' : '-${best - l.score.value}'}').join(' ')}'}',
        );
      }
    }
    final last = line.last.$1;
    final name = [for (final (p, _) in line) names[positionKey(p)]].nonNulls.lastOrNull;
    final end = idle(last);
    io.stdout.writeln('   name: $name');
    if (end == null) {
      io.stdout.writeln('   ends in check');
      continue;
    }
    final plans = found[positionKey(end)]!;
    final best = plans.first.score.value;
    String show(EngineLine l) => '${san(end, l.moves.first)}-${best - l.score.value}';
    final good = plans.take(6).map(show).join(' ');
    final poor = plans
        .where((l) => best - l.score.value >= 50 && best - l.score.value < 400)
        .take(16)
        .map(show)
        .join(' ');
    io.stdout.writeln('   plans from $best: $good   poor: $poor');
  }
}

String _number(int ply) => '${ply ~/ 2 + 1}${ply.isEven ? '. ' : '...'}';

/// Every position of a line with the move played there. The last has none.
List<(Position, String?)> _positions(String text) {
  Position p = Chess.initial;
  final result = <(Position, String?)>[];
  for (final word in text.split(' ').where((w) => w.isNotEmpty)) {
    final move = p.parseSan(word);
    if (move == null) throw ArgumentError('$word cannot be played in "$text"');
    result.add((p, standardUci(p, move)));
    p = p.play(move);
  }
  return result..add((p, null));
}
