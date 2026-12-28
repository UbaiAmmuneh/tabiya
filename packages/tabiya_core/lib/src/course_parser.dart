import 'dart:math';

import 'package:dartchess/dartchess.dart';

import 'claims.dart';
import 'course.dart';
import 'position_key.dart';
import 'prose_check.dart';

/// Something wrong with a course file, with enough context to find it.
class CourseIssue {
  const CourseIssue(this.where, this.message);

  final String where;
  final String message;

  @override
  String toString() => '$where: $message';
}

class CourseParseResult {
  const CourseParseResult(this.course, this.issues);

  /// Null only when the file is too broken to build a course at all.
  final Course? course;
  final List<CourseIssue> issues;

  bool get isValid => course != null && issues.isEmpty;
}

/// The longest one-sentence reason that still fits under the board on a small phone.
const maxWhyLength = 150;
const maxMoreLength = 420;

/// Reads a course from annotated PGN and checks everything a program can check about it.
///
/// The format is described in `docs/COURSE-FORMAT.md`. With [isProven] the facts and sentences are taken
/// as they are, which is several times faster: the app does so with the courses it was built with.
CourseParseResult parseCourse(String pgn, {bool isProven = false}) {
  final issues = <CourseIssue>[];
  final games = PgnGame.parseMultiGamePgn(pgn, initHeaders: PgnGame.emptyHeaders);
  if (games.isEmpty) return CourseParseResult(null, [const CourseIssue('file', 'no chapters')]);

  final head = games.first.headers;
  final courseId = head['CourseId'];
  final courseTitle = head['Course'];
  final side = _side(head['Side']);
  if (courseId == null || courseTitle == null || side == null) {
    return CourseParseResult(null, [
      const CourseIssue('file', 'the first chapter needs CourseId, Course and Side headers'),
    ]);
  }

  final chapters = <Chapter>[];
  final ids = <String>{};
  for (final game in games) {
    final chapter = _chapter(game, side, issues, isProven);
    if (chapter == null) continue;
    if (!ids.add(chapter.id)) issues.add(CourseIssue(chapter.id, 'chapter id used twice'));
    chapters.add(chapter);
  }

  final course = Course(
    id: courseId,
    title: courseTitle,
    side: side,
    summary: head['Summary'] ?? '',
    order: int.tryParse(head['Order'] ?? '') ?? 0,
    chapters: _markNewMaterial(chapters),
  );
  if (course.summary.isEmpty) issues.add(const CourseIssue('file', 'missing Summary header'));
  if (course.order == 0) issues.add(const CourseIssue('file', 'missing Order header'));
  issues.addAll(_consistencyIssues(course));
  return CourseParseResult(course, issues);
}

Chapter? _chapter(PgnGame<PgnNodeData> game, Side side, List<CourseIssue> issues, bool isProven) {
  final h = game.headers;
  final id = h['ChapterId'];
  if (id == null) {
    issues.add(CourseIssue(h['Chapter'] ?? 'chapter', 'missing ChapterId header'));
    return null;
  }
  void need(String name) {
    if ((h[name] ?? '').isEmpty) issues.add(CourseIssue(id, 'missing $name header'));
  }

  ['Chapter', 'Tier', 'Idea', 'Plan', 'PlanMoves', 'Structure'].forEach(need);
  final tier = Tier.values.asNameMap()[h['Tier']];
  if (tier == null) issues.add(CourseIssue(id, 'Tier must be starter, club or advanced'));
  final kind = ChapterKind.values.asNameMap()[h['Kind'] ?? 'line'];
  if (kind == null) issues.add(CourseIssue(id, 'Kind must be line or punish'));

  final moves = <CourseMove>[];
  Position position = Chess.initial;
  final path = [position];
  PgnNode<PgnNodeData> node = game.moves;
  var ply = 0;
  while (node.children.isNotEmpty) {
    final alternatives = <CourseMove>[];
    for (final sideline in node.children.skip(1)) {
      final data = sideline.data;
      final wrong = data.nags?.any((n) => n == 2 || n == 4) ?? false;
      final parsed = _move(
        data,
        path,
        ply,
        wrong ? MoveVerdict.mistake : MoveVerdict.alternative,
        id,
        issues,
        isProven,
      );
      if (parsed == null) continue;
      if (parsed.why == null) {
        issues.add(CourseIssue('$id ${parsed.numbered}', 'sideline has no explanation'));
      }
      alternatives.add(parsed);
    }
    final main = node.children.first;
    final move = _move(
      main.data,
      path,
      ply,
      MoveVerdict.taught,
      id,
      issues,
      isProven,
      alternatives,
    );
    if (move == null) break;
    if (move.mover == side && move.why == null) {
      issues.add(CourseIssue('$id ${move.numbered}', 'taught move has no explanation'));
    }
    moves.add(move);
    position = position.play(position.parseSan(main.data.san)!);
    path.add(position);
    node = main;
    ply++;
  }
  if (moves.isEmpty) {
    issues.add(CourseIssue(id, 'no legal moves'));
    return null;
  }
  if (moves.last.mover != side) {
    issues.add(CourseIssue(id, 'ends on the opponent\'s move, so nothing is learned from it'));
  }
  void prose(String name, String text, List<Position> loose) {
    if (isProven) return;
    for (final problem in checkProse(text, path, loose: loose)) {
      issues.add(CourseIssue('$id $name', problem));
    }
    if (text.length > maxMoreLength) issues.add(CourseIssue('$id $name', 'is too long'));
  }

  for (final name in ['Idea', 'Plan']) {
    prose(name, h[name] ?? '', path);
  }
  final (planMoves, wrongPlans) = _plans(h, position, side, id, issues);
  for (final plan in wrongPlans) {
    final free = position.turn == side ? position : passTurn(position)!;
    final tried = free.play(free.normalizeMove(Move.parse(plan.uci)!));
    prose('wrong plan ${plan.uci}', plan.text, [free, tried]);
    prose('wrong plan ${plan.uci}', plan.whyNot, [tried]);
  }
  final plan = h['Plan'] ?? '';
  if (_standsOut(Chapter.shorten(plan), [for (final p in wrongPlans) p.text])) {
    issues.add(CourseIssue(id, 'the first sentence of the plan stands out by its length'));
  }
  return Chapter(
    id: id,
    title: h['Chapter'] ?? id,
    tier: tier ?? Tier.starter,
    kind: kind ?? ChapterKind.line,
    side: side,
    idea: h['Idea'] ?? '',
    plan: plan,
    planMoves: planMoves,
    wrongPlans: wrongPlans,
    risky: h['Risky'] == 'yes',
    structure: h['Structure'] ?? '',
    moves: moves,
  );
}

