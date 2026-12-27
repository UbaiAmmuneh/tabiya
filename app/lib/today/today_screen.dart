import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../openings/lesson_screen.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';

/// What to do now: the moves due for review, then the next new line.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider).value;
    final learned = ref.watch(learnedProvider).value;
    if (courses == null || learned == null) return const Scaffold();
    final cards = ref.watch(cardsProvider).value ?? const {};
    final runs = ref.watch(dueRunsProvider);
    final due = runs.fold(0, (n, run) => n + run.asked.length);
    final next = _nextLine(courses, learned);

    final strings = context.strings;
    Widget inset(Widget child) =>
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: 20, bottom: 24),
          children: [
            inset(Text(strings.tabToday, style: context.text.headlineMedium)),
            const SizedBox(height: 24),
            inset(
              Text(
                due > 0
                    ? strings.movesToReview(due)
                    : learned.isEmpty
                    ? strings.startWithOneLine
                    : strings.nothingToReview,
                style: context.text.titleLarge,
              ),
            ),
            const SizedBox(height: 4),
            inset(
              Text(
                due > 0
                    ? strings.reviewExplained
                    : learned.isEmpty
                    ? strings.firstDayExplained
                    : strings.nothingDueExplained,
                style: context.text.bodyLarge,
              ),
            ),
            if (due > 0) ...[
              const SizedBox(height: 16),
              inset(LineButton(label: strings.reviewNow, onPressed: () => _review(context, ref))),
            ],
            if (next case (final course, final chapter)) ...[
              const SizedBox(height: 40),
              inset(
                Row(
                  children: [
                    LineBadge(LineStyle.of(course.id)),
                    const SizedBox(width: 14),
                    Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(chapter.title, style: context.text.titleMedium),
                          Text(
                            strings.courseAndMoves(course.title, chapter.learnerMoves.length),
                            style: context.text.bodyMedium,
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
              const SizedBox(height: 18),
              Track(
                line: LineStyle.of(course.id),
                padding: 8,
                stops: [
                  for (final move in chapter.moves)
                    Stop(
                      label: move.san,
                      isStation: move.mover == chapter.side,
                      mastery: cards[move.card]?.mastery ?? Mastery.unseen,
                    ),
                ],
              ),
              const SizedBox(height: 18),
              inset(
                LineButton(
                  line: LineStyle.of(course.id),
                  label: strings.learnThisLine,
                  onPressed: () => Navigator.of(context).push(
                    MaterialPageRoute<void>(
                      builder: (_) => LessonScreen(course: course, chapter: chapter),
                    ),
                  ),
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  /// Stays with an opening the learner has started before suggesting another.
  static (Course, Chapter)? _nextLine(List<Course> courses, Set<String> learned) {
    bool started(Course c) => c.chapters.any((ch) => learned.contains(ch.id));
    for (final course in [...courses.where(started), ...courses.where((c) => !started(c))]) {
      final chapter = course.chapters.where((c) => !learned.contains(c.id)).firstOrNull;
      if (chapter != null) return (course, chapter);
    }
    return null;
  }

  /// Plays every due replay in turn, until they are done or the learner closes one.
  static Future<void> _review(BuildContext context, WidgetRef ref) async {
    final navigator = Navigator.of(context);
    final courses = ref.read(coursesProvider).value!;
    for (final run in ref.read(dueRunsProvider)) {
      final course = courses.firstWhere((c) => c.chapters.contains(run.chapter));
      final finished = await navigator.push(
        MaterialPageRoute<bool>(
          builder: (_) => LessonScreen(course: course, chapter: run.chapter, review: run),
        ),
      );
      if (finished != true) return;
    }
  }
}
