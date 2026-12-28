import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../today/session.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'endings_screen.dart';
import 'group_screen.dart';
import 'puzzles_screen.dart';
import 'step_screen.dart';

/// Everything about chess that is not an opening, as lines with one station for each lesson.
class LearnScreen extends ConsumerWidget {
  const LearnScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final results = ref.watch(lessonResultsProvider).value ?? const {};
    Widget inset(Widget child) =>
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child);
    return Scaffold(
      body: SafeArea(
        child: ref
            .watch(lessonsProvider)
            .when(
              loading: () => const SizedBox.shrink(),
              error: (_, _) => Center(
                child: inset(Text(strings.learnUnreadable, style: context.text.bodyLarge)),
              ),
              data: (groups) => PageList(
                padding: const EdgeInsets.only(top: 20, bottom: 24),
                children: [
                  inset(Text(strings.tabLearn, style: context.text.headlineMedium)),
                  const SizedBox(height: 20),
                  inset(
                    _GoOn(
                      groups: groups,
                      done: results.keys.toSet(),
                      from: ref.watch(settingsProvider).value?.startGroup,
                    ),
                  ),
                  const SizedBox(height: 12),
                  for (final group in groups) _GroupRow(group: group, done: results.keys.toSet()),
                  const SizedBox(height: 20),
                  inset(Text(strings.practise, style: context.text.titleLarge)),
                  const SizedBox(height: 4),
                  _Practice(endings: endingsIn(groups)),
                ],
              ),
            ),
      ),
    );
  }
}

class _GoOn extends StatelessWidget {
  const _GoOn({required this.groups, required this.done, this.from});

  /// The group of lessons that suits the learner.
  final String? from;

  final List<LessonGroup> groups;
  final Set<String> done;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final next = nextLessons(groups, done, from: from).firstOrNull;
    if (next == null) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(strings.allLessonsDone, style: context.text.titleLarge),
          const SizedBox(height: 4),
          Text(strings.allLessonsDoneExplained, style: context.text.bodyLarge),
        ],
      );
    }
    final (group, lesson) = next;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(done.isEmpty ? strings.startHere : strings.goOnWith, style: context.text.bodyMedium),
        const SizedBox(height: 2),
        Text(lesson.title, style: context.text.titleLarge),
        const SizedBox(height: 4),
        Text(lesson.goal, style: context.text.bodyLarge),
        const SizedBox(height: 14),
        LineButton(
          line: LineStyle.of(group.id),
          label: strings.startLesson,
          onPressed: () => openLesson(context, group, lesson),
        ),
      ],
    );
  }
}

/// Puzzles and endings, which can be practised at any time.
class _Practice extends ConsumerWidget {
  const _Practice({required this.endings});

  final List<Ending> endings;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final rating = ref.watch(puzzleRatingProvider).value;
    final due = ref.watch(duePuzzlesProvider);
    final done = ref.watch(endgamesProvider).value ?? const {};
    Widget row(LineStyle line, String title, String about, Widget page) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      horizontalTitleGap: 14,
      leading: LineBadge(line),
      title: Text(title, style: context.text.titleMedium),
      subtitle: Text(about, style: context.text.bodyMedium),
      onTap: () => Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page)),
    );
    return Column(
      children: [
        row(
          LineStyle.puzzles,
          strings.puzzles,
          due > 0
              ? strings.puzzlesDue(due)
              : rating == null || rating.solved == 0
              ? strings.puzzlesMixedExplained
              : strings.yourPuzzleRating(rating.value.round()),
          const PuzzlesScreen(),
        ),
        row(
          LineStyle.of('endgames'),
          strings.endings,
          strings.endingsDone(endings.where((e) => done.containsKey(e.id)).length, endings.length),
          const EndingsScreen(),
        ),
      ],
    );
  }
}

/// Opens a lesson. Completes with true once it is finished. With [isPartOfDay] today's work goes on
/// afterwards, instead of the next lesson.
Future<bool> openLesson(
  BuildContext context,
  LessonGroup group,
  Lesson lesson, {
  bool isPartOfDay = false,
}) async =>
    await Navigator.of(context).push(
      MaterialPageRoute<bool>(
        builder: (_) => StepScreen(group: group, lesson: lesson, isPartOfDay: isPartOfDay),
      ),
    ) ??
    false;

class _GroupRow extends StatelessWidget {
  const _GroupRow({required this.group, required this.done});

  final LessonGroup group;
  final Set<String> done;

  @override
  Widget build(BuildContext context) {
    final finished = group.lessons.where((l) => done.contains(l.id)).length;
    final all = group.lessons.length;
    return InkWell(
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => GroupScreen(group: group))),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              child: Row(
                children: [
                  LineBadge(LineStyle.of(group.id)),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(group.title, style: context.text.titleMedium),
                        Text(
                          finished == 0
                              ? context.strings.lessonsCount(all)
                              : context.strings.lessonsDone(finished, all),
                          style: context.text.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 10),
            IgnorePointer(
              child: ExcludeSemantics(
                child: SizedBox(
                  height: Track.railY * 2,
                  child: ClipRect(
                    child: OverflowBox(
                      alignment: Alignment.topLeft,
                      maxHeight: Track.heightOf(context),
                      child: Track(
                        line: LineStyle.of(group.id),
                        padding: 17,
                        follow: finished == all ? null : finished,
                        stops: [
                          for (final lesson in group.lessons)
                            Stop(
                              label: null,
                              isStation: true,
                              mastery: done.contains(lesson.id) ? Mastery.solid : Mastery.unseen,
                            ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
