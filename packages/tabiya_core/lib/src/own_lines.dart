import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'move_tree.dart';
import 'position_key.dart';

/// The most moves of both sides that a line of one's own can have.
const longestOwnLine = 40;

/// A line someone added to what they want to remember.
typedef OwnLineText = ({int id, String title, String pgn});

/// The lines in [tree] that a player of [side] can learn, main line first.
///
/// Every reply of the opponent opens a line. Where the learner has several moves only the first counts,
/// because nobody can be asked for two moves at once. A line ends with a move of the learner, and at
/// [longestOwnLine]: what comes later in a game is not an opening.
List<List<MoveNode>> linesToLearn(MoveTree tree, Side side) {
  final lines = <List<MoveNode>>[];
  void walk(MoveNode node) {
    if (node.children.isEmpty || node.path.length == longestOwnLine) {
      if (_learnable(node.path, side) case final line when line.isNotEmpty) lines.add(line);
      return;
    }
    (node.position.turn == side ? node.children.take(1) : node.children).forEach(walk);
  }

  walk(tree.start);
  // A reply without an answer leaves only the moves before it, which other lines hold already.
  final inside = {for (final line in lines) ...line.take(line.length - 1)};
  final seen = <MoveNode>{};
  return [
    for (final line in lines)
      if (!inside.contains(line.last) && seen.add(line.last)) line,
  ];
}

/// The moves to [node] as a line to learn. Empty when the learner has no move in it.
List<MoveNode> lineTo(MoveNode node, Side side) =>
    _learnable(node.path.take(longestOwnLine).toList(), side);

List<MoveNode> _learnable(List<MoveNode> path, Side side) {
  final last = path.lastIndexWhere((node) => node.parent!.position.turn == side);
  return path.sublist(0, last + 1);
}

/// Whether [side] has two moves in one position of [tree], of which only one can be learned.
bool hasTwoAnswers(MoveTree tree, Side side) {
  bool look(MoveNode node) =>
      (node.position.turn == side && node.children.length > 1) || node.children.any(look);
  return look(tree.start);
}

/// One line with its comments, as a PGN.
String linePgn(List<MoveNode> line) {
  final tree = MoveTree();
  var at = tree.start;
  for (final node in line) {
    at = tree.play(at, readMove(node.uci)!)!
      ..comment = node.comment
      ..sign = node.sign
      ..shapes = node.shapes;
  }
  return tree.toPgn();
}

/// Puts someone's own lines into a course, so that they are learned, reviewed and played like taught
/// ones. Null when there are none.
///
/// Nobody wrote reasons for these moves. What the learner noted takes their place.
Course? ownCourse({
  required Side side,
  required String title,
  required String summary,
  required List<OwnLineText> lines,
}) {
  final chapters = [for (final line in lines) ?_chapter(line, side)];
  if (chapters.isEmpty) return null;
  return Course(
    id: Course.ownId(side),
    title: title,
    side: side,
    summary: summary,
    // Before every bundled course.
    order: side == Side.white ? -2 : -1,
    chapters: markNewMaterial(chapters),
  );
}

/// Which of the learner's lines [chapter] was made from.
int ownLineId(Chapter chapter) => int.parse(chapter.id.substring(_prefix.length));

const _prefix = 'own-';

Chapter? _chapter(OwnLineText line, Side side) {
  final nodes = MoveTree.fromPgn(line.pgn)?.start.last.path ?? const [];
  if (nodes.isEmpty) return null;
  return Chapter(
    id: '$_prefix${line.id}',
    title: line.title,
    tier: Tier.starter,
    kind: ChapterKind.line,
    side: side,
    idea: '',
    plan: '',
    structure: '',
    moves: [for (final (ply, node) in nodes.indexed) _move(node, ply)],
  );
}

CourseMove _move(MoveNode node, int ply) {
  final (before, after) = (node.parent!.position.fen, node.position.fen);
  return CourseMove(
    san: node.san,
    uci: node.uci,
    fenBefore: before,
    fenAfter: after,
    keyBefore: keyFromFen(before),
    keyAfter: keyFromFen(after),
    mover: node.parent!.position.turn,
    ply: ply,
    verdict: MoveVerdict.taught,
    why: node.comment.isEmpty ? null : node.comment,
    shapes: node.shapes,
  );
}