/// Reads the plan's first moves and the wrong plans, all played as if the opponent waited.
(List<String>, List<WrongPlan>) _plans(
  PgnHeaders h,
  Position end,
  Side side,
  String id,
  List<CourseIssue> issues,
) {
  final free = end.turn == side ? end : passTurn(end);
  if (free == null) {
    issues.add(CourseIssue(id, 'ends with a check, so no plan can be tried out'));
    return (const [], const []);
  }
  final planMoves = <String>[];
  Position? position = free;
  for (final san in (h['PlanMoves'] ?? '').split(' ').where((w) => w.isNotEmpty)) {
    final move = position?.parseSan(san);
    if (move == null) {
      issues.add(CourseIssue(id, 'PlanMoves: $san cannot be played there'));
      break;
    }
    planMoves.add(standardUci(position!, move));
    position = passTurn(position.play(move));
  }
  final wrongPlans = <WrongPlan>[];
  for (final name in ['NotPlan1', 'NotPlan2']) {
    final parts = (h[name] ?? '').split('|').map((p) => p.trim()).toList();
    if (parts.length != 3) {
      issues.add(CourseIssue(id, 'write $name as "move | plan | why not"'));
      continue;
    }
    final move = free.parseSan(parts[0]);
    if (move == null) {
      issues.add(CourseIssue(id, '$name: ${parts[0]} cannot be played there'));
      continue;
    }
    wrongPlans.add(WrongPlan(uci: standardUci(free, move), text: parts[1], whyNot: parts[2]));
  }
  return (planMoves, wrongPlans);
}

