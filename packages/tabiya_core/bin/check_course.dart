import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:tabiya_core/process_engine.dart';

/// Checks course files: structure and claims always, engine soundness with `--engine`.
///
///     dart run tabiya_core:check_course [--engine] [--nodes=N] [--engines=N] file.pgn...
///
/// Engine results are kept in `content/.engine-cache.json`, so only new positions are searched. A second
/// check waits for the first.
Future<void> main(List<String> args) async {
  int number(String name, int fallback) {
    final given = args.where((a) => a.startsWith('--$name=')).firstOrNull;
    return given == null ? fallback : int.parse(given.split('=')[1]);
  }

  final files = args.where((a) => !a.startsWith('--')).toList();
  final results = {for (final path in files) path: parseCourse(File(path).readAsStringSync())};
  _Evaluations? evaluations;
  if (args.contains('--engine')) {
    final content = File(files.first).parent.parent.path;
    // One check at a time: they share the saved results, and all of them want the whole processor.
    final turn = File('$content/.engine-cache.lock').openSync(mode: FileMode.write);
    await turn.lock(FileLock.blockingExclusive);
    evaluations = _Evaluations(File('$content/.engine-cache.json'), number('nodes', 400000));
    await evaluations.search({
      for (final result in results.values)
        if (result.course != null) ..._positions(result.course!),
    }, number('engines', 6));
  }

  var failed = false;
  final together = checkTogether([for (final r in results.values) ?r.course]);
  together.forEach(stdout.writeln);
  failed |= together.isNotEmpty;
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
    ..._planKeys(chapter),
    for (final move in chapter.moves) ...{
      if (move.mover == course.side) ...{move.keyBefore, move.keyAfter},
      for (final other in move.alternatives) ...{other.keyBefore, other.keyAfter},
      if (move.threat != null) ..._threatKeys(move),
    },
  },
};

/// The end of a chapter with the learner to move again, and after each plan's first move.
Set<String> _planKeys(Chapter chapter) {
  final free = _free(chapter);
  if (free == null) return const {};
  return {
    positionKey(free),
    for (final uci in [
      if (chapter.planMoves.isNotEmpty) chapter.planMoves.first,
      ...chapter.wrongPlans.map((p) => p.uci),
    ])
      _after(free, uci),
  };
}

Position? _free(Chapter chapter) {
  final end = chapter.end;
  return end.turn == chapter.side ? end : passTurn(end);
}

String _after(Position position, String uci) =>
    positionKey(position.play(position.normalizeMove(Move.parse(uci)!)));

/// The position the learner has to answer, the same with the opponent to move, and after the
/// threat has been carried out.
List<String> _threatKeys(CourseMove move) {
  final again = passTurn(Chess.fromSetup(Setup.parseFen(move.fenAfter)))!;
  return [move.keyAfter, positionKey(again), _after(again, move.threat!.uci)];
}

/// Whether [uci] is the engine's own choice, so that its loss is zero whatever a second search says.
bool _isBest(Position position, String uci, _Evaluation evaluation) {
  final best = Move.parse(evaluation.best ?? '');
  return best != null && position.normalizeMove(best) == position.normalizeMove(Move.parse(uci)!);
}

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

  final seen = <String>{};
  for (final chapter in course.chapters) {
    final limit = chapter.risky ? 110 : 60;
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
    for (final move in chapter.moves.where((m) => m.threat != null)) {
      final where = '${chapter.id} ${move.numbered}';
      if (!seen.add('threat ${move.keyAfter}')) continue;
      final [now, again, done] = _threatKeys(move);
      final best = evaluations[again].value;
      final carriedOut = -evaluations[done].value;
      // What the opponent gains by moving twice, compared with the learner answering well.
      final gain = carriedOut + evaluations[now].value;
      final position = Chess.fromSetup(Setup.parseFen(fenFromKey(again)));
      final isBest = _isBest(position, move.threat!.uci, evaluations[again]);
      if (gain < 70 || (!isBest && best - carriedOut > 40)) {
        final san = position.makeSan(Move.parse(evaluations[again].best!)!).$2;
        issues.add(
          CourseIssue(where, 'threat ${move.threat!.san} gains ${gain}cp, best is $san by $best'),
        );
      }
    }
    final free = _free(chapter);
    if (free != null) {
      final best = evaluations[positionKey(free)];
      int loss(String uci) =>
          _isBest(free, uci, best) ? 0 : best.value + evaluations[_after(free, uci)].value;
      final preferred = free.makeSan(free.normalizeMove(Move.parse(best.best!)!)).$2;
      if (chapter.planMoves.isNotEmpty && loss(chapter.planMoves.first) > 60) {
        issues.add(
          CourseIssue(
            chapter.id,
            'the plan loses ${loss(chapter.planMoves.first)}cp, engine prefers $preferred',
          ),
        );
      }
      // Two searches of a lopsided position can differ by a pawn or more, so there a plan has to
      // lose more before calling it wrong is safe.
      final needed = min(150, 50 + max(0, best.value.abs() - 200) ~/ 3);
      for (final plan in chapter.wrongPlans) {
        if (loss(plan.uci) >= needed) continue;
        issues.add(
          CourseIssue(
            chapter.id,
            'wrong plan ${plan.uci} only loses ${loss(plan.uci)}cp of the $needed needed',
          ),
        );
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
