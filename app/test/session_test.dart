import 'package:flutter_test/flutter_test.dart';
import 'package:tabiya/today/session.dart';

import 'support.dart';

void main() {
  final now = DateTime(2027, 1, 4, 9);
  final yesterday = now.subtract(const Duration(days: 1));
  final before = now.subtract(const Duration(days: 2));
  final lines = [for (final chapter in italian.chapters) (italian, chapter)];
  final lessons = [for (final lesson in allLessons.first.lessons) (allLessons.first, lesson)];

  Session day(DayPlan plan, Progress progress, {bool hasLines = true, bool hasLessons = true}) =>
      Session.of(
        plan: plan,
        progress: progress,
        lines: hasLines ? lines : const [],
        lessons: hasLessons ? lessons : const [],
        now: now,
      );
  List<SessionKind> kinds(Session session) => [for (final part in session.parts) part.kind];

  test('lines that were deleted are not asked about', () {
    final plan = DayPlan.of(Goal.openings, 20);
    final [first, second, ...] = italian.chapters;
    final progress = Progress(learned: {'own-1': before, first.id: yesterday, second.id: now});
    final existing = existingLines([italian], progress.learned);
    expect(existing, {first.id: yesterday, second.id: now});
    final session = day(plan, progress);
    expect(kinds(session.about(existing, now)), kinds(session));
    // The quiz would ask about the line that was learned a moment ago.
    expect(
      kinds(session.about({second.id: now}, now)),
      [...kinds(session)]..remove(SessionKind.quiz),
    );
    final none = kinds(session.about(const {}, now));
    expect(none, isNot(contains(SessionKind.quiz)));
    expect(none, isNot(contains(SessionKind.review)));
    expect(none, containsAll([SessionKind.lesson, SessionKind.puzzles]));
  });

  test('a line and a lesson take turns when there is time for only one', () {
    final plan = DayPlan.of(Goal.all, 10);
    expect(kinds(day(plan, const Progress())), [SessionKind.line, SessionKind.puzzles]);
    expect(kinds(day(plan, Progress(learned: {'a': yesterday}))), [
      SessionKind.review,
      SessionKind.lesson,
      SessionKind.quiz,
      SessionKind.puzzles,
    ]);
    expect(kinds(day(plan, Progress(learned: {'a': before}, lessons: {'b': yesterday}))), [
      SessionKind.review,
      SessionKind.line,
      SessionKind.quiz,
      SessionKind.puzzles,
    ]);
  });

  test('what was learned today does not change whose turn it is', () {
    final plan = DayPlan.of(Goal.all, 10);
    final afterLesson = day(plan, Progress(learned: {'a': yesterday}, lessons: {'b': now}));
    expect(kinds(afterLesson), contains(SessionKind.lesson));
    expect(kinds(afterLesson), isNot(contains(SessionKind.line)));
    expect(afterLesson.news, isNull);
    final afterLine = day(plan, Progress(learned: {'a': now}, lessons: {'b': yesterday}));
    expect(afterLine.parts.where((p) => p.kind == SessionKind.line).single.isDone, isTrue);
    expect(kinds(afterLine), isNot(contains(SessionKind.lesson)));
  });

  test('when one of them is finished for good, the other has every turn', () {
    final plan = DayPlan.of(Goal.all, 10);
    final progress = Progress(learned: {'a': yesterday}, lessons: {'b': before});
    expect(kinds(day(plan, progress, hasLessons: false)), contains(SessionKind.line));
    expect(kinds(day(plan, progress, hasLines: false)), contains(SessionKind.lesson));
  });

  test('the day is done when nothing is left', () {
    final plan = DayPlan.of(Goal.skills, 10);
    final open = day(plan, Progress(lessons: {'b': now}, puzzlesToday: 3));
    expect(open.isDone, isFalse);
    expect(open.left.single.count, plan.puzzles - 3);
    expect(day(plan, Progress(lessons: {'b': now}, puzzlesToday: 50)).isDone, isTrue);
    expect(day(plan, const Progress(puzzlesToday: 50), hasLessons: false).isDone, isTrue);
  });

  test('extra lines and lessons do not add to the day', () {
    final plan = DayPlan.of(Goal.openings, 5);
    final session = day(plan, Progress(learned: {'a': now, 'b': now, 'c': now}));
    expect(session.parts.where((p) => p.kind == SessionKind.line), hasLength(1));
    expect(session.isDone, isTrue);
  });

  test('someone new to chess gets lessons only', () {
    for (final minutes in DayPlan.choices) {
      final session = day(DayPlan.forBeginner(minutes), const Progress());
      expect(kinds(session).toSet(), {SessionKind.lesson});
    }
  });

  test('a day takes about as long as was asked for', () {
    final progress = Progress(dueMoves: 6, learned: {'a': before}, lessons: {'b': before});
    for (final minutes in DayPlan.choices) {
      for (final goal in Goal.values) {
        final session = day(DayPlan.of(goal, minutes), progress);
        expect(session.minutes, inInclusiveRange(minutes * 0.5, minutes * 1.5), reason: '$goal');
      }
      final beginner = day(DayPlan.forBeginner(minutes), const Progress());
      expect(beginner.minutes, inInclusiveRange(minutes * 0.4, minutes * 1.5));
    }
  });

  test('lessons go on from the group that suits the learner, and easier ones come last', () {
    final (first, second) = (allLessons[0], allLessons[1]);
    expect(nextLessons(allLessons, {}).single.$2, first.lessons.first);
    expect(nextLessons(allLessons, {}, from: second.id).single.$2, second.lessons.first);
    final later = {
      for (final group in allLessons.skip(1))
        for (final lesson in group.lessons) lesson.id,
    };
    expect(nextLessons(allLessons, later, from: second.id).single.$2, first.lessons.first);
    expect(nextLessons(allLessons, {}, from: 'nothing').single.$2, first.lessons.first);
  });

  test('lines take turns between the chosen openings', () {
    final chosen = {italian.id, ruyLopez.id};
    final next = nextLines([italian, ruyLopez, openGames], chosen, {}, 3);
    expect([for (final (course, _) in next) course.id], [italian.id, ruyLopez.id, italian.id]);
    expect({for (final (_, chapter) in next) chapter.id}, hasLength(3));
  });
}