/// Reads one move with its comments. [path] ends with the position it is played in.
CourseMove? _move(
  PgnNodeData data,
  List<Position> path,
  int ply,
  MoveVerdict verdict,
  String chapterId,
  List<CourseIssue> issues,
  bool isProven, [
  List<CourseMove> alternatives = const [],
]) {
  final position = path.last;
  final number = '${ply ~/ 2 + 1}${ply.isEven ? '.' : '...'} ${data.san}';
  final where = '$chapterId $number';
  final move = position.parseSan(data.san);
  if (move == null) {
    issues.add(CourseIssue(where, 'illegal move'));
    return null;
  }
  final (after, san) = position.makeSan(move);

  final shapes = <PgnCommentShape>[];
  final claims = <String>[];
  final wrongReasons = <WrongReason>[];
  String? rightReason;
  Threat? threat;
  final prose = <String>[];
  void checkText(String text) {
    if (isProven) return;
    for (final problem in checkProse(text, [...path, after], loose: [position, after])) {
      issues.add(CourseIssue(where, problem));
    }
  }

  for (final raw in data.comments ?? const <String>[]) {
    final comment = PgnComment.fromPgn(raw);
    shapes.addAll(comment.shapes);
    if (comment.text != null) prose.add(comment.text!);
    for (final command in comment.commands) {
      final match = RegExp(
        r'^\[%(claim|right|wrong|threat)\s+([^\]]+)\]$',
      ).firstMatch(command.trim());
      final body = match?.group(2)!.replaceAll(RegExp(r'\s+'), ' ').trim() ?? '';
      final parts = body.split('|').map((p) => p.trim()).toList();
      switch (match?.group(1)) {
        case 'claim':
          claims.addAll(body.split(' '));
        case 'right' when parts.length == 2:
          claims.add(parts[0]);
          rightReason = parts[1];
          checkText(parts[1]);
        case 'wrong' when parts.length == 3:
          // The claim behind a wrong reason has to be false, or the reason would be right.
          final problem = isProven ? 'proven' : checkClaim(parts[0], position, move);
          if (problem == null || problem.contains('"') || problem.startsWith('write ')) {
            issues.add(CourseIssue(where, 'wrong reason needs a false claim: ${parts[0]}'));
          }
          if (parts[1].length > maxWhyLength) {
            issues.add(CourseIssue(where, 'wrong reason is ${parts[1].length} characters'));
          }
          checkText(parts[1]);
          checkText(parts[2]);
          wrongReasons.add(WrongReason(parts[1], parts[2]));
        case 'threat' when parts.length == 2:
          final again = passTurn(after);
          final next = again?.parseSan(parts[0]);
          if (next == null) {
            issues.add(CourseIssue(where, 'threat ${parts[0]} cannot be played'));
            continue;
          }
          checkText(parts[1]);
          threat = Threat(
            uci: standardUci(again!, next),
            san: again.makeSan(next).$2,
            text: parts[1],
          );
        default:
          issues.add(CourseIssue(where, 'cannot read $command'));
      }
    }
  }
  for (final claim in isProven ? const <String>[] : claims) {
    final problem = checkClaim(claim, position, move);
    if (problem != null) issues.add(CourseIssue(where, 'false claim "$claim": $problem'));
  }

  final parts = prose.join(' ').replaceAll(RegExp(r'\s+'), ' ').split('||');
  final why = parts.first.trim();
  final more = parts.length > 1 ? parts[1].trim() : '';
  if (why.length > maxWhyLength) {
    issues.add(CourseIssue(where, 'reason is ${why.length} characters, limit $maxWhyLength'));
  }
  if (more.length > maxMoreLength) {
    issues.add(CourseIssue(where, 'detail is ${more.length} characters, limit $maxMoreLength'));
  }
  if ((rightReason == null) != wrongReasons.isEmpty) {
    issues.add(CourseIssue(where, 'needs one right reason next to its wrong ones'));
  } else if (rightReason != null &&
      _standsOut(rightReason, [for (final wrong in wrongReasons) wrong.text])) {
    issues.add(CourseIssue(where, 'the right reason stands out by its length'));
  }
  // Read together, because the detail often continues a line the reason started.
  checkText('$why $more');

  return CourseMove(
    san: san,
    uci: standardUci(position, move),
    fenBefore: position.fen,
    fenAfter: after.fen,
    keyBefore: positionKey(position),
    keyAfter: positionKey(after),
    mover: position.turn,
    ply: ply,
    verdict: verdict,
    why: why.isEmpty ? null : why,
    more: more.isEmpty ? null : more,
    shapes: shapes,
    claims: claims,
    alternatives: alternatives,
    rightReason: rightReason,
    wrongReasons: wrongReasons,
    threat: threat,
  );
}

/// Whether a learner could pick the right answer just because it is the long one.
bool _standsOut(String right, List<String> wrong) {
  final longest = wrong.map((w) => w.length).fold(0, max);
  return right.length > longest + 16 && right.length > longest * 1.3;
}

/// Sets each chapter's [Chapter.startAt] to its first move that no earlier chapter showed.
List<Chapter> _markNewMaterial(List<Chapter> chapters) {
  final seen = <String>{};
  final result = <Chapter>[];
  for (final chapter in chapters) {
    String edge(CourseMove m) => '${m.keyBefore}>${m.uci}';
    final firstNew = chapter.moves.indexWhere((m) => !seen.contains(edge(m)));
    seen.addAll(chapter.moves.map(edge));
    result.add(chapter.withStartAt(firstNew < 0 ? chapter.moves.length : firstNew));
  }
  return result;
}

List<CourseIssue> _consistencyIssues(Course course) {
  final issues = <CourseIssue>[];
  final taught = <String, (String, String)>{};
  for (final chapter in course.chapters) {
    if (chapter.startAt >= chapter.moves.length) {
      issues.add(CourseIssue(chapter.id, 'teaches nothing new'));
    }
    if (!chapter.newMoves.any((m) => m.wrongReasons.length >= 2)) {
      issues.add(CourseIssue(chapter.id, 'needs a new move with two wrong reasons, for quizzes'));
    }
    for (final move in chapter.learnerMoves) {
      final earlier = taught[move.keyBefore];
      if (earlier == null) {
        taught[move.keyBefore] = (move.uci, chapter.id);
      } else if (earlier.$1 != move.uci) {
        issues.add(
          CourseIssue(
            '${chapter.id} ${move.numbered}',
            'recommends ${move.uci}, but ${earlier.$2} recommends ${earlier.$1} here',
          ),
        );
      }
    }
  }
  return issues;
}

Side? _side(String? text) => Side.values.asNameMap()[text?.toLowerCase()];
