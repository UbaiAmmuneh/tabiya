import 'dart:convert';
import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:tabiya_core/process_engine.dart';

/// Checks course files: structure and claims always, engine soundness with `--engine`.
///
///     dart run tabiya_core:check_course [--engine] [--nodes=N] [--engines=N] file.pgn...
///
/// Engine results are kept in `content/.engine-cache.json`, so only new positions are searched.
Future<void> main(List<String> args) async {
  int number(String name, int fallback) {
    final given = args.where((a) => a.startsWith('--$name=')).firstOrNull;
    return given == null ? fallback : int.parse(given.split('=')[1]);
  }

  final files = args.where((a) => !a.startsWith('--')).toList();
  final results = {for (final path in files) path: parseCourse(File(path).readAsStringSync())};
  _Evaluations? evaluations;
  if (args.contains('--engine')) {
    evaluations = _Evaluations(
      File('${File(files.first).parent.parent.path}/.engine-cache.json'),
      number('nodes', 1000000),
    );
    await evaluations.search({
      for (final result in results.values)
        if (result.course != null) ..._positions(result.course!),
    }, number('engines', 4));
  }

  var failed = false;
  for (final MapEntry(key: path, value: parsed) in results.entries) {
    final issues = [...parsed.issues];
    final notes = <String>[];
    final course = parsed.course;
    if (course != null && evaluations != null) _soundness(course, evaluations, issues, notes);
    failed |= issues.isNotEmpty;
    stdout.writeln(
      '${issues.isEmpty ? 'OK  ' : 'FAIL'} ${path.split('/').last}: '
      '${course?.chapters.length ?? 0} chapters, ${course?.cards.length ?? 0} cards',
    );
    issues.forEach(stdout.writeln);
    if (args.contains('--notes')) notes.forEach(stdout.writeln);
  }
  exitCode = failed ? 1 : 0;
}

/// Every position whose evaluation the soundness rules need.
Set<String> _positions(Course course) => {
  for (final chapter in course.chapters) ...{
    chapter.moves.last.keyAfter,
    for (final move in chapter.moves) ...{
      if (move.mover == course.side) ...{move.keyBefore, move.keyAfter},
      for (final other in move.alternatives) ...{other.keyBefore, other.keyAfter},
    },
  },
};

typedef _Evaluation = ({int value, String? best});

/// Stockfish results by position, from the side to move's point of view.
class _Evaluations {
  _Evaluations(this._file, this.nodes) {
    if (!_file.existsSync()) return;
    final saved = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
    // Results from a different search effort are not comparable.
    if (saved['nodes'] != nodes) return;
    for (final MapEntry(:key, :value) in (saved['positions'] as Map<String, dynamic>).entries) {
      final [score, best] = value as List<dynamic>;
      _known[key] = (value: score as int, best: best as String?);
    }
  }

  final File _file;
  final int nodes;
  final Map<String, _Evaluation> _known = {};

  _Evaluation operator [](String key) => _known[key]!;

  Future<void> search(Set<String> wanted, int engines) async {
    final todo = wanted.where((key) => !_known.containsKey(key)).toList();
    stdout.writeln('engine: ${todo.length} new positions, ${wanted.length - todo.length} cached');
    if (todo.isEmpty) return;
    await Future.wait([
      for (var i = 0; i < engines && i < todo.length; i++)
        () async {
          final engine = UciEngine(await ProcessTransport.start('stockfish'));
          while (todo.isNotEmpty) {
            final key = todo.removeLast();
            final result = await engine.search(
              startFen: fenFromKey(key),
              limit: SearchLimit(nodes: nodes),
              options: const {'Threads': '1', 'Hash': '64'},
            );
            final position = Chess.fromSetup(Setup.parseFen(fenFromKey(key)));
            _known[key] = (
              value: result.lines.firstOrNull?.score.value ?? (position.isCheckmate ? -100000 : 0),
              best: result.bestMove,
            );
          }
          await engine.dispose();
        }(),
    ]);
    final keys = _known.keys.toList()..sort();
    _file.writeAsStringSync(
      jsonEncode({
        'nodes': nodes,
        'positions': {
          for (final key in keys) key: [_known[key]!.value, _known[key]!.best],
        },
      }),
    );
  }
}

void _soundness(
  Course course,
  _Evaluations evaluations,
  List<CourseIssue> issues,
  List<String> notes,
) {
  /// Centipawns given up by [move], from its mover's point of view.
  (int loss, int value, String best) lossOf(CourseMove move) {
    final before = evaluations[move.keyBefore];
    final played = -evaluations[move.keyAfter].value;
    final best = Move.parse(before.best ?? '');
    final position = move.before;
    final san = best == null ? '-' : position.makeSan(position.normalizeMove(best)).$2;
    return (move.uci == before.best ? 0 : before.value - played, played, san);
  }

  final risky = course.summary.toLowerCase().contains('gambit');
  final limit = risky ? 110 : 60;
  final seen = <String>{};
  for (final chapter in course.chapters) {
    for (final move in chapter.moves) {
      final where = '${chapter.id} ${move.numbered}';
      if (move.mover == course.side && seen.add('${move.keyBefore}>${move.uci}')) {
        final (loss, value, best) = lossOf(move);
        if (loss > limit) {
          issues.add(CourseIssue(where, 'unsound: loses ${loss}cp, engine prefers $best'));
        } else if (loss > 30) {
          notes.add('  note $where gives up ${loss}cp (now ${value}cp), engine prefers $best');
        }
      }
      for (final other in move.alternatives) {
        if (!seen.add('${other.keyBefore}>${other.uci}')) continue;
        final (loss, value, best) = lossOf(other);
        final at = '${chapter.id} ${other.numbered} (sideline)';
        if (other.verdict == MoveVerdict.mistake && loss < 70) {
          issues.add(CourseIssue(at, 'marked a mistake but only loses ${loss}cp'));
        } else if (other.verdict == MoveVerdict.alternative && loss > 90) {
          issues.add(CourseIssue(at, 'called good but loses ${loss}cp, engine prefers $best'));
        } else {
          notes.add('  note $at: loss ${loss}cp, now ${value}cp');
        }
      }
    }
    final end = evaluations[chapter.moves.last.keyAfter].value;
    final forUs = chapter.moves.last.mover == course.side ? -end : end;
    notes.add('  end  ${chapter.id}: ${forUs}cp for the learner');
    if (chapter.kind == ChapterKind.punish && forUs < 60) {
      issues.add(
        CourseIssue(chapter.id, 'a punish chapter should end clearly better (${forUs}cp)'),
      );
    }
  }
}
