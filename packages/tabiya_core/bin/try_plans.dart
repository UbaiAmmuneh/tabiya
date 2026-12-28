import 'dart:convert';
import 'dart:io';
import 'dart:math';

import 'package:dartchess/dartchess.dart' hide File;
import 'package:tabiya_core/process_engine.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'src/plan_text.dart';
import 'src/turns.dart';

/// Plays every sensible reply of the opponent against the plan of each chapter.
///
///     dart run tabiya_core:try_plans [--loss=150] ../../content/courses/*.pgn
///
/// `check_course` tries only the replies people are known to play and the engine's best one. At the end of
/// most lines nothing is known, and a plan can lose the queen to the second best reply. This names the
/// replies within a pawn of the best one after which the plan's first move is impossible or loses at least
/// `loss` centipawns, unless the plan speaks of them. Not all of them need a word: the app tells the learner
/// to look first at what the last move attacks. Those are marked, so look at the others above all.
Future<void> main(List<String> args) async {
  final limit = int.parse(
    args.where((a) => a.startsWith('--loss=')).firstOrNull?.split('=')[1] ?? '150',
  );
  final files = args.where((a) => !a.startsWith('--')).toList();
  final content = File(files.first).parent.parent.path;
  final results = File('$content/.plan-cache.json');
  final chapters = [
    for (final path in files)
      for (final chapter in parseCourse(File(path).readAsStringSync()).course!.chapters)
        if (chapter.planMoves.isNotEmpty && chapter.end.turn != chapter.side) (path, chapter),
  ];

  Map<String, dynamic> saved() => results.existsSync()
      ? jsonDecode(results.readAsStringSync()) as Map<String, dynamic>
      : <String, dynamic>{};
  var known = saved();
  List<Chapter> missing() {
    known = saved();
    return [
      for (final (_, chapter) in chapters)
        if (!known.containsKey(_keyOf(chapter))) chapter,
    ];
  }

  stdout.writeln('${chapters.length} plans, ${missing().length} of them new');
  await takeTurns(
    File('$content/.engine.lock'),
    atOnce: 12,
    missing: missing,
    search: (part) async {
      await Future.wait([
        for (var i = 0; i < min(6, part.length); i++)
          () async {
            final engine = UciEngine(await ProcessTransport.start('stockfish'));
            while (part.isNotEmpty) {
              final chapter = part.removeLast();
              known[_keyOf(chapter)] = [
                for (final found in await _tryOut(chapter, engine)) found.toJson(),
              ];
            }
            await engine.dispose();
          }(),
      ]);
      // In one step, so that nobody ever reads half a file.
      File('${results.path}.new')
        ..writeAsStringSync(jsonEncode(known))
        ..renameSync(results.path);
    },
  );

  var quiet = 0, attacking = 0;
  for (final (path, chapter) in chapters) {
    final bad = [
      for (final json in known[_keyOf(chapter)] as List<dynamic>)
        if (_Reply.fromJson(json as List<dynamic>) case final reply
            when (reply.loss == null || reply.loss! >= limit) && !speaksOf(chapter.plan, reply.san))
          reply,
    ];
    if (bad.isEmpty) continue;
    stdout.writeln('\n${path.split('/').last} ${chapter.id}: ${chapter.plan}');
    for (final reply in bad) {
      reply.attacks ? attacking++ : quiet++;
      stdout.writeln(
        '  ${reply.san}${reply.attacks ? ' (attacks something)' : ''}: '
        '${reply.loss == null ? 'the plan is impossible' : 'the plan loses ${reply.loss}'}, '
        'better is ${reply.line}',
      );
    }
  }
  stdout.writeln('\n$quiet replies that attack nothing, $attacking that attack something');
}

String _keyOf(Chapter chapter) => '${positionKey(chapter.end)}|${chapter.planMoves.first}';

/// What a reply does to a plan. [loss] is null when the plan's first move cannot be played any more.
class _Reply {
  const _Reply(this.san, this.loss, this.line, {required this.attacks});

  factory _Reply.fromJson(List<dynamic> json) =>
      _Reply(json[0] as String, json[1] as int?, json[2] as String, attacks: json[3] as bool);

  final String san;
  final int? loss;
  final String line;
  final bool attacks;

  List<Object?> toJson() => [san, loss, line, attacks];
}

Future<List<_Reply>> _tryOut(Chapter chapter, UciEngine engine) async {
  Future<EngineLine?> best(Position position) async => (await engine.search(
    startFen: position.fen,
    limit: const SearchLimit(nodes: 300000),
    options: const {'Threads': '1', 'Hash': '64', 'MultiPV': '1'},
  )).lines.firstOrNull;

  final end = chapter.end;
  final replies = (await engine.search(
    startFen: end.fen,
    limit: const SearchLimit(nodes: 2000000),
    options: const {'Threads': '1', 'Hash': '64', 'MultiPV': '10'},
  )).lines;
  final before = _hanging(end, chapter.side);
  final found = <_Reply>[];
  for (final reply in replies) {
    if (replies.first.score.value - reply.score.value > 100) continue;
    final move = end.normalizeMove(Move.parse(reply.moves.first)!);
    final (after, san) = end.makeSan(move);
    final answer = await best(after);
    if (answer == null) continue;
    final plan = after.normalizeMove(Move.parse(chapter.planMoves.first)!);
    final takesBack =
        san.contains('x') && Move.parse(answer.moves.first)!.to == (move as NormalMove).to;
    int? loss;
    if (after.isLegal(plan)) {
      final next = after.play(plan);
      final then = next.isCheckmate ? -100000 : (await best(next))?.score.value ?? 0;
      loss = answer.score.value + then;
      if (loss < 70) continue;
    }
    // Everybody sees a check, and a piece that can be taken back.
    if (after.isCheck || takesBack) continue;
    found.add(
      _Reply(
        san,
        loss,
        _line(after, answer.moves),
        attacks: _hanging(after, chapter.side).difference(before).isNotEmpty,
      ),
    );
  }
  return found;
}

String _line(Position position, List<String> moves) {
  final sans = <String>[];
  for (final uci in moves.take(5)) {
    final (next, san) = position.makeSan(position.normalizeMove(Move.parse(uci)!));
    sans.add(san);
    position = next;
  }
  return sans.join(' ');
}

const _worth = {
  Role.pawn: 1,
  Role.knight: 3,
  Role.bishop: 3,
  Role.rook: 5,
  Role.queen: 9,
  Role.king: 99,
};

/// The squares of [side]'s pieces that something cheaper attacks, or that nothing protects.
Set<Square> _hanging(Position position, Side side) => {
  for (final (square, piece) in position.board.pieces)
    if (piece.color == side && piece.role != Role.king)
      if (position.board.attacksTo(square, side.opposite) case final attackers
          when attackers.isNotEmpty &&
              (position.board.attacksTo(square, side).isEmpty ||
                  attackers.squares.any(
                    (from) => _worth[position.board.roleAt(from)]! < _worth[piece.role]!,
                  )))
        square,
};
