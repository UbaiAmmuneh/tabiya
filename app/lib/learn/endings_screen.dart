import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'step_screen.dart';

/// An ending that a lesson plays out, and the id its result is saved under.
typedef Ending = ({LessonGroup group, Lesson lesson, int step, String id});

/// Every ending in the lessons, in the order they are learned.
List<Ending> endingsIn(List<LessonGroup> groups) => [
  for (final group in groups)
    for (final lesson in group.lessons)
      for (final (i, step) in lesson.steps.indexed)
        if (step is PlayStep) (group: group, lesson: lesson, step: i, id: '${lesson.id}/${i + 1}'),
];

/// The endings of all lessons, to be practised at any time.
class EndingsScreen extends ConsumerWidget {
  const EndingsScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final endings = endingsIn(ref.watch(lessonsProvider).value ?? const []);
    final done = ref.watch(endgamesProvider).value ?? const {};
    return Scaffold(
      appBar: AppBar(title: Text(strings.endings)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
              child: Text(strings.endingsExplained, style: context.text.bodyLarge),
            ),
            for (final ending in endings)
              ListTile(
                contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
                leading: Icon(
                  done.containsKey(ending.id) ? Icons.check_circle : Icons.circle_outlined,
                  color: done.containsKey(ending.id)
                      ? context.colors.right
                      : context.colors.inkSoft,
                ),
                title: Text(ending.lesson.title, style: context.text.titleMedium),
                subtitle: Text(switch ((
                  done[ending.id],
                  (ending.lesson.steps[ending.step] as PlayStep).goal,
                )) {
                  (null, PlayGoal.win) => strings.endingWin,
                  (null, PlayGoal.draw) => strings.endingDraw,
                  (final moves?, PlayGoal.win) => strings.endingWon(moves),
                  (_, PlayGoal.draw) => strings.endingHeld,
                }, style: context.text.bodyMedium),
                onTap: () => Navigator.of(context).push(
                  MaterialPageRoute<bool>(
                    builder: (_) => StepScreen(
                      group: ending.group,
                      lesson: ending.lesson,
                      firstStep: ending.step,
                      isAlone: true,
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
