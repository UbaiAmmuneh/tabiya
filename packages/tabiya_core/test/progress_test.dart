import 'dart:io';

import 'package:tabiya_core/tabiya_core.dart';
import 'package:test/test.dart';

void main() {
  final course = parseCourse(
    File('../../content/courses/italian-game.pgn').readAsStringSync(),
  ).course!;
  final scheduler = MemoryScheduler(fuzz: false);
  final now = DateTime(2027, 3, 26, 9);
  const good = Answer(wrongTries: 0, usedHint: false, took: Duration(seconds: 5));

  /// A card answered well at each of these times.
  CardState known(List<DateTime> times) =>
      times.fold(CardState.fresh(0, times.first), (state, at) => scheduler.review(state, good, at));

  test('every move of an opening is counted once, by how well it is remembered', () {
    final ids = course.cards.keys.toList();
    final cards = {
      ids[0]: known([now]),
      ids[1]: known([
        for (final day in [200, 190, 160, 80]) now.subtract(Duration(days: day)),
      ]),
    };
    final counts = masteryOf(course, cards);
    expect(counts.values.reduce((a, b) => a + b), ids.length);
    expect(counts[Mastery.learning], 1);
    expect(counts[Mastery.mastered], 1);
    expect(counts[Mastery.unseen], ids.length - 2);
  });

  test('the reviews to come are the ones Today will ask for', () {
    final cards = <String, CardState>{
      for (final (i, id) in course.cards.keys.indexed)
        id: known([now.subtract(Duration(days: 20 + i)), now.subtract(Duration(days: 12 - i % 9))]),
      'an opening that is gone': known([now.subtract(const Duration(days: 30))]),
    };
    final times = reviewTimes([course], cards);
    for (final ahead in [0, 1, 3, 6, 30]) {
      final then = DateTime(now.year, now.month, now.day + ahead, 23, 59);
      final due = {
        for (final MapEntry(:key, :value) in cards.entries)
          if (value.isDue(then)) key,
      };
      final asked = planReviews([course], due).fold(0, (n, run) => n + run.asked.length);
      expect(times.where((time) => !time.isAfter(then.toUtc())), hasLength(asked));
      if (ahead < 7) {
        expect(reviewsToCome(times, now).take(ahead + 1).fold(0, (a, b) => a + b), asked);
      }
    }
  });

  test('days are counted by the calendar, also when the clocks change', () {
    // In most of Europe the night before 28 March 2027 has 23 hours.
    final times = [
      DateTime(2027, 3, 20).toUtc(),
      DateTime(2027, 3, 26, 23, 30).toUtc(),
      DateTime(2027, 3, 27, 0, 30).toUtc(),
      DateTime(2027, 3, 29, 0, 30).toUtc(),
      DateTime(2027, 4, 2).toUtc(),
    ];
    expect(reviewsToCome(times, now), [2, 1, 0, 1, 0, 0, 0]);
  });

  group('milestones', () {
    DateTime day(int n) => DateTime(2027, 1, n, 12);
    final lines = [for (final chapter in course.chapters) chapter.id];
    Milestones of({
      Map<String, DateTime> learned = const {},
      Map<String, DateTime> lessons = const {},
      Map<int, DateTime> beaten = const {},
      List<DateTime> puzzles = const [],
      List<DateTime> days = const [],
    }) => Milestones.of(
      learned: learned,
      courses: [course],
      lessons: lessons,
      groups: const {
        'rules': ['a', 'b'],
      },
      beaten: beaten,
      levels: 12,
      puzzles: puzzles,
      days: days,
    );

    test('someone new sees only the first two', () {
      final milestones = of();
      expect(milestones.reached, isEmpty);
      expect(
        milestones.next.map((m) => m.kind),
        unorderedEquals([MilestoneKind.firstLine, MilestoneKind.firstLesson]),
      );
    });

    test('what was reached has the day it was reached, the latest first', () {
      final milestones = of(
        learned: {for (final (i, id) in lines.indexed) id: day(i + 3)},
        lessons: {'a': day(1), 'b': day(2)},
        beaten: {1: day(28), 3: day(29)},
      );
      expect(milestones.reached.map((m) => (m.kind, m.id, m.at)), [
        (MilestoneKind.level, '', day(29)),
        (MilestoneKind.level, '', day(28)),
        (MilestoneKind.opening, course.id, day(lines.length + 2)),
        (MilestoneKind.firstLine, '', day(3)),
        (MilestoneKind.group, 'rules', day(2)),
        (MilestoneKind.firstLesson, '', day(1)),
      ]);
      expect(milestones.next.single.of, 4);
    });

    test('the nearest comes next, with how far it is', () {
      final milestones = of(
        learned: {lines.first: day(1)},
        lessons: {'a': day(1)},
        puzzles: [for (var i = 0; i < 90; i++) day(1 + i ~/ 9)],
        days: [day(1), day(2)],
      );
      final next = milestones.next;
      expect((next.first.kind, next.first.done, next.first.of), (MilestoneKind.puzzles, 90, 100));
      expect((next[1].kind, next[1].done, next[1].of), (MilestoneKind.group, 1, 2));
      expect(next.map((m) => m.kind), contains(MilestoneKind.opening));
      final ten = milestones.reached.singleWhere((m) => m.kind == MilestoneKind.puzzles);
      expect(ten.at, day(2));
    });
  });

  test('a weak theme was tried often enough and goes worse than the others', () {
    const results = [
      (theme: 'fork', solved: 18, tried: 20),
      (theme: 'pin', solved: 5, tried: 12),
      (theme: 'skewer', solved: 0, tried: 9),
      (theme: 'mateIn2', solved: 6, tried: 10),
    ];
    expect(weakThemes(results).map((t) => t.theme), ['pin', 'mateIn2']);
    expect(weakThemes(results.take(1)), isEmpty);
    expect(weakThemes([results[0], results[0]]), isEmpty);
  });

  test('a chart over time has one value for each day', () {
    final values = [
      (at: DateTime(2027, 1, 2, 9), value: 820.0),
      (at: DateTime(2027, 1, 1, 9), value: 800.0),
      (at: DateTime(2027, 1, 2, 20), value: 840.0),
    ];
    expect(dayByDay(values).map((v) => v.value), [800, 840]);
  });

  group('reminders', () {
    final now = DateTime(2027, 1, 4, 18);
    final times = [
      DateTime(2027, 1, 4, 18, 30).toUtc(),
      DateTime(2027, 1, 4, 19).toUtc(),
      DateTime(2027, 1, 6, 19, 1).toUtc(),
      DateTime(2027, 1, 30).toUtc(),
    ];

    test('name what waits at that time, for two weeks', () {
      final reminders = reviewReminders(times, now, minuteOfDay: 19 * 60);
      expect(reminders, hasLength(14));
      expect(reminders.first, (at: DateTime(2027, 1, 4, 19), due: 2));
      expect(reminders[2], (at: DateTime(2027, 1, 6, 19), due: 2));
      expect(reminders[3], (at: DateTime(2027, 1, 7, 19), due: 3));
      expect(reminders.last, (at: DateTime(2027, 1, 17, 19), due: 3));
    });

    test('begin tomorrow once the time has passed', () {
      final reminders = reviewReminders(times, now, minuteOfDay: 18 * 60);
      expect(reminders.first.at, DateTime(2027, 1, 5, 18));
      expect(reminders.last.at, DateTime(2027, 1, 18, 18));
    });

    test('leave out days on which nothing waits', () {
      final reminders = reviewReminders(times.sublist(2), now, minuteOfDay: 19 * 60);
      expect(reminders.first.at, DateTime(2027, 1, 7, 19));
      expect(reminders, hasLength(11));
      expect(reviewReminders(const [], now, minuteOfDay: 60), isEmpty);
    });
  });
}
