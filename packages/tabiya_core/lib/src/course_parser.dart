import 'package:dartchess/dartchess.dart';

import 'claims.dart';
import 'course.dart';
import 'position_key.dart';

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

/// Reads a course from annotated PGN.
///
/// The file holds one PGN game per chapter, so any chess program can open it. The first game's
/// headers also describe the course. Text after a move is its reason; text after `||` is the
/// longer explanation. Three commands carry the rest:
///
/// * `[%claim attacks:f7 develops]` lists the facts the text relies on.
/// * `[%cal Gc4f7]` and `[%csl Rf7]` draw arrows and circles, as in any PGN viewer.
///
/// A variation on the learner's move is an alternative, or a known mistake when marked `?` or `??`.
CourseParseResult parseCourse(String pgn) {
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
    final chapter = _chapter(game, side, issues);
    if (chapter == null) continue;
    if (!ids.add(chapter.id)) issues.add(CourseIssue(chapter.id, 'chapter id used twice'));
    chapters.add(chapter);
  }

  final course = Course(
    id: courseId,
    title: courseTitle,
    side: side,
    summary: head['Summary'] ?? '',
    chapters: _markNewMaterial(chapters),
  );
  if (course.summary.isEmpty) issues.add(const CourseIssue('file', 'missing Summary header'));
  issues.addAll(_consistencyIssues(course));
  return CourseParseResult(course, issues);
}

Chapter? _chapter(PgnGame<PgnNodeData> game, Side side, List<CourseIssue> issues) {
  final h = game.headers;
  final id = h['ChapterId'];
  if (id == null) {
    issues.add(CourseIssue(h['Chapter'] ?? 'chapter', 'missing ChapterId header'));
    return null;
  }
  void need(String name) {
    if ((h[name] ?? '').isEmpty) issues.add(CourseIssue(id, 'missing $name header'));
  }

  ['Chapter', 'Tier', 'Idea', 'Plan', 'Structure'].forEach(need);
  final tier = Tier.values.asNameMap()[h['Tier']];
  if (tier == null) issues.add(CourseIssue(id, 'Tier must be starter, club or advanced'));
  final kind = ChapterKind.values.asNameMap()[h['Kind'] ?? 'line'];
  if (kind == null) issues.add(CourseIssue(id, 'Kind must be line or punish'));

  final moves = <CourseMove>[];
  Position position = Chess.initial;
  PgnNode<PgnNodeData> node = game.moves;
  var ply = 0;
  while (node.children.isNotEmpty) {
    final alternatives = <CourseMove>[];
    for (final sideline in node.children.skip(1)) {
      final data = sideline.data;
      final wrong = data.nags?.any((n) => n == 2 || n == 4) ?? false;
      final parsed = _move(
        data,
        position,
        ply,
        wrong ? MoveVerdict.mistake : MoveVerdict.alternative,
        id,
        issues,
      );
      if (parsed == null) continue;
      if (parsed.why == null) {
        issues.add(CourseIssue('$id ${parsed.numbered}', 'sideline has no explanation'));
      }
      alternatives.add(parsed);
    }
    final main = node.children.first;
    final move = _move(main.data, position, ply, MoveVerdict.taught, id, issues, alternatives);
    if (move == null) break;
    if (move.mover == side && move.why == null) {
      issues.add(CourseIssue('$id ${move.numbered}', 'taught move has no explanation'));
    }
    moves.add(move);
    position = position.play(position.parseSan(main.data.san)!);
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
  return Chapter(
    id: id,
    title: h['Chapter'] ?? id,
    tier: tier ?? Tier.starter,
    kind: kind ?? ChapterKind.line,
    side: side,
    idea: h['Idea'] ?? '',
    plan: h['Plan'] ?? '',
    structure: h['Structure'] ?? '',
    moves: moves,
  );
}

CourseMove? _move(
  PgnNodeData data,
  Position position,
  int ply,
  MoveVerdict verdict,
  String chapterId,
  List<CourseIssue> issues, [
  List<CourseMove> alternatives = const [],
]) {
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
  final prose = <String>[];
  for (final raw in data.comments ?? const <String>[]) {
    final comment = PgnComment.fromPgn(raw);
    shapes.addAll(comment.shapes);
    if (comment.text != null) prose.add(comment.text!);
    for (final command in comment.commands) {
      final match = RegExp(r'^\[%claim\s+([^\]]+)\]$').firstMatch(command.trim());
      if (match == null) {
        issues.add(CourseIssue(where, 'unknown command $command'));
      } else {
        claims.addAll(match.group(1)!.trim().split(RegExp(r'\s+')));
      }
    }
  }
  for (final claim in claims) {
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
  );
}

/// Sets each chapter's [Chapter.startAt] to its first move that no earlier chapter showed.
List<Chapter> _markNewMaterial(List<Chapter> chapters) {
  final seen = <String>{};
  final result = <Chapter>[];
  for (final chapter in chapters) {
    String edge(CourseMove m) => '${m.keyBefore}>${m.uci}';
    final firstNew = chapter.moves.indexWhere((m) => !seen.contains(edge(m)));
    seen.addAll(chapter.moves.map(edge));
    result.add(
      Chapter(
        id: chapter.id,
        title: chapter.title,
        tier: chapter.tier,
        kind: chapter.kind,
        side: chapter.side,
        idea: chapter.idea,
        plan: chapter.plan,
        structure: chapter.structure,
        moves: chapter.moves,
        startAt: firstNew < 0 ? chapter.moves.length : firstNew,
      ),
    );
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
