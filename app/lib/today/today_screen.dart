import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../openings/lesson_screen.dart';
import '../ui/line_badge.dart';
import '../ui/theme.dart';

/// What to do now: the moves due for review, then the next new line.
class TodayScreen extends ConsumerWidget {
  const TodayScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider).value;
    final learned = ref.watch(learnedProvider).value;
    if (courses == null || learned == null) return const Scaffold();
    final runs = ref.watch(dueRunsProvider);
    final due = runs.fold(0, (n, run) => n + run.asked.length);
    final next = _nextLine(courses, learned);

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
          children: [
            Text('Today', style: context.text.headlineMedium),
            const SizedBox(height: 24),
            Text(switch (due) {
              0 when learned.isEmpty => 'Start with one line',
              0 => 'Nothing to review right now',
              1 => '1 move to review',
              _ => '$due moves to review',
            }, style: context.text.titleLarge),
            const SizedBox(height: 4),
            Text(
              due > 0
                  ? 'You will replay each line from the first move and find the ones that are due.'
                  : learned.isEmpty
                  ? 'Learn a few moves today. They come back for review just before you would forget them.'
                  : 'Moves you have learned will show up here when it is time to see them again.',
              style: context.text.bodyLarge,
            ),
            if (due > 0) ...[
              const SizedBox(height: 16),
              FilledButton(
                style: FilledButton.styleFrom(
                  minimumSize: const Size.fromHeight(52),
                  textStyle: context.text.labelLarge,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                ),
                onPressed: () => _review(context, ref),
                child: const Text('Review now'),
              ),
            ],
            if (next != null) ...[
              const SizedBox(height: 36),
              Row(
                children: [
                  LineBadge(LineStyle.of(next.$1.id)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(next.$2.title, style: context.text.titleMedium),
                        Text(
                          '${next.$1.title}, ${next.$2.learnerMoves.length} moves to play',
                          style: context.text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 14),
              LineButton(
                line: LineStyle.of(next.$1.id),
                label: 'Learn this line',
                onPressed: () => Navigator.of(context).push(
                  MaterialPageRoute<void>(
                    builder: (_) => LessonScreen(course: next.$1, chapter: next.$2),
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
