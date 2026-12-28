import 'dart:convert';
import 'dart:io';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/process_engine.dart';
import 'package:tabiya_core/tabiya_core.dart';

/// Checks lesson files: format and facts always, the best moves and results with `--engine`.
///
///     dart run tabiya_core:check_lessons [--engine] [--nodes=N] [--engines=N] file.txt...
///
/// Engine results are kept in `content/.lesson-cache.json`, so only new positions are searched. Runs
/// with the engine wait for each other, because they share that file.
Future<void> main(List<String> args) async {
  int number(String name, int fallback) {
    final given = args.where((a) => a.startsWith('--$name=')).firstOrNull;
    return given == null ? fallback : int.parse(given.split('=')[1]);
  }

  final files = args.where((a) => !a.startsWith('--')).toList();
  final content = File(files.first).absolute.parent.parent.path;
  final results = {for (final path in files) path: parseLessons(File(path).readAsStringSync())};
  final issues = {
    for (final path in files) path: [...results[path]!.issues],
  };

  final puzzles = _Puzzles(File('$content/generated/puzzles.csv'));
  final checks = <_EngineCheck>[];
  final ids = <String>{};
  results.forEach((path, result) {
    for (final lesson in result.group?.lessons ?? const <Lesson>[]) {
      if (!ids.add(lesson.id)) issues[path]!.add(CourseIssue(lesson.id, 'used in two files'));
      for (final (i, step) in lesson.steps.indexed) {
        final where = '${lesson.id} step ${i + 1}';
        void problem(String message) => issues[path]!.add(CourseIssue(where, message));
        switch (step) {
          case FindStep():
            if (step.puzzle != null) puzzles.compare(step, problem);
            checks.addAll(_findChecks(step, problem));
          case PlayStep():
            checks.add(_playCheck(step, problem));
          case PuzzlesStep():
            final found = puzzles.count(step.theme, step.lowest, step.highest);
            if (found < step.count * 10) problem('only $found puzzles for ${step.count}');
          case ChooseStep():
            checks.addAll(_judgedChecks(step, problem));
          case SayStep() || TapStep() || DoStep() || CollectStep():
        }
      }
    }
  });

  if (args.contains('--engine')) {
    final turn = File('$content/.lesson-cache.lock').openSync(mode: FileMode.write);
    await turn.lock(FileLock.blockingExclusive);
    final evaluations = _Evaluations(
      File('$content/.lesson-cache.json'),
      '$content/../app/assets/engines/syzygy',
      number('nodes', 1000000),
    );
    await evaluations.search([
      for (final check in checks) ...check.positions.entries,
    ], number('engines', 4));
    for (final check in checks) {
      check.judge(evaluations);
    }
    await turn.close();
  }

  results.forEach((path, result) {
    final lessons = result.group?.lessons ?? const <Lesson>[];
    final steps = lessons.fold(0, (n, l) => n + l.steps.length);
    stdout.writeln(
      '${issues[path]!.isEmpty ? 'OK  ' : 'FAIL'} ${path.split('/').last}: '
      '${lessons.length} lessons, $steps steps',
    );
    issues[path]!.forEach(stdout.writeln);
  });
  exitCode = issues.values.any((list) => list.isNotEmpty) ? 1 : 0;
}

typedef _Problem = void Function(String message);

/// A question for the engine: the positions it needs, and what to make of the answers.
class _EngineCheck {
  const _EngineCheck(this.positions, this.judge);

  /// How many of the best moves are wanted, by position.
  final Map<String, int> positions;
  final void Function(_Evaluations evaluations) judge;
}

Iterable<_EngineCheck> _findChecks(FindStep step, _Problem problem) sync* {
  // In a mate lesson even one move slower is wrong, though it still wins.
  final margin = step.isMate ? 1 : step.margin;
  var at = step.position!;
  for (final (i, uci) in step.line.indexed) {
    final move = Move.parse(uci)!;
    if (i.isEven) {
      final (position, right) = (at, {uci, if (i == 0) ...step.also});
      yield _EngineCheck({position.fen: right.length + 1}, (evaluations) {
        final lines = evaluations[position.fen];
        String san(String uci) => position.makeSan(Move.parse(uci)!).$2;
        int? valueOf(String uci) => lines.where((l) => l.uci == uci).firstOrNull?.value;
        final best = lines.first.value;
        for (final good in right) {
          final value = valueOf(good);
          if (value == null || best - value >= margin) {
            problem('${san(good)} is not among the best, the engine plays ${san(lines.first.uci)}');
          }
        }
        // Any mate ends the line as well as the one it names.
        final ends = position.play(move).isCheckmate;
        final rival = lines.where((l) => !right.contains(l.uci)).firstOrNull;
        if (rival == null) return;
        if (ends && position.play(Move.parse(rival.uci)!).isCheckmate) return;
        final own = valueOf(uci) ?? best;
        if (!ends && own - rival.value < margin) {
          problem('${san(rival.uci)} is nearly as good as ${san(uci)}: ${rival.value} and $own');
        }
      });
    }
    at = at.play(move);
  }
  final start = step.position!;
  for (final uci in step.wrong.keys) {
    final after = start.play(Move.parse(uci)!);
    yield _EngineCheck({start.fen: step.also.length + 2, if (!after.isGameOver) after.fen: 1}, (
      evaluations,
    ) {
      final best = evaluations[start.fen].first.value;
      final played = after.isCheckmate
          ? 100000
          : after.isGameOver
          ? 0
          : -evaluations[after.fen].first.value;
      if (best - played < margin) {
        problem('${start.makeSan(Move.parse(uci)!).$2} only loses ${best - played}');
      }
    });
  }
}

