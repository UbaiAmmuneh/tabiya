import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/line_badge.dart';
import '../ui/theme.dart';
import 'course_screen.dart';

/// The library of taught openings.
class OpeningsScreen extends ConsumerWidget {
  const OpeningsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final courses = ref.watch(coursesProvider);
    final learned = ref.watch(learnedProvider).value ?? const {};
    return Scaffold(
      body: SafeArea(
        child: courses.when(
          loading: () => const SizedBox.shrink(),
          error: (_, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(context.strings.openingsUnreadable, style: context.text.bodyLarge),
            ),
          ),
          data: (all) => ListView(
            padding: const EdgeInsets.only(top: 20, bottom: 24),
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(context.strings.tabOpenings, style: context.text.headlineMedium),
              ),
              for (final side in Side.values)
                if (all.any((c) => c.side == side)) ...[
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 24, 20, 4),
                    child: Text(
                      side == Side.white
                          ? context.strings.whenYouPlayWhite
                          : context.strings.whenYouPlayBlack,
                      style: context.text.titleMedium,
                    ),
                  ),
                  for (final course in all.where((c) => c.side == side))
                    _CourseRow(
                      course: course,
                      learned: course.chapters.where((c) => learned.contains(c.id)).length,
                    ),
                ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CourseRow extends StatelessWidget {
  const _CourseRow({required this.course, required this.learned});

  final Course course;
  final int learned;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: () =>
        Navigator.of(context)
            .push(MaterialPageRoute<void>(builder: (_) => CourseScreen(course: course))),
    child: Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
      child: Row(
        children: [
          LineBadge(LineStyle.of(course.id)),
          const SizedBox(width: 14),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(course.title, style: context.text.titleMedium),
                Text(
                  learned == 0
                      ? context.strings.linesCount(course.chapters.length)
                      : context.strings.linesLearned(learned, course.chapters.length),
                  style: context.text.bodyMedium,
                ),
              ],
            ),
          ),
        ],
      ),
    ),
  );
}
