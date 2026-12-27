import 'course.dart';

/// One replay of a line that asks for every due move it passes through.
class ReviewRun {
  const ReviewRun(this.chapter, this.asked);

  final Chapter chapter;

  /// Card ids to ask for, in the order the line reaches them.
  final List<String> asked;

  /// The replay stops after the last due move; the rest of the line is not needed.
  int get lastPly => chapter.learnerMoves.lastWhere((m) => m.card == asked.last).ply;
}

/// Groups due cards into as few line replays as possible.
///
/// A review always starts from the first move, so the learner sees how the position arose.
/// Asking for all due moves on the way avoids replaying the same opening moves again and again.
/// [only] limits the review to some chapters, such as one line.
List<ReviewRun> planReviews(
  Iterable<Course> courses,
  Set<String> dueCards, {
  bool Function(Chapter chapter)? only,
}) {
  final remaining = {...dueCards};
  final candidates = [
    for (final course in courses)
      for (final chapter in course.chapters)
        if (only == null || only(chapter)) chapter,
  ];
  final runs = <ReviewRun>[];
  while (remaining.isNotEmpty) {
    Chapter? best;
    var bestCards = const <String>[];
    for (final chapter in candidates) {
      final cards = [
        for (final move in chapter.learnerMoves)
          if (remaining.contains(move.card)) move.card,
      ];
      if (cards.length > bestCards.length) {
        best = chapter;
        bestCards = cards;
      }
    }
    // Cards from a course that is no longer installed have no line to replay.
    if (best == null) break;
    runs.add(ReviewRun(best, bestCards));
    remaining.removeAll(bestCards);
  }
  return runs;
}
