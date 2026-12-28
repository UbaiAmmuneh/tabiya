import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/line_badge.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'learn_screen.dart';

/// One line of lessons, drawn from top to bottom. Every lesson can be opened at any time.
class GroupScreen extends ConsumerWidget {
  const GroupScreen({super.key, required this.group});

  final LessonGroup group;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final results = ref.watch(lessonResultsProvider).value ?? const <String, LessonResult>{};
    final line = LineStyle.of(group.id);
    final next = group.lessons.where((l) => !results.containsKey(l.id)).firstOrNull;

    /// Whether the rail between a lesson and the one before it is behind the learner.
    bool isPassed(int index) =>
        index > 0 &&
        index < group.lessons.length &&
        results.containsKey(group.lessons[index - 1].id) &&
        results.containsKey(group.lessons[index].id);
    return Scaffold(
      appBar: AppBar(title: Text(group.title)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(top: 8, bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  LineBadge(line),
                  const SizedBox(width: 14),
                  Expanded(child: Text(group.summary, style: context.text.bodyLarge)),
                ],
              ),
            ),
            for (final (i, lesson) in group.lessons.indexed)
              InkWell(
                onTap: () => openLesson(context, group, lesson),
                child: IntrinsicHeight(
                  child: Row(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      const SizedBox(width: 20),
                      SizedBox(
                        width: 40,
                        child: CustomPaint(
                          painter: _RailPainter(
                            line: line,
                            colors: context.colors,
                            isFirst: i == 0,
                            isLast: i == group.lessons.length - 1,
                            isDone: results.containsKey(lesson.id),
                            isPassed: isPassed(i),
                            isLeft: isPassed(i + 1),
                            isNext: lesson == next,
                          ),
                        ),
                      ),
                      const SizedBox(width: 14),
                      Expanded(
                        child: Padding(
                          padding: const EdgeInsetsDirectional.fromSTEB(0, 10, 20, 10),
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(lesson.title, style: context.text.titleMedium),
                              const SizedBox(height: 2),
                              Text(lesson.goal, style: context.text.bodyMedium),
                              if (results[lesson.id] case final result?)
                                Text(
                                  _result(context.strings, result.mistakes),
                                  style: context.text.bodyMedium!.copyWith(
                                    color: context.colors.right,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }

  static String _result(Strings strings, int mistakes) =>
      mistakes == 0 ? strings.lessonDoneClean : strings.lessonDoneMistakes(mistakes);
}

/// A piece of rail with one station, as high as the lesson beside it.
class _RailPainter extends CustomPainter {
  const _RailPainter({
    required this.line,
    required this.colors,
    required this.isFirst,
    required this.isLast,
    required this.isDone,
    required this.isPassed,
    required this.isLeft,
    required this.isNext,
  });

  final LineStyle line;
  final MapColors colors;
  final bool isFirst;
  final bool isLast;
  final bool isDone;

  /// Whether the rail coming down to this station is behind the learner.
  final bool isPassed;

  /// The same for the rail that goes on from here.
  final bool isLeft;
  final bool isNext;

  /// Level with the lesson's title.
  static const _y = 22.0;

  @override
  void paint(Canvas canvas, Size size) {
    final x = size.width / 2;
    final center = Offset(x, _y);
    final rail = Paint()..strokeWidth = 7;
    if (!isFirst) {
      canvas.drawLine(Offset(x, 0), center, rail..color = isPassed ? line.color : colors.rule);
    }
    if (!isLast) {
      canvas.drawLine(
        center,
        Offset(x, size.height),
        rail..color = isLeft ? line.color : colors.rule,
      );
    }
    void disc(double radius, Color color) =>
        canvas.drawCircle(center, radius, Paint()..color = color);
    if (isNext) {
      disc(13, colors.ink);
      disc(9, colors.paper);
      disc(5, line.color);
    } else {
      disc(10, isDone ? line.color : colors.rule);
      if (!isDone) disc(6, colors.paper);
    }
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.isDone != isDone ||
      old.isPassed != isPassed ||
      old.isLeft != isLeft ||
      old.isNext != isNext ||
      old.colors != colors;
}
