import 'dart:math';

import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/theme.dart';
import 'progress_data.dart';

/// How much of an opening is remembered how well, in the four steps shown to the learner.
class MemoryParts {
  MemoryParts(Map<Mastery, int> counts)
    : solid = counts[Mastery.solid]! + counts[Mastery.mastered]!,
      familiar = counts[Mastery.familiar]!,
      learning = counts[Mastery.learning]!,
      unseen = counts[Mastery.unseen]!;

  final int solid;
  final int familiar;
  final int learning;
  final int unseen;

  int get all => solid + familiar + learning + unseen;
}

/// One colour in four steps, from what is known well to what was never learned.
List<Color> _steps(BuildContext context) {
  final colors = context.colors;
  Color step(double t) => Color.lerp(colors.paper, colors.ink, t)!;
  return [step(1), step(0.62), step(0.34), step(0.12)];
}

/// What the steps of a [MemoryBar] mean.
class MemoryLegend extends StatelessWidget {
  const MemoryLegend({super.key});

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final names = [
      strings.memorySolid,
      strings.memoryFamiliar,
      strings.memoryLearning,
      strings.memoryUnseen,
    ];
    return ExcludeSemantics(
      child: Wrap(
        spacing: 16,
        runSpacing: 4,
        children: [
          for (final (i, color) in _steps(context).indexed)
            Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 12,
                  height: 12,
                  decoration: BoxDecoration(color: color, borderRadius: BorderRadius.circular(3)),
                ),
                const SizedBox(width: 6),
                Flexible(child: Text(names[i], style: context.text.bodyMedium)),
              ],
            ),
        ],
      ),
    );
  }
}

class MemoryBar extends StatelessWidget {
  const MemoryBar(this.parts, {super.key});

  final MemoryParts parts;

  @override
  Widget build(BuildContext context) {
    final counts = [parts.solid, parts.familiar, parts.learning, parts.unseen];
    final steps = _steps(context);
    final shown = [
      for (var i = 0; i < counts.length; i++)
        if (counts[i] > 0) i,
    ];
    return ClipRRect(
      borderRadius: BorderRadius.circular(4),
      child: Row(
        spacing: 2,
        children: [
          for (final i in shown)
            Expanded(
              flex: counts[i],
              child: Container(height: 8, color: steps[i]),
            ),
        ],
      ),
    );
  }
}

/// How many moves fall due on each of the next days.
class ReviewBars extends StatelessWidget {
  const ReviewBars({super.key, required this.counts, required this.today});

  final List<int> counts;
  final DateTime today;

  static const _height = 72.0;

  @override
  Widget build(BuildContext context) {
    final language = context.dateLanguage;
    final most = counts.reduce(max);
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.4);
    DateTime day(int i) => DateTime(today.year, today.month, today.day + i, 12);
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      children: [
        for (final (i, count) in counts.indexed)
          Expanded(
            child: Semantics(
              label: context.strings.reviewsOnDay(DateFormat.EEEE(language).format(day(i)), count),
              excludeSemantics: true,
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (count > 0)
                    Text(
                      '$count',
                      textScaler: scaler,
                      style: context.text.bodyMedium!.ink(context),
                    ),
                  const SizedBox(height: 4),
                  Container(
                    width: 24,
                    height: count == 0 ? 0 : max(3, _height * count / most),
                    decoration: BoxDecoration(
                      color: context.colors.ink,
                      borderRadius: const BorderRadius.vertical(top: Radius.circular(4)),
                    ),
                  ),
                  Container(height: 1, color: context.colors.rule),
                  const SizedBox(height: 6),
                  Text(
                    DateFormat.E(language).format(day(i)),
                    maxLines: 1,
                    textScaler: scaler,
                    style: i == 0
                        ? context.text.bodyMedium!
                              .ink(context)
                              .copyWith(fontWeight: FontWeight.w700)
                        : context.text.bodyMedium,
                  ),
                ],
              ),
            ),
          ),
      ],
    );
  }
}

extension on TextStyle {
  TextStyle ink(BuildContext context) => copyWith(color: context.colors.ink);
}

/// A rating over time. A finger on it shows the rating of that day.
class RatingChart extends StatefulWidget {
  const RatingChart({super.key, required this.name, required this.ratings});

  final String name;

  /// At least one, the earliest first.
  final List<Rating> ratings;

  @override
  State<RatingChart> createState() => _RatingChartState();
}

