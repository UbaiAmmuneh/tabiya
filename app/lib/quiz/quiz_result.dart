import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../openings/lesson_screen.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';

/// How a quiz went, and which lines deserve another look.
class QuizResult extends ConsumerWidget {
  const QuizResult({super.key, required this.mode, required this.answers});

  final QuizMode mode;
  final List<({Question question, bool correct})> answers;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final correct = answers.where((a) => a.correct).length;
    final missed = <(Course, Chapter), int>{};
    final kinds = <QuizKind, (int, int)>{};
    for (final (:question, correct: right) in answers) {
      final (good, all) = kinds[question.kind] ?? (0, 0);
      kinds[question.kind] = (good + (right ? 1 : 0), all + 1);
      if (!right) {
        missed.update((question.course, question.chapter), (n) => n + 1, ifAbsent: () => 1);
      }
    }
    final worst = missed.entries.toList()..sort((a, b) => b.value.compareTo(a.value));

    final String title, body;
    if (mode == QuizMode.speed) {
      // Runs already saved, which may or may not include this one yet.
      final best = (ref.watch(quizzesProvider).value ?? const [])
          .where((q) => q.mode == QuizMode.speed.name)
          .fold(0, (n, q) => q.correct > n ? q.correct : n);
      title = strings.speedResult(correct);
      body = correct > 0 && correct >= best ? strings.speedNewBest : strings.speedBest(best);
    } else {
      title = strings.quizResult(correct, answers.length);
      body = missed.isEmpty ? strings.allRight : '';
    }

    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: PageList(
                padding: const EdgeInsets.fromLTRB(20, 32, 20, 24),
                children: [
                  Text(title, style: context.text.headlineMedium),
                  if (body.isNotEmpty) ...[
                    const SizedBox(height: 8),
                    Text(body, style: context.text.bodyLarge),
                  ],
                  if (worst.isNotEmpty) ...[
                    const SizedBox(height: 28),
                    Text(strings.worthAnotherLook, style: context.text.titleLarge),
                    const SizedBox(height: 4),
                    for (final MapEntry(key: (course, chapter), value: count) in worst)
                      InkWell(
                        onTap: () => Navigator.of(context).push(
                          MaterialPageRoute<bool>(
                            builder: (_) => LessonScreen(course: course, chapter: chapter),
                          ),
                        ),
                        child: Padding(
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          child: Row(
                            children: [
                              LineBadge(LineStyle.of(course.id)),
                              const SizedBox(width: 14),
                              Expanded(
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [
                                    Text(chapter.title, style: context.text.titleMedium),
                                    Text(
                                      strings.missesInLine(count),
                                      style: context.text.bodyMedium,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                  ],
                  if (mode == QuizMode.exam) ...[
                    const SizedBox(height: 28),
                    Text(strings.byKind, style: context.text.titleLarge),
                    const SizedBox(height: 8),
                    for (final MapEntry(key: kind, value: (good, all)) in kinds.entries)
                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 6),
                        child: Row(
                          children: [
                            Expanded(
                              child: Text(
                                strings.kindName(kind.name),
                                style: context.text.bodyLarge,
                              ),
                            ),
                            const SizedBox(width: 12),
                            Text(strings.scoreOf(good, all), style: context.text.labelLarge),
                          ],
                        ),
                      ),
                  ],
                ],
              ),
            ),
            ReadingWidth(
              child: Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: LineButton(
                  label: strings.finish,
                  onPressed: () => Navigator.of(context).pop(true),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
