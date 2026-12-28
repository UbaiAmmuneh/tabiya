import 'dart:math';

import 'course.dart';
import 'memory.dart';

/// How many of the learner's moves in [course] are remembered how well.
Map<Mastery, int> masteryOf(Course course, Map<String, CardState> cards) {
  final counts = {for (final mastery in Mastery.values) mastery: 0};
  for (final id in course.cards.keys) {
    counts.update(cards[id]?.mastery ?? Mastery.unseen, (n) => n + 1);
  }
  return counts;
}

/// When every move that can be reviewed is due, the earliest first.
///
/// Moves of a course that is no longer there cannot be, so they are left out here as they are in
/// `planReviews`. The number due by a time is therefore the number Today asks for at that time.
List<DateTime> reviewTimes(Iterable<Course> courses, Map<String, CardState> cards) => [
  for (final id in {for (final course in courses) ...course.cards.keys})
    if (cards[id] case final card?) card.due,
]..sort();

/// How many moves fall due on each of the next [days] days, beginning with today and everything
/// that is still waiting.
List<int> reviewsToCome(List<DateTime> times, DateTime now, {int days = 7}) {
  final counts = List.filled(days, 0);
  for (final time in times) {
    final local = time.toLocal();
    // Counted in calendar days, which are not always 24 hours long.
    final ahead = DateTime.utc(
      local.year,
      local.month,
      local.day,
    ).difference(DateTime.utc(now.year, now.month, now.day)).inDays;
    if (ahead < days) counts[max(0, ahead)]++;
  }
  return counts;
}

/// When to remind somebody of their reviews, and of how many: at [minuteOfDay] on each of the next
/// [days] days, if anything waits by then. After that nobody hears from us.
List<({DateTime at, int due})> reviewReminders(
  List<DateTime> times,
  DateTime now, {
  required int minuteOfDay,
  int days = 14,
}) {
  // Written as a time of day, because not every day is 24 hours long.
  DateTime on(int day) => DateTime(now.year, now.month, now.day + day, 0, minuteOfDay);
  final first = on(0).isAfter(now) ? 0 : 1;
  return [
    for (var day = first; day < first + days; day++)
      if (times.where((time) => !time.isAfter(on(day))).length case final due when due > 0)
        (at: on(day), due: due),
  ];
}

/// What a learner can look back on.
enum MilestoneKind {
  /// The first line known by heart.
  firstLine,

  /// The first lesson.
  firstLesson,

  /// Every lesson of a group.
  group,

  /// Every line of an opening.
  opening,

  /// A level beaten without the coach.
  level,

  /// A round number of solved puzzles.
  puzzles,

  /// A round number of days with practice.
  days,
}

/// Something reached, or the next one within reach.
class Milestone {
  const Milestone(this.kind, {this.id = '', required this.done, required this.of, this.at});

  final MilestoneKind kind;

  /// Which group or opening.
  final String id;

  /// How much of it is done, such as 8 of 20 lines. For a level both count levels.
  final int done;
  final int of;

  /// When it was reached. Null when it was not yet.
  final DateTime? at;

  double get share => of == 0 ? 0 : done / of;
}

/// Works out what was reached and what comes next from what is stored anyway. There are no points, and
/// nothing is lost by a pause.
class Milestones {
  const Milestones({required this.reached, required this.next});

  factory Milestones.of({
    required Map<String, DateTime> learned,
    required Iterable<Course> courses,
    required Map<String, DateTime> lessons,

    /// The ids of the lessons in every group.
    required Map<String, List<String>> groups,

    /// When each level was first beaten.
    required Map<int, DateTime> beaten,
    required int levels,

    /// The times of solved puzzles, the earliest first.
    required List<DateTime> puzzles,

    /// One time from every day with practice.
    required Iterable<DateTime> days,
  }) {
    final reached = <Milestone>[];
    final next = <Milestone>[];

    void first(MilestoneKind kind, Iterable<DateTime> times) {
      final sorted = times.toList()..sort();
      if (sorted.isEmpty) return next.add(Milestone(kind, done: 0, of: 1));
      reached.add(Milestone(kind, done: 1, of: 1, at: sorted.first));
    }

    /// Everything that belongs to one thing, such as the lines of an opening.
    void whole(MilestoneKind kind, String id, Iterable<String> parts, Map<String, DateTime> done) {
      final times = [for (final part in parts) ?done[part]]..sort();
      if (times.isEmpty) return;
      final isAll = times.length == parts.length;
      (isAll ? reached : next).add(
        Milestone(
          kind,
          id: id,
          done: times.length,
          of: parts.length,
          at: isAll ? times.last : null,
        ),
      );
    }

    void round(MilestoneKind kind, List<DateTime> times, List<int> marks) {
      for (final mark in marks) {
        if (times.length < mark) {
          if (times.isNotEmpty) next.add(Milestone(kind, done: times.length, of: mark));
          return;
        }
        reached.add(Milestone(kind, done: mark, of: mark, at: times[mark - 1]));
      }
    }

    first(MilestoneKind.firstLine, learned.values);
    first(MilestoneKind.firstLesson, lessons.values);
    for (final MapEntry(key: id, value: parts) in groups.entries) {
      whole(MilestoneKind.group, id, parts, lessons);
    }
    for (final course in courses.where((course) => !course.isOwn)) {
      whole(MilestoneKind.opening, course.id, [for (final c in course.chapters) c.id], learned);
    }
    for (final MapEntry(key: level, value: at) in beaten.entries) {
      reached.add(Milestone(MilestoneKind.level, done: level, of: level, at: at));
    }
    final best = beaten.keys.fold(0, max);
    if (best > 0 && best < levels) {
      next.add(Milestone(MilestoneKind.level, done: best, of: best + 1));
    }
    round(MilestoneKind.puzzles, puzzles, const [10, 100, 500, 1000, 5000]);
    round(MilestoneKind.days, days.toList()..sort(), const [7, 30, 100, 365]);

    return Milestones(
      reached: reached..sort((a, b) => b.at!.compareTo(a.at!)),
      next: next..sort((a, b) => b.share.compareTo(a.share)),
    );
  }

  /// The latest first.
  final List<Milestone> reached;

  /// Those begun already, the nearest first, and the very first line and lesson.
  final List<Milestone> next;
}

/// How puzzles with one theme went.
typedef ThemeResult = ({String theme, int solved, int tried});

/// The themes that go worse than the rest, the worst first.
///
/// Fewer than [atLeast] tries say nothing about a theme.
List<ThemeResult> weakThemes(Iterable<ThemeResult> themes, {int atLeast = 10, int count = 3}) {
  double share(ThemeResult t) => t.solved / t.tried;
  final known = themes.where((t) => t.tried >= atLeast).toList();
  if (known.length < 2) return const [];
  final usual =
      known.fold(0, (n, t) => n + t.solved) / max(1, known.fold(0, (n, t) => n + t.tried));
  return (known.where((t) => share(t) < usual - 0.02).toList()
        ..sort((a, b) => share(a).compareTo(share(b))))
      .take(count)
      .toList();
}

/// The last value of every day, the earliest day first.
List<({DateTime at, double value})> dayByDay(Iterable<({DateTime at, double value})> values) {
  final days = <DateTime, ({DateTime at, double value})>{};
  for (final value in values.toList()..sort((a, b) => a.at.compareTo(b.at))) {
    days[DateTime(value.at.year, value.at.month, value.at.day)] = value;
  }
  return days.values.toList();
}