/// Moves that an answer calls bad or fine.
Iterable<_EngineCheck> _judgedChecks(ChooseStep step, _Problem problem) sync* {
  for (final MapEntry(key: uci, value: shouldLose) in step.judged.entries) {
    final start = step.position!;
    final after = start.play(Move.parse(uci)!);
    yield _EngineCheck({start.fen: 1, if (!after.isGameOver) after.fen: 1}, (evaluations) {
      final played = after.isCheckmate
          ? 100000
          : after.isGameOver
          ? 0
          : -evaluations[after.fen].first.value;
      final loss = evaluations[start.fen].first.value - played;
      if (shouldLose ? loss < FindStep.defaultMargin : loss > 50) {
        problem('${start.makeSan(Move.parse(uci)!).$2} loses $loss');
      }
    });
  }
}

/// Up to four pieces the engine reads the result from the tables, above that it judges.
_EngineCheck _playCheck(PlayStep step, _Problem problem) {
  final fen = step.position!.fen;
  return _EngineCheck({fen: 1}, (evaluations) {
    final value = evaluations[fen].first.value;
    final holds = switch (step.goal) {
      PlayGoal.win => value >= 300,
      PlayGoal.draw => value.abs() <= 60,
    };
    if (!holds) problem('the goal is a ${step.goal.name}, but the engine says $value');
  });
}

typedef _Line = ({String uci, int value});

/// The best moves of a position with their values, from the side to move's point of view.
class _Evaluations {
  _Evaluations(this._file, this._tables, this.nodes) {
    if (!_file.existsSync()) return;
    final saved = jsonDecode(_file.readAsStringSync()) as Map<String, dynamic>;
    // Results from a different search effort are not comparable.
    if (saved['nodes'] != nodes) return;
    for (final MapEntry(:key, :value) in (saved['positions'] as Map<String, dynamic>).entries) {
      _known[key] = [
        for (final [uci, score] in (value as List<dynamic>).cast<List<dynamic>>())
          (uci: uci as String, value: score as int),
      ];
    }
  }

  final File _file;
  final String _tables;
  final int nodes;
  final Map<String, List<_Line>> _known = {};

  List<_Line> operator [](String fen) => _known[fen]!;

  Future<void> search(List<MapEntry<String, int>> asked, int engines) async {
    final wanted = <String, int>{};
    for (final MapEntry(key: fen, value: count) in asked) {
      final legal = legalMovesOf(Chess.fromSetup(Setup.parseFen(fen))).length;
      final lines = count < legal ? count : legal;
      if (lines > (wanted[fen] ?? 0)) wanted[fen] = lines;
    }
    final todo = wanted.keys.where((fen) => (_known[fen]?.length ?? 0) < wanted[fen]!).toList();
    stdout.writeln('engine: ${todo.length} new positions, ${wanted.length - todo.length} cached');
    if (todo.isEmpty) return;
    await Future.wait([
      for (var i = 0; i < engines && i < todo.length; i++)
        () async {
          final engine = UciEngine(await ProcessTransport.start('stockfish'));
          while (todo.isNotEmpty) {
            final fen = todo.removeLast();
            final position = Chess.fromSetup(Setup.parseFen(fen));
            final result = await engine.search(
              startFen: fen,
              limit: SearchLimit(nodes: nodes * wanted[fen]!),
              options: {
                'Threads': '1',
                'Hash': '64',
                'SyzygyPath': _tables,
                'MultiPV': '${wanted[fen]}',
              },
            );
            _known[fen] = [
              for (final line in result.lines)
                (
                  uci: position.normalizeMove(Move.parse(line.moves.first)!).uci,
                  value: line.score.value,
                ),
            ];
          }
          await engine.dispose();
        }(),
    ]);
    final fens = _known.keys.toList()..sort();
    _file.writeAsStringSync(
      jsonEncode({
        'nodes': nodes,
        'positions': {
          for (final fen in fens)
            fen: [
              for (final line in _known[fen]!) [line.uci, line.value],
            ],
        },
      }),
    );
  }
}

/// The bundled puzzles, read only when a lesson uses them.
class _Puzzles {
  _Puzzles(this._file);

  final File _file;
  late final List<List<String>> _rows = [
    for (final line in _file.readAsLinesSync()) line.split(','),
  ];
  late final _byCode = {for (final row in _rows) row[0]: row};

  int count(String theme, int lowest, int highest) => _rows.where((row) {
    final rating = int.parse(row[3]);
    return rating >= lowest && rating <= highest && row[7].split(' ').contains(theme);
  }).length;

  /// A puzzle begins one move early, with the move its solver has to answer.
  void compare(FindStep step, _Problem problem) {
    final row = _byCode[step.puzzle];
    if (row == null) return problem('there is no puzzle ${step.puzzle}');
    var at = Chess.fromSetup(Setup.parseFen(row[1])) as Position;
    final [first, ...rest] = row[2].split(' ');
    at = at.play(at.normalizeMove(Move.parse(first)!));
    if (positionKey(at) != positionKey(step.position!)) {
      problem('puzzle ${step.puzzle} starts from ${at.fen}');
      return;
    }
    for (final (i, uci) in step.line.indexed) {
      final expected = i < rest.length ? at.normalizeMove(Move.parse(rest[i])!) : null;
      if (expected == null) return problem('puzzle ${step.puzzle} ends before $uci');
      if (expected.uci != uci) {
        return problem('puzzle ${step.puzzle} continues with ${expected.uci}');
      }
      at = at.play(expected);
    }
  }
}
