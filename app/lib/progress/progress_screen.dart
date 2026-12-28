import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../learn/learning_store.dart';
import '../learn/puzzle_screen.dart';
import '../openings/course_screen.dart';
import '../ui/line_badge.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'progress_charts.dart';
import 'progress_data.dart';

/// Where the learner stands, worked out from what is stored anyway.
class ProgressScreen extends ConsumerWidget {
  const ProgressScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final openings = ref.watch(masteryProvider);
    final reviews = ref.watch(reviewsToComeProvider);
    final weak = ref.watch(weakThemesProvider).value ?? const [];
    final games = ref.watch(gameRatingsProvider);
    final puzzles = ref.watch(puzzleRatingsProvider);
    return Scaffold(
      appBar: AppBar(title: Text(strings.yourProgress)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(bottom: 32),
          children: [
            if (openings.isNotEmpty) ...[
              _Heading(strings.progressReviews, strings.progressReviewsAbout(_sum(reviews))),
              if (_sum(reviews) > 0)
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: ReviewBars(counts: reviews, today: ref.watch(nowProvider)),
                ),
              _Heading(strings.progressOpenings, strings.progressOpeningsAbout),
              const Padding(padding: EdgeInsets.fromLTRB(20, 0, 20, 8), child: MemoryLegend()),
              for (final (course, counts) in openings) _Opening(course: course, counts: counts),
            ],
            for (final (name, ratings) in [
              (strings.progressGames, games),
              (strings.progressPuzzles, puzzles),
            ])
              if (ratings.isNotEmpty) ...[
                _Heading(name, null),
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 20),
                  child: RatingChart(name: name, ratings: ratings),
                ),
              ],
            if (weak.isNotEmpty) ...[
              _Heading(strings.progressWeak, strings.progressWeakAbout),
              for (final result in weak) _Weak(result),
            ],
            _Heading(strings.progressMilestones, null),
            const _Milestones(),
          ],
        ),
      ),
    );
  }

  static int _sum(List<int> counts) => counts.fold(0, (a, b) => a + b);
}

class _Heading extends StatelessWidget {
  const _Heading(this.title, this.about);

  final String title;
  final String? about;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 28, 20, 12),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Semantics(header: true, child: Text(title, style: context.text.titleLarge)),
        if (about != null) ...[
          const SizedBox(height: 4),
          Text(about!, style: context.text.bodyMedium),
        ],
      ],
    ),
  );
}

class _Opening extends StatelessWidget {
  const _Opening({required this.course, required this.counts});

  final Course course;
  final Map<Mastery, int> counts;

  void _open(BuildContext context) => unawaited(
    Navigator.of(context)
        .push(MaterialPageRoute<void>(builder: (_) => CourseScreen(course: course))),
  );

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final parts = MemoryParts(counts);
    return Semantics(
      button: true,
      label: strings.memorySpoken(
        course.title,
        parts.solid,
        parts.familiar,
        parts.learning,
        parts.unseen,
      ),
      excludeSemantics: true,
      onTap: () => _open(context),
      child: InkWell(
        onTap: () => _open(context),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
          child: Row(
            children: [
              LineBadge(LineStyle.of(course.id), size: 34),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      crossAxisAlignment: CrossAxisAlignment.baseline,
                      textBaseline: TextBaseline.alphabetic,
                      children: [
                        Expanded(child: Text(course.title, style: context.text.bodyLarge)),
                        const SizedBox(width: 12),
                        Text(
                          strings.movesKnown(parts.solid + parts.familiar, parts.all),
                          style: context.text.bodyMedium,
                        ),
                      ],
                    ),
                    const SizedBox(height: 6),
                    MemoryBar(parts),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class _Weak extends StatelessWidget {
  const _Weak(this.result);

  final ThemeResult result;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final name = strings.themeName(result.theme);
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      title: Text(name, style: context.text.bodyLarge),
      subtitle: Text(
        strings.themeSolved(result.solved, result.tried),
        style: context.text.bodyMedium,
      ),
      trailing: const Icon(Icons.chevron_right),
      onTap: () =>
          unawaited(openPuzzles(context, PuzzleMode.theme, theme: result.theme, title: name)),
    );
  }
}

/// The way so far as a line with stations, the next ones on top and still open.
class _Milestones extends ConsumerStatefulWidget {
  const _Milestones();

  @override
  ConsumerState<_Milestones> createState() => _MilestonesState();
}

class _MilestonesState extends ConsumerState<_Milestones> {
  static const _shown = 5;
  bool _showsAll = false;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final milestones = ref.watch(milestonesProvider);
    final next = milestones.next.take(3).toList().reversed.toList();
    final reached = _showsAll ? milestones.reached : milestones.reached.take(_shown).toList();
    final language = context.dateLanguage;
    final all = [...next, ...reached];
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, milestone) in all.indexed)
          StationRow(
            isReached: milestone.at != null,
            isFirst: i == 0,
            isLast: i == all.length - 1 && reached.length == milestones.reached.length,
            title: _title(milestone),
            detail: switch (milestone.at) {
              final at? => DateFormat.yMMMMd(language).format(at),
              null when milestone.of > 1 => strings.milestoneNext(milestone.done, milestone.of),
              null => strings.nextStations,
            },
          ),
        if (reached.length < milestones.reached.length)
          Padding(
            padding: const EdgeInsetsDirectional.only(start: 44),
            child: TextButton(
              onPressed: () => setState(() => _showsAll = true),
              child: Text(strings.milestonesAll(milestones.reached.length)),
            ),
          ),
      ],
    );
  }

  String _title(Milestone milestone) {
    final strings = context.strings;
    String course(String id) =>
        (ref.watch(bundledCoursesProvider).value ?? const [])
            .where((course) => course.id == id)
            .firstOrNull
            ?.title ??
        id;
    String group(String id) =>
        (ref.watch(lessonsProvider).value ?? const [])
            .where((group) => group.id == id)
            .firstOrNull
            ?.title ??
        id;
    return switch (milestone.kind) {
      MilestoneKind.firstLine => strings.milestoneFirstLine,
      MilestoneKind.firstLesson => strings.milestoneFirstLesson,
      MilestoneKind.group => strings.milestoneGroup(group(milestone.id)),
      MilestoneKind.opening => strings.milestoneOpening(course(milestone.id)),
      MilestoneKind.level => strings.milestoneLevel(milestone.of),
      MilestoneKind.puzzles => strings.milestonePuzzles(milestone.of),
      MilestoneKind.days => strings.milestoneDays(milestone.of),
    };
  }
}
