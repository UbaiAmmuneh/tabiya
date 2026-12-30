import 'dart:math';

import 'package:dartchess/dartchess.dart';

import 'course.dart';
import 'course_parser.dart';

/// Every move any course teaches, by side and position.
///
/// A learner who knows the Italian will play Bc4 in a Ruy Lopez lesson. That is a good move, so
/// it must never count as an error there.
class TaughtMoves {
  TaughtMoves(Iterable<Course> courses) {
    final gambits = <int, List<(Course, CourseMove)>>{1: [], 2: []};
    for (final course in courses) {
      final risks = <String, int>{};
      for (final chapter in course.lines) {
        for (final move in chapter.learnerMoves) {
          risks.update(move.card, (r) => min(r, chapter.risk), ifAbsent: () => chapter.risk);
        }
        if (chapter.unsound || course.isOwn) continue;
        _sound.addAll(chapter.learnerMoves.map((move) => move.card));
      }
      for (final move in course.cards.values) {
        final risk = risks[move.card]!;
        risk == 0 ? _add(course, move) : gambits[risk]!.add((course, move));
      }
    }
    for (final gambit in gambits.values) {
      for (final (course, move) in gambit) {
        _add(course, move);
      }
    }
  }

  void _add(Course course, CourseMove move) =>
      (_moves['${move.mover.name}|${move.keyBefore}'] ??= []).add((course, move));

  static final none = TaughtMoves(const []);

  final Map<String, List<(Course, CourseMove)>> _moves = {};
  final Set<String> _sound = {};

  /// Whether only an unsound gambit teaches [move]. That makes it no good move anywhere else.
  bool isGamble(CourseMove move) => !_sound.contains(move.card);

  /// What the courses play in a position: sound lines first, then gambits, and unsound ones last. Whoever
  /// asks what to learn against a move should hear of the sound answer first.
  List<(Course, CourseMove)> at(Side side, String key) => _moves['${side.name}|$key'] ?? const [];

  /// The course move matching [played] where [expected] was asked for, if a course teaches it.
  ///
  /// What the course says about its own position counts first. Lines of the learner's own prove
  /// nothing, because nobody has checked them.
  CourseMove? instead(CourseMove expected, Move played) {
    final isMistake = expected.alternatives.any(
      (move) => move.verdict == MoveVerdict.mistake && move.matches(played),
    );
    if (isMistake) return null;
    for (final (course, move) in at(expected.mover, expected.keyBefore)) {
      if (course.isOwn || isGamble(move)) continue;
      if (move.uci != expected.uci && move.matches(played)) return move;
    }
    return null;
  }
}

/// Contradictions between courses, which no single file can show.
List<CourseIssue> checkTogether(List<Course> courses) {
  final issues = <CourseIssue>[];
  final taught = TaughtMoves(courses);
  final ids = <String>{};
  final orders = <int, String>{};
  for (final course in courses) {
    if (!ids.add(course.id)) issues.add(CourseIssue(course.id, 'course id used twice'));
    final clash = orders[course.order];
    if (clash != null) issues.add(CourseIssue(course.id, 'has the same Order as $clash'));
    orders[course.order] = course.id;
    for (final chapter in course.chapters) {
      if (!ids.add(chapter.id)) issues.add(CourseIssue(chapter.id, 'chapter id used twice'));
      final replies = chapter.moves.where((m) => m.mover != chapter.side);
      if (chapter.kind == ChapterKind.punish &&
          replies.every(
            (m) => taught
                .at(m.mover, m.keyBefore)
                .any((t) => t.$2.uci == m.uci && !taught.isGamble(t.$2)),
          )) {
        final owner = taught.at(replies.last.mover, replies.last.keyBefore).first.$1.id;
        issues.add(
          CourseIssue(chapter.id, 'punishes ${replies.last.numbered}, but $owner teaches it'),
        );
      }
      for (final move in chapter.learnerMoves) {
        for (final other in move.alternatives) {
          if (other.verdict != MoveVerdict.mistake) continue;
          for (final (owner, good) in taught.at(other.mover, other.keyBefore)) {
            if (good.uci != other.uci || taught.isGamble(good)) continue;
            issues.add(
              CourseIssue(
                '${chapter.id} ${other.numbered}',
                'is called a mistake here, but ${owner.id} teaches it',
              ),
            );
          }
        }
      }
    }
  }
  return issues;
}
