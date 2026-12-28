import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:tabiya_core/process_engine.dart';

import 'src/results_file.dart';
import 'src/turns.dart';

/// Checks course files: structure and claims always, engine soundness with `--engine`.
///
///     dart run tabiya_core:check_course [--engine] [--nodes=N] [--engines=N] file.pgn...
///
/// Engine results are kept in `content/.engine-cache.json`, so only new positions are searched. Checks
/// that run at the same time take turns with the engine.
Future<void> main(List<String> args) async {
  int number(String name, int fallback) {
    final given = args.where((a) => a.startsWith('--$name=')).firstOrNull;
    return given == null ? fallback : int.parse(given.split('=')[1]);
  }

  final files = args.where((a) => !a.startsWith('--')).toList();
  final results = {for (final path in files) path: parseCourse(File(path).readAsStringSync())};
  _Evaluations? evaluations;
  final content = File(files.first).parent.parent.path;
  final statistics = File('$content/generated/authoring-stats.json');
  final replies = _Replies(statistics);
  if (args.contains('--engine')) {
    if (!statistics.existsSync()) {
      stdout.writeln('No $statistics. Check the files in content/courses, not a copy of them.');
      exitCode = 2;
      return;
    }
    evaluations = _Evaluations(
      File('$content/.engine-cache.json'),
      File('$content/.engine.lock'),
      number('nodes', 400000),
    );
    await evaluations.search({
      for (final result in results.values)
        if (result.course != null) ..._positions(result.course!),
    }, number('engines', 6));
    // Only now the opponent's best reply to each chapter is known.
    await evaluations.search({
      for (final result in results.values)
        for (final chapter in result.course?.chapters ?? const <Chapter>[])
          for (final reply in replies.to(chapter, evaluations)) ...{
            positionKey(reply.after),
            if (_isPlayable(reply.after, chapter)) _after(reply.after, chapter.planMoves.first),
          },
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
    if (course != null && evaluations != null) {
      _soundness(course, evaluations, issues, notes);
      for (final chapter in course.chapters) {
        issues.addAll(_plansThatFail(chapter, evaluations, replies));
      }
    }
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

/// What the opponent may do at the end of a line, before the learner gets to the plan.
typedef _Reply = ({Move move, String san, double share, Position after});

class _Replies {
  _Replies(File statistics)
    : _positions = statistics.existsSync()
          ? (jsonDecode(statistics.readAsStringSync()) as Map<String, dynamic>)['positions']
                as Map<String, dynamic>
          : const {};

  final Map<String, dynamic> _positions;

  /// Replies that at least one opponent in twelve plays, and the engine's best.
  List<_Reply> to(Chapter chapter, _Evaluations evaluations) {
    final end = chapter.end;
    if (end.turn == chapter.side || chapter.planMoves.isEmpty) return const [];
    final played = {
      for (final MapEntry(key: uci, value: results)
          in (_positions[positionKey(end)] as Map<String, dynamic>? ?? const {}).entries)
        end.normalizeMove(Move.parse(uci)!): (results as List<dynamic>).cast<int>().fold(
          0,
          (a, b) => a + b,
        ),
    };
    final all = played.values.fold(0, (a, b) => a + b);
    final best = Move.parse(evaluations[positionKey(end)].best ?? '');
    return [
      for (final move in {
        // A handful of games says nothing about what people play.
        if (all >= 25)
          for (final MapEntry(key: move, value: count) in played.entries)
            if (count / all >= 1 / 12) move,
        if (best != null) end.normalizeMove(best),
      })
        if (end.makeSan(move) case (final after, final san))
          (move: move, san: san, share: all == 0 ? 0 : (played[move] ?? 0) / all, after: after),
    ];
  }
}

bool _isPlayable(Position position, Chapter chapter) {
  final move = position.normalizeMove(Move.parse(chapter.planMoves.first)!);
  return position.isLegal(move);
}

/// Plans that lose a piece or the game to a reply the learner will meet, without a word about it.
///
/// The other checks let the opponent wait, which a real one does not.
List<CourseIssue> _plansThatFail(Chapter chapter, _Evaluations evaluations, _Replies replies) => [
  for (final (:move, :san, :share, :after) in replies.to(chapter, evaluations))
    if (!_speaksOf(chapter.plan, san))
      if (!_isPlayable(after, chapter)) ...[
        if (share >= 1 / 4 && !_isPlain(chapter, move, san, after, evaluations))
          CourseIssue(
            chapter.id,
            'the plan is impossible after $san (${(share * 100).round()}% of games). '
            'Say in it what to do then',
          ),
      ] else if (evaluations[positionKey(after)] case final best
          when !_isBest(after, chapter.planMoves.first, best) &&
              // Nobody has to be told to take back.
              !(san.contains('x') && Move.parse(best.best!)!.to == move.to))
        if (best.value + evaluations[_after(after, chapter.planMoves.first)].value case final loss
            when loss > 120)
          CourseIssue(
            chapter.id,
            'the plan loses ${loss}cp after $san (${(share * 100).round()}% of games), better is '
            '${after.makeSan(after.normalizeMove(Move.parse(best.best!)!)).$2}. Say so in the plan',
          ),
];

/// Whether everybody sees what became of the plan after [move]: a check to answer, a piece to take back,
/// or one that ran away before it could be taken.
bool _isPlain(Chapter chapter, Move move, String san, Position after, _Evaluations evaluations) {
  final target = Move.parse(chapter.planMoves.first)!.to;
  final best = Move.parse(evaluations[positionKey(after)].best ?? '');
  return after.isCheck ||
      san.contains('x') && best?.to == move.to ||
      !san.contains('x') && move is NormalMove && move.from == target;
}

/// Whether [plan] says what to do about the reply [san]. A square with the same name does not count.
bool _speaksOf(String plan, String san) {
  final reply = RegExp(
    '(?<![A-Za-z0-9])${RegExp.escape(san.replaceAll(RegExp('[+#]'), ''))}(?![a-z0-9])',
  );
  return plan
      .split(RegExp(r'(?<=[A-Za-z0-9+#])[.!?](?=\s|$)'))
      .any(
        (sentence) =>
            sentence.contains(
              RegExp(r'\b(if|when|after|against|once|answer)\b', caseSensitive: false),
            ) &&
            reply.hasMatch(sentence),
      );
}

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
  _Evaluations(this._file, this._lock, this.nodes) {
    _read();
  }

  final File _file;
  final File _lock;
  final int nodes;
  final Map<String, _Evaluation> _known = {};

  void _read() {
    for (final MapEntry(:key, :value) in savedResults(_file, nodes: nodes).entries) {
      final [score, best] = value;
      _known[key] = (value: score as int, best: best as String?);
    }
  }

  _Evaluation operator [](String key) => _known[key]!;

  Future<void> search(Set<String> wanted, int engines) async {
    List<String> missing() => wanted.where((key) => !_known.containsKey(key)).toList();
    final all = missing().length;
    stdout.writeln('engine: $all new positions, ${wanted.length - all} cached');
    await takeTurns(
      _lock,
      missing: () {
        _read();
        return missing();
      },
      search: (part) => _searchNow(part, engines),
    );
  }

  Future<void> _searchNow(List<String> todo, int engines) async {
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
    saveResults(
      _file,
      nodes: nodes,
      found: {
        for (final MapEntry(:key, :value) in _known.entries) key: [value.value, value.best],
      },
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
