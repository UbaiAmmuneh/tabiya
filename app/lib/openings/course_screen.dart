import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/line_badge.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'lesson_screen.dart';

/// The Opening Map: every line of an opening, where it branches, and how well it is remembered.
class CourseScreen extends ConsumerWidget {
  const CourseScreen({super.key, required this.course});

  final Course course;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final line = LineStyle.of(course.id);
    final cards = ref.watch(cardsProvider).value ?? const {};
    final learned = ref.watch(learnedProvider).value ?? const {};
    final next = course.chapters.where((c) => !learned.contains(c.id)).firstOrNull;
    void open(Chapter chapter) => Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => LessonScreen(course: course, chapter: chapter),
      ),
    );

    return Scaffold(
      appBar: AppBar(title: Text(course.title)),
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              child: ListView(
                padding: const EdgeInsets.only(bottom: 24),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(20, 4, 20, 20),
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        LineBadge(line, size: 48),
                        const SizedBox(width: 14),
                        Expanded(child: Text(course.summary, style: context.text.bodyLarge)),
                      ],
                    ),
                  ),
                  for (final (i, chapter) in course.chapters.indexed)
                    _Branch(
                      chapter: chapter,
                      line: line,
                      cards: cards,
                      isFirst: i == 0,
                      isLast: i == course.chapters.length - 1,
                      isLearned: learned.contains(chapter.id),
                      onTap: () => open(chapter),
                    ),
                ],
              ),
            ),
            if (next != null)
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                child: LineButton(
                  line: line,
                  label: learned.isEmpty ? 'Learn the first line' : 'Learn the next line',
                  onPressed: () => open(next),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

/// One chapter: a branch leaving the trunk on the left.
class _Branch extends StatelessWidget {
  const _Branch({
    required this.chapter,
    required this.line,
    required this.cards,
    required this.isFirst,
    required this.isLast,
    required this.isLearned,
    required this.onTap,
  });

  final Chapter chapter;
  final LineStyle line;
  final Map<String, CardState> cards;
  final bool isFirst;
  final bool isLast;
  final bool isLearned;
  final VoidCallback onTap;

  static const _tiers = {Tier.starter: 'Starter', Tier.club: 'Club', Tier.advanced: 'Advanced'};

  @override
  Widget build(BuildContext context) {
    final from = chapter.startAt > 0 ? chapter.moves[chapter.startAt - 1] : null;
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: CustomPaint(
          painter: _TrunkPainter(
            line: line,
            colors: context.colors,
            isFirst: isFirst,
            isLast: isLast,
            isLearned: isLearned,
          ),
          child: Padding(
            padding: const EdgeInsets.only(left: 52, top: 10, bottom: 14),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Padding(
                  padding: const EdgeInsets.only(right: 20),
                  child: Text(chapter.title, style: context.text.titleMedium),
                ),
                const SizedBox(height: 2),
                Padding(
                  padding: const EdgeInsets.only(right: 20, bottom: 10),
                  child: Text(
                    '${_tiers[chapter.tier]!} line'
                    '${from == null ? '' : ', leaves after ${from.numbered}'}',
                    style: context.text.bodyMedium,
                  ),
                ),
                Track(
                  line: line,
                  padding: 0,
                  stops: [
                    for (final move in chapter.moves.skip(chapter.startAt))
                      Stop(
                        label: move.san,
                        isStation: move.mover == chapter.side,
                        mastery: cards[move.card]?.mastery ?? Mastery.unseen,
                      ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _TrunkPainter extends CustomPainter {
  _TrunkPainter({
    required this.line,
    required this.colors,
    required this.isFirst,
    required this.isLast,
    required this.isLearned,
  });

  final LineStyle line;
  final MapColors colors;
  final bool isFirst;
  final bool isLast;
  final bool isLearned;

  @override
  void paint(Canvas canvas, Size size) {
    const x = 28.0;
    const y = 22.0;
    canvas.drawLine(
      Offset(x, isFirst ? y : 0),
      Offset(x, isLast ? y : size.height),
      Paint()
        ..color = line.color
        ..strokeWidth = 7,
    );
    canvas.drawCircle(const Offset(x, y), 12, Paint()..color = line.color);
    if (!isLearned) canvas.drawCircle(const Offset(x, y), 7.5, Paint()..color = colors.paper);
    if (isLearned) {
      final tick = Path()
        ..moveTo(x - 5, y)
        ..lineTo(x - 1.5, y + 4)
        ..lineTo(x + 5.5, y - 4);
      canvas.drawPath(
        tick,
        Paint()
          ..color = line.onColor
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2.5
          ..strokeCap = StrokeCap.round,
      );
    }
  }

  @override
  bool shouldRepaint(_TrunkPainter old) =>
      old.isLearned != isLearned || old.colors != colors || old.line != line;
}
