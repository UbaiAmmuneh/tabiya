import 'dart:math';

import 'package:tabiya_core/tabiya_core.dart';

import '../openings/reply_line.dart';

/// What the learner wants most. It decides how the day is filled.
enum Goal {
  /// Openings, lessons and puzzles in turn.
  all,

  /// A new line on most days.
  openings,

  /// Lessons and puzzles before openings.
  skills,
}

/// How much of what a day holds.
class DayPlan {
  const DayPlan({
    this.lines = 0,
    this.lessons = 0,
    this.quiz = 0,
    this.puzzles = 0,
    this.replies = 0,
    this.turns = false,
  });

  /// [minutes] is one of [choices].
  factory DayPlan.of(Goal goal, int minutes) => switch ((goal, minutes)) {
    (Goal.openings, <= 5) => const DayPlan(lines: 1, replies: 2, quiz: 5),
    (Goal.openings, <= 10) => const DayPlan(lines: 1, replies: 4, quiz: 5, puzzles: 3),
    (Goal.openings, <= 20) => const DayPlan(lines: 1, replies: 6, lessons: 1, quiz: 5, puzzles: 5),
    (Goal.openings, _) => const DayPlan(
      lines: 2,
      replies: mostReplies,
      lessons: 1,
      quiz: 10,
      puzzles: 8,
    ),
    (Goal.skills, <= 5) => const DayPlan(lessons: 1, puzzles: 3),
    (Goal.skills, <= 10) => const DayPlan(lessons: 1, puzzles: 8),
    (Goal.skills, <= 20) => const DayPlan(lines: 1, replies: 2, lessons: 1, quiz: 5, puzzles: 12),
    (Goal.skills, _) => const DayPlan(lines: 1, replies: 3, lessons: 2, quiz: 5, puzzles: 20),
    (Goal.all, <= 5) => const DayPlan(lines: 1, lessons: 1, puzzles: 3, turns: true),
    (Goal.all, <= 10) => const DayPlan(
      lines: 1,
      replies: 2,
      lessons: 1,
      quiz: 5,
      puzzles: 5,
      turns: true,
    ),
    (Goal.all, <= 20) => const DayPlan(lines: 1, replies: 4, lessons: 1, quiz: 5, puzzles: 8),
    (Goal.all, _) => const DayPlan(lines: 1, replies: 6, lessons: 2, quiz: 5, puzzles: 15),
  };

  /// Someone new to chess has only the rules to learn, and needs them for everything else.
  factory DayPlan.forBeginner(int minutes) => DayPlan(lessons: max(1, minutes ~/ 4));

  /// The minutes a learner can choose from.
  static const choices = [5, 10, 20, 30];

  final int lines;
  final int lessons;
  final int quiz;
  final int puzzles;

  /// Answers to other moves of the opponent, beside the lines the learner knows.
  final int replies;

  /// What the longest day asks for.
  static const mostReplies = 8;

  /// Whether a line and a lesson take turns from day to day, because there is only time for one.
  final bool turns;
}

enum SessionKind { review, lesson, line, replies, quiz, puzzles }

/// One piece of today's work.
class SessionPart {
  const SessionPart(
    this.kind, {
    this.isDone = false,
    this.count = 1,
    this.line,
    this.lesson,
    this.replies = const [],
  });

  final SessionKind kind;
  final bool isDone;

  /// Moves, replies, questions or puzzles that are left.
  final int count;
  final (Course, Chapter)? line;
  final (LessonGroup, Lesson)? lesson;
  final List<ReplyLine> replies;

  int get seconds => isDone
      ? 0
      : switch (kind) {
          SessionKind.review => count * 9,
          SessionKind.lesson => (lesson?.$2.steps.length ?? 5) * 35,
          SessionKind.line => line!.$2.moves.length * 9 + 60,
          SessionKind.replies => count * 30,
          SessionKind.quiz => count * 14,
          SessionKind.puzzles => count * 30,
        };
}

/// What the learner has already done, today and before.
class Progress {
  const Progress({
    this.dueMoves = 0,
    this.learned = const {},
    this.replies = const {},
    this.lessons = const {},
    this.puzzlesToday = 0,
    this.quizzedToday = false,
    this.practisedToday = false,
  });

  final int dueMoves;

  /// When each line, each reply and each lesson was first finished, by its id.
  final Map<String, DateTime> learned;
  final Map<String, DateTime> replies;
  final Map<String, DateTime> lessons;
  final int puzzlesToday;
  final bool quizzedToday;
  final bool practisedToday;
}

/// Today's work, in the order it is done.
///
/// Worked out from saved progress alone, so a session can be left at any point and picked up again.
class Session {
  const Session(this.parts, {this.isStarted = false});

