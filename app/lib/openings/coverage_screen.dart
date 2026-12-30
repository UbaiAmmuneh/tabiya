import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../analyse/analysis_screen.dart';
import '../data/providers.dart';
import '../ui/line_badge.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'course_screen.dart';
import 'named_opening_screen.dart';

/// How well the learner is prepared: by the lines they know, and by all lines they mean to learn.
typedef Preparation = ({Coverage now, Coverage later, RatingBand? band});

/// The preparation for one side, among players as strong as the learner. Null before the first line.
///
/// Reading the statistics and playing through the lines takes too long for one frame, so it is done in
/// steps, and only after whatever shows the figure is on the screen.
final preparationProvider = FutureProvider.family<Preparation?, Side>((ref, side) async {
  final content = ref.watch(contentProvider).value;
  final learned = ref.watch(learnedProvider).value ?? const {};
  final chosen = ref.watch(chosenProvider);
  final rating = ref.watch(ratingProvider).value;
  final lines = [
    for (final course in ref.watch(coursesProvider).value ?? const <Course>[])
      if (course.side == side)
        for (final chapter in course.lines) (course.id, chapter),
  ];
  // Of the replies, only those that were learned are among the lines.
  final known = lines.where((line) => line.$2.from > 0 || learned.containsKey(line.$2.id));
  if (content == null || known.isEmpty) return null;
  final band = rating == null || rating.games == 0 ? null : RatingBand.of(rating.value);

  /// Lets the app draw. False when nobody waits for the figure any more.
  Future<bool> rest() async {
    await Future<void>.delayed(Duration.zero);
    return ref.mounted;
  }

  final stats = <String, List<MoveStats>>{};
  List<MoveStats> read(String key) => stats[key] ??= content.stats(key);
  Coverage cover(Iterable<(String, Chapter)> lines) => coverageOf(
    side: side,
    known: lines.expand((line) => line.$2.learnerMoves),
    stats: read,
    band: band,
  );

  if (!await rest()) return null;
  final wanted = lines
      .where((l) => chosen.contains(l.$1) || l.$2.from > 0 || learned.containsKey(l.$2.id))
      .toList();
  // The statistics are needed where the other side is to move, within the first five moves.
  final keys = {
    for (final (_, chapter) in wanted)
      for (final move in chapter.learnerMoves)
        if (move.ply < 10) move.keyAfter,
  };
  for (final (i, key) in keys.indexed) {
    read(key);
    if (i % 8 == 7 && !await rest()) return null;
  }
  if (!await rest()) return null;
  final now = cover(known);
  if (!await rest()) return null;
  return (now: now, later: cover(wanted), band: band);
});

int _percent(double share) => (100 * share).floor();

/// The figure as a sentence, and the way to what is missing.
class CoverageRow extends ConsumerWidget {
  const CoverageRow({super.key, required this.side});

  final Side side;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final preparation = ref.watch(preparationProvider(side)).value;
    if (preparation == null) return const SizedBox.shrink();
    return Semantics(
      button: true,
      child: InkWell(
        onTap: () =>
            Navigator.of(context)
                .push(MaterialPageRoute<void>(builder: (_) => CoverageScreen(side: side))),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          padding: const EdgeInsets.fromLTRB(20, 8, 16, 12),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.strings.coverageNow(_percent(preparation.now.share)),
                  style: context.text.bodyMedium,
                ),
              ),
              const SizedBox(width: 12),
              Icon(Icons.chevron_right, color: context.colors.inkSoft),
            ],
          ),
        ),
      ),
    );
  }
}

/// What the learner has an answer to, and the replies they would meet most often without one.
class CoverageScreen extends ConsumerWidget {
  const CoverageScreen({super.key, required this.side});

  final Side side;

  static const _shown = 10;