class _RatingChartState extends State<RatingChart> {
  int? _touched;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final ratings = widget.ratings;
    final language = context.dateLanguage;
    String date(Rating rating) => DateFormat.MMMd(language).format(rating.at);
    final shown = ratings[min(_touched ?? ratings.length - 1, ratings.length - 1)];
    final first = ratings.first;
    return Semantics(
      label: strings.ratingSpoken(
        widget.name,
        first.value.round(),
        date(first),
        ratings.last.value.round(),
      ),
      excludeSemantics: true,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text.rich(
            TextSpan(
              text: '${shown.value.round()}',
              style: context.text.headlineMedium,
              children: [TextSpan(text: '  ${date(shown)}', style: context.text.bodyMedium)],
            ),
          ),
          if (ratings.length > 1) ...[
            const SizedBox(height: 8),
            // Time runs from left to right in every language.
            Directionality(
              textDirection: TextDirection.ltr,
              child: LayoutBuilder(
                builder: (context, box) {
                  final painter = _RatingPainter(ratings, _touched, context.colors);
                  void touch(Offset at) =>
                      setState(() => _touched = painter.nearest(at.dx, box.maxWidth));
                  void letGo() => setState(() => _touched = null);
                  return GestureDetector(
                    behavior: HitTestBehavior.opaque,
                    onTapDown: (tap) => touch(tap.localPosition),
                    onTapUp: (_) => letGo(),
                    onHorizontalDragUpdate: (drag) => touch(drag.localPosition),
                    onHorizontalDragEnd: (_) => letGo(),
                    onHorizontalDragCancel: letGo,
                    child: CustomPaint(size: Size(box.maxWidth, 96), painter: painter),
                  );
                },
              ),
            ),
            const SizedBox(height: 4),
            // Under the start of the line.
            Align(
              alignment: Alignment.centerLeft,
              child: Text(
                strings.ratingFrom(first.value.round(), date(first)),
                style: context.text.bodyMedium,
              ),
            ),
          ],
        ],
      ),
    );
  }
}

class _RatingPainter extends CustomPainter {
  _RatingPainter(this.ratings, this.touched, this.colors);

  final List<Rating> ratings;
  final int? touched;
  final MapColors colors;

  static const _edge = 8.0;

  double _x(int i, double width) {
    final start = ratings.first.at;
    final all = ratings.last.at.difference(start).inSeconds;
    return _edge + (width - 2 * _edge) * ratings[i].at.difference(start).inSeconds / max(1, all);
  }

  /// The day closest to a finger.
  int nearest(double x, double width) {
    var best = 0;
    for (var i = 1; i < ratings.length; i++) {
      if ((_x(i, width) - x).abs() < (_x(best, width) - x).abs()) best = i;
    }
    return best;
  }

  @override
  void paint(Canvas canvas, Size size) {
    final values = [for (final rating in ratings) rating.value];
    final low = values.reduce(min);
    final high = values.reduce(max);
    // A change of a few points must not look like a mountain.
    final span = max(100, high - low);
    final base = (low + high - span) / 2;
    double y(int i) => size.height - _edge - (size.height - 2 * _edge) * (values[i] - base) / span;
    final points = [for (var i = 0; i < values.length; i++) Offset(_x(i, size.width), y(i))];

    canvas
      ..drawLine(
        Offset(0, size.height),
        Offset(size.width, size.height),
        Paint()
          ..color = colors.rule
          ..strokeWidth = 1,
      )
      ..drawPath(
        Path()..addPolygon(points, false),
        Paint()
          ..color = colors.ink
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2
          ..strokeJoin = StrokeJoin.round
          ..strokeCap = StrokeCap.round,
      );
    final marked = touched == null ? points.last : points[min(touched!, points.length - 1)];
    if (touched != null) {
      canvas.drawLine(
        Offset(marked.dx, 0),
        Offset(marked.dx, size.height),
        Paint()
          ..color = colors.inkSoft
          ..strokeWidth = 1,
      );
    }
    canvas
      ..drawCircle(marked, 7, Paint()..color = colors.paper)
      ..drawCircle(marked, 5, Paint()..color = colors.ink);
  }

  @override
  bool shouldRepaint(_RatingPainter old) =>
      old.ratings != ratings || old.touched != touched || old.colors != colors;
}

/// A stop on the way, on a line that runs down the page.
class StationRow extends StatelessWidget {
  const StationRow({
    super.key,
    required this.isReached,
    required this.isFirst,
    required this.isLast,
    required this.title,
    required this.detail,
  });

  final bool isReached;
  final bool isFirst;
  final bool isLast;
  final String title;
  final String detail;

  @override
  Widget build(BuildContext context) => MergeSemantics(
    child: CustomPaint(
      painter: _StationPainter(this, context.colors, Directionality.of(context)),
      child: Padding(
        padding: const EdgeInsetsDirectional.fromSTEB(56, 8, 20, 8),
        child: SizedBox(
          width: double.infinity,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.bodyLarge),
              Text(detail, style: context.text.bodyMedium),
            ],
          ),
        ),
      ),
    ),
  );
}

class _StationPainter extends CustomPainter {
  _StationPainter(this.row, this.colors, this.direction);

  final StationRow row;
  final MapColors colors;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {
    final x = direction == TextDirection.ltr ? 32.0 : size.width - 32;
    const y = 21.0;
    final rail = Paint()
      ..color = row.isReached ? colors.ink : colors.rule
      ..strokeWidth = 5;
    if (!row.isFirst) canvas.drawLine(Offset(x, 0), Offset(x, y), rail);
    if (!row.isLast) canvas.drawLine(Offset(x, y), Offset(x, size.height), rail);
    canvas.drawCircle(Offset(x, y), 10, Paint()..color = row.isReached ? colors.ink : colors.rule);
    if (!row.isReached) canvas.drawCircle(Offset(x, y), 6, Paint()..color = colors.paper);
  }

  @override
  bool shouldRepaint(_StationPainter old) => old.row != row || old.colors != colors;
}