  /// [lines], [replies] and [lessons] are the next ones to learn, as many as the plan may ask for.
  factory Session.of({
    required DayPlan plan,
    required Progress progress,
    required List<(Course, Chapter)> lines,
    required List<(LessonGroup, Lesson)> lessons,
    List<ReplyLine> replies = const [],
    required DateTime now,
  }) {
    int today(Map<String, DateTime> done) => done.values.where((at) => isSameDay(at, now)).length;
    final (linesToday, lessonsToday) = (today(progress.learned), today(progress.lessons));
    var (wantedLines, wantedLessons) = (plan.lines, plan.lessons);
    if (plan.turns && lines.isNotEmpty && lessons.isNotEmpty) {
      if (_isLineNext(progress, now)) {
        wantedLessons = 0;
      } else {
        wantedLines = 0;
      }
    }
    final hasOldLines = progress.learned.values.any((at) => !isSameDay(at, now));
    final puzzlesLeft = plan.puzzles - progress.puzzlesToday;
    final repliesToday = today(progress.replies);
    final repliesLeft = replies.take(max(0, plan.replies - repliesToday)).toList();
    return Session([
      if (progress.learned.isNotEmpty)
        SessionPart(SessionKind.review, isDone: progress.dueMoves == 0, count: progress.dueMoves),
      for (var i = 0; i < linesToday && i < wantedLines; i++)
        const SessionPart(SessionKind.line, isDone: true),
      for (final line in lines.take(wantedLines - linesToday.clamp(0, wantedLines)))
        SessionPart(SessionKind.line, line: line),
      // On the day of the very first line there is enough to learn.
      if (hasOldLines && repliesLeft.isNotEmpty)
        SessionPart(SessionKind.replies, count: repliesLeft.length, replies: repliesLeft)
      else if (plan.replies > 0 && repliesToday > 0)
        const SessionPart(SessionKind.replies, isDone: true),
      for (var i = 0; i < lessonsToday && i < wantedLessons; i++)
        const SessionPart(SessionKind.lesson, isDone: true),
      for (final lesson in lessons.take(wantedLessons - lessonsToday.clamp(0, wantedLessons)))
        SessionPart(SessionKind.lesson, lesson: lesson),
      // A quiz on the day of the very first line would repeat what was just learned.
      if (plan.quiz > 0 && hasOldLines)
        SessionPart(SessionKind.quiz, isDone: progress.quizzedToday, count: plan.quiz),
      if (plan.puzzles > 0)
        SessionPart(SessionKind.puzzles, isDone: puzzlesLeft <= 0, count: puzzlesLeft),
    ], isStarted: progress.practisedToday);
  }

  /// The same without asking about lines when none of the [learned] ones is left to ask about.
  Session about(Map<String, DateTime> learned, DateTime now) => Session([
    for (final part in parts)
      if (switch (part.kind) {
        SessionKind.review => learned.isNotEmpty,
        SessionKind.quiz => learned.values.any((at) => !isSameDay(at, now)),
        _ => true,
      })
        part,
  ], isStarted: isStarted);

  /// The one that was not learned last. What was learned today keeps its turn until tomorrow.
  static bool _isLineNext(Progress progress, DateTime now) {
    DateTime? latest(Map<String, DateTime> done) =>
        done.values.fold(null, (a, b) => a == null || b.isAfter(a) ? b : a);
    final (line, lesson) = (latest(progress.learned), latest(progress.lessons));
    if (line != null && isSameDay(line, now)) return true;
    if (lesson != null && isSameDay(lesson, now)) return false;
    return line == null || (lesson != null && lesson.isAfter(line));
  }

  final List<SessionPart> parts;

  /// Whether the learner has practised today.
  final bool isStarted;

  Iterable<SessionPart> get left => parts.where((part) => !part.isDone);
  bool get isDone => left.isEmpty;

  /// The line or lesson that is up next.
  SessionPart? get news => left.where((p) => p.line != null || p.lesson != null).firstOrNull;

  /// A rough length of what is left, never less than a minute.
  int get minutes => (left.fold(0, (n, part) => n + part.seconds) / 60).ceil().clamp(1, 90);
}

bool isSameDay(DateTime a, DateTime b) {
  final (x, y) = (a.toLocal(), b.toLocal());
  return x.year == y.year && x.month == y.month && x.day == y.day;
}

/// The [learned] lines that still exist. Those the learner added can be deleted again.
Map<String, DateTime> existingLines(Iterable<Course> courses, Map<String, DateTime> learned) => {
  for (final course in courses)
    for (final chapter in course.chapters) chapter.id: ?learned[chapter.id],
};

/// The lines to learn next: the easiest ones left in the openings the learner has chosen, taking
/// turns between them. Once those are finished, other openings.
List<(Course, Chapter)> nextLines(
  List<Course> courses,
  Set<String> chosen,
  Set<String> learned,
  int count,
) {
  final done = {...learned};
  final lines = <(Course, Chapter)>[];
  while (lines.length < count) {
    final line = _nextLine(courses, chosen, done);
    if (line == null) break;
    lines.add(line);
    done.add(line.$2.id);
  }
  return lines;
}

(Course, Chapter)? _nextLine(List<Course> courses, Set<String> chosen, Set<String> learned) {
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

/// The lessons to go on with: those not finished yet, beginning with the group that suits the
/// learner. Easier groups come last, for whoever wants them.
List<(LessonGroup, Lesson)> nextLessons(
  List<LessonGroup> groups,
  Set<String> done, {
  String? from,
  int count = 1,
}) {
  final start = groups.indexWhere((g) => g.id == from);
  final ordered = start < 0 ? groups : [...groups.skip(start), ...groups.take(start)];
  return [
    for (final group in ordered)
      for (final lesson in group.lessons)
        if (!done.contains(lesson.id)) (group, lesson),
  ].take(count).toList();
}
