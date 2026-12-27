import 'package:tabiya_core/tabiya_core.dart';

/// Today's work, in the order it is done.
///
/// Worked out from saved progress alone, so a session can be left at any point and picked up again.
class Session {
  const Session({
    required this.dueMoves,
    required this.reviewedToday,
    required this.newLine,
    required this.learnedToday,
    required this.quizQuestions,
    required this.quizzedToday,
  });

  factory Session.of({
    required List<ReviewRun> due,
    required bool reviewedToday,
    required (Course, Chapter)? nextLine,
    required Map<String, DateTime> learned,
    required bool quizzedToday,
    required DateTime now,
  }) => Session(
    dueMoves: due.fold(0, (n, run) => n + run.asked.length),
    reviewedToday: reviewedToday,
    newLine: nextLine,
    learnedToday: learned.values.any((at) => isSameDay(at, now)),
    // A quiz on the day of the very first line would repeat what was just learned.
    quizQuestions: learned.values.any((at) => !isSameDay(at, now)) ? 5 : 0,
    quizzedToday: quizzedToday,
  );

  final int dueMoves;
  final bool reviewedToday;
  final (Course, Chapter)? newLine;
  final bool learnedToday;
  final int quizQuestions;
  final bool quizzedToday;

  bool get hasReview => dueMoves > 0;
  bool get hasNewLine => newLine != null && !learnedToday;
  bool get hasQuiz => quizQuestions > 0 && !quizzedToday;
  bool get isDone => !hasReview && !hasNewLine && !hasQuiz;

  /// Whether any part of today's session is already behind the learner.
  bool get isStarted => reviewedToday || learnedToday || quizzedToday;

  /// A rough length of what is left, never less than a minute.
  int get minutes {
    var seconds = 0;
    if (hasReview) seconds += dueMoves * 9;
    if (hasNewLine) seconds += newLine!.$2.moves.length * 9 + 60;
    if (hasQuiz) seconds += quizQuestions * 14;
    return (seconds / 60).ceil().clamp(1, 60);
  }
}

bool isSameDay(DateTime a, DateTime b) {
  final (x, y) = (a.toLocal(), b.toLocal());
  return x.year == y.year && x.month == y.month && x.day == y.day;
}

/// The line to learn next: the easiest one left in the openings the learner has chosen, taking
/// turns between them. Once those are finished, another opening.
(Course, Chapter)? nextLine(List<Course> courses, Set<String> chosen, Set<String> learned) {
  (Course, Chapter)? best;
  (int, int, int, int)? bestRank;
  for (final course in courses) {
    final chapter = nextChapter(course, learned);
    if (chapter == null) continue;
    final rank = (
      chosen.contains(course.id) ? 0 : 1,
      chapter.tier.index,
      course.chapters.where((c) => learned.contains(c.id)).length,
      course.order,
    );
    if (bestRank == null || _isBefore(rank, bestRank)) {
      best = (course, chapter);
      bestRank = rank;
    }
  }
  return best;
}

/// The first unfinished chapter of the lowest tier.
Chapter? nextChapter(Course course, Set<String> learned) {
  for (final tier in Tier.values) {
    for (final chapter in course.chapters) {
      if (chapter.tier == tier && !learned.contains(chapter.id)) return chapter;
    }
  }
  return null;
}

bool _isBefore((int, int, int, int) a, (int, int, int, int) b) {
  final (x, y) = ([a.$1, a.$2, a.$3, a.$4], [b.$1, b.$2, b.$3, b.$4]);
  for (var i = 0; i < x.length; i++) {
    if (x[i] != y[i]) return x[i] < y[i];
  }
  return false;
}