  /// Rarer positions are not worth anyone's time before the others are answered.
  static const _smallest = 0.002;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final preparation = ref.watch(preparationProvider(side)).value;
    final gaps = [...?preparation?.now.gaps.where((gap) => gap.share >= _smallest).take(_shown)];
    return Scaffold(
      appBar: AppBar(title: Text(strings.coverageTitle(side.name))),
      body: SafeArea(
        child: preparation == null
            ? const SizedBox.shrink()
            : PageList(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                children: [
                  Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        _Rail(now: preparation.now.share, later: preparation.later.share),
                        const SizedBox(height: 16),
                        Text(
                          strings.coverageNow(_percent(preparation.now.share)),
                          style: context.text.bodyLarge,
                        ),
                        if (_percent(preparation.later.share) > _percent(preparation.now.share))
                          Text(
                            strings.coverageLater(_percent(preparation.later.share)),
                            style: context.text.bodyLarge,
                          ),
                        const SizedBox(height: 8),
                        Text(
                          strings.coverageWhose(strings.playersOf(preparation.band?.name ?? '')),
                          style: context.text.bodyMedium,
                        ),
                        const SizedBox(height: 24),
                        Text(strings.gapsTitle, style: context.text.titleLarge),
                        if (gaps.isEmpty) ...[
                          const SizedBox(height: 8),
                          Text(strings.gapsNone, style: context.text.bodyLarge),
                        ],
                      ],
                    ),
                  ),
                  for (final gap in gaps) _GapRow(gap: gap, side: side),
                ],
              ),
      ),
    );
  }
}

/// How far along the way the learner is. The pale part is what their openings still hold.
class _Rail extends StatelessWidget {
  const _Rail({required this.now, required this.later});

  final double now;
  final double later;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: SizedBox(
      height: 22,
      child: CustomPaint(
        size: const Size(double.infinity, 22),
        painter: _RailPainter(now: now, later: later, colors: context.colors),
      ),
    ),
  );
}

class _RailPainter extends CustomPainter {
  const _RailPainter({required this.now, required this.later, required this.colors});

  final double now;
  final double later;
  final MapColors colors;

  @override
  void paint(Canvas canvas, Size size) {
    const radius = 9.0;
    final y = size.height / 2;
    double at(double share) => radius + (size.width - 2 * radius) * share;
    void rail(double from, double to, Color color) => canvas.drawLine(
      Offset(at(from), y),
      Offset(at(to), y),
      Paint()
        ..color = color
        ..strokeWidth = 7
        ..strokeCap = StrokeCap.round,
    );
    rail(0, 1, colors.rule);
    if (later > now) rail(now, later, colors.inkSoft);
    rail(0, now, colors.ink);
    canvas
      ..drawCircle(Offset(at(now), y), radius, Paint()..color = colors.ink)
      ..drawCircle(Offset(at(now), y), radius - 4, Paint()..color = colors.paper);
  }

  @override
  bool shouldRepaint(_RailPainter old) =>
      old.now != now || old.later != later || old.colors != colors;
}

class _GapRow extends ConsumerWidget {
  const _GapRow({required this.gap, required this.side});

  final CoverageGap gap;
  final Side side;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final chosen = ref.watch(chosenProvider);
    final answers = ref.watch(taughtProvider).at(side, gap.key).map((answer) => answer.$1).toList();
    // An opening the learner is busy with comes before one they would have to start.
    final course =
        answers.where((course) => chosen.contains(course.id)).firstOrNull ?? answers.firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(
          button: true,
          child: InkWell(
            onTap: () =>
                openAnalysis(context, moves: gap.moves, side: side, panel: AnalysisPanel.openings),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 14, 16, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          movesText(gap.moves),
                          textDirection: TextDirection.ltr,
                          style: context.text.titleMedium,
                        ),
                        Text(strings.gapShare(_percent(gap.share)), style: context.text.bodyMedium),
                      ],
                    ),
                  ),
                  Icon(Icons.chevron_right, color: context.colors.inkSoft),
                ],
              ),
            ),
          ),
        ),
        if (course != null)
          Padding(
            padding: const EdgeInsets.fromLTRB(8, 0, 8, 6),
            child: TextButton.icon(
              icon: LineBadge(LineStyle.of(course.id), size: 26),
              onPressed: () =>
                  Navigator.of(context)
                      .push(MaterialPageRoute<void>(builder: (_) => CourseScreen(course: course))),
              label: Text(strings.taughtIn(course.title)),
            ),
          ),
      ],
    );
  }
}
