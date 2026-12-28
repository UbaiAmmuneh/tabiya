import 'dart:io' as io;
import 'dart:math';

import 'package:dartchess/dartchess.dart' show Side;
import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

/// How reviews were planned at first: easy to follow, and slow when a thousand moves are due.
List<ReviewRun> planSlowly(
  List<Course> courses,
  Set<String> due, {
  bool Function(Chapter chapter)? only,
}) {
  final remaining = {...due};
  final runs = <ReviewRun>[];
  while (remaining.isNotEmpty) {
    Chapter? best;
    var most = const <String>[];
    for (final chapter in courses.expand((course) => course.chapters)) {
      if (only != null && !only(chapter)) continue;
      final cards = [
        for (final move in chapter.learnerMoves)
          if (remaining.contains(move.card)) move.card,
      ];
      if (cards.length > most.length) (best, most) = (chapter, cards);
    }
    if (best == null) break;
    runs.add(ReviewRun(best, most));
    remaining.removeAll(most);
  }
  return runs;
}

void main() {
  final courses = [
    for (final file in io.Directory('../../content/courses').listSync().whereType<io.File>())
      if (file.path.endsWith('.pgn')) ?parseCourse(file.readAsStringSync(), isProven: true).course,
  ]..sort((a, b) => a.order.compareTo(b.order));
  final cards = [for (final course in courses) ...course.cards.keys];

  test('reviews are planned as before, whatever is due', () {
    List<(String, String)> told(List<ReviewRun> runs) => [
      for (final run in runs) (run.chapter.id, run.asked.join(' ')),
    ];
    final random = Random(5);
    for (final size in [0, 1, 1, 2, 3, 5, 8, 13, 20, 40, 60, 100, 200, 400, cards.length]) {
      // Some moves belong to courses that are no longer there.
      final due = {'white|gone|e2e4', ...(cards..shuffle(random)).take(size)};
      final some = (courses.toList()..shuffle(random)).take(1 + random.nextInt(courses.length));
      expect(told(planReviews(courses, due)), told(planSlowly(courses, due)), reason: '$size due');
      expect(
        told(planReviews(some, due, only: (chapter) => chapter.tier == Tier.starter)),
        told(planSlowly(some.toList(), due, only: (chapter) => chapter.tier == Tier.starter)),
        reason: '$size due, some courses',
      );
    }
  });

  test('a move that a line comes to twice is asked twice', () {
    final own = ownCourse(
      side: Side.white,
      title: '',
      summary: '',
      lines: [(id: 1, title: '', pgn: '1. Nf3 Nf6 2. Ng1 Ng8 3. Nf3 Nf6 4. Ng1 Ng8 5. e4 *')],
    )!;
    final due = own.cards.keys.toSet();
    expect(due, hasLength(3));
    final [run] = planReviews([own], due);
    expect(run.asked, hasLength(5));
    expect(run.asked, planSlowly([own], due).single.asked);
  });
}
