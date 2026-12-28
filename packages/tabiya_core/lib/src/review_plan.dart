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
  if (dueCards.isEmpty) return [];
  // The due cards of every line, and for every card the lines it is in, once for each time it comes up.
  final lines = <(Chapter, List<String>)>[];
  final places = <String, List<int>>{};
  for (final course in courses) {
    for (final chapter in course.chapters) {
      if (only != null && !only(chapter)) continue;
      final cards = [
        for (final move in chapter.learnerMoves)
          if (move.card case final card when dueCards.contains(card)) card,
      ];
      for (final card in cards) {
        (places[card] ??= []).add(lines.length);
      }
      lines.add((chapter, cards));
    }
  }
  // How many cards of each line no run asks for yet. Counting them anew for every run would take a
  // noticeable time once a thousand moves are due.
  final left = [for (final (_, cards) in lines) cards.length];
  final planned = <String>{};
  final runs = <ReviewRun>[];
  while (true) {
    var best = -1;
    for (final (i, count) in left.indexed) {
      if (count > (best < 0 ? 0 : left[best])) best = i;
    }
    // Cards from a course that is no longer installed have no line to replay.
    if (best < 0) return runs;
    final (chapter, cards) = lines[best];
    final asked = [
      for (final card in cards)
        if (!planned.contains(card)) card,
    ];
    runs.add(ReviewRun(chapter, asked));
    for (final card in asked) {
      if (!planned.add(card)) continue;
      for (final line in places[card]!) {
        left[line]--;
      }
    }
  }
}
