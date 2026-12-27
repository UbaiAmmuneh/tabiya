import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../data/providers.dart';
import '../ui/line_badge.dart';
import '../ui/theme.dart';
import 'course_screen.dart';
import 'named_opening_screen.dart';

/// The library: openings the app teaches, and a search over every named opening.
class OpeningsScreen extends ConsumerStatefulWidget {
  const OpeningsScreen({super.key});

  @override
  ConsumerState<OpeningsScreen> createState() => _OpeningsScreenState();
}

class _OpeningsScreenState extends ConsumerState<OpeningsScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final courses = ref.watch(coursesProvider);
    return Scaffold(
      body: SafeArea(
        child: courses.when(
          loading: () => const SizedBox.shrink(),
          error: (_, _) => Center(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Text(strings.openingsUnreadable, style: context.text.bodyLarge),
            ),
          ),
          data: (all) => ListView(
            padding: const EdgeInsets.only(top: 20, bottom: 24),
            keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
            children: [
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Text(strings.tabOpenings, style: context.text.headlineMedium),
              ),
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
                child: TextField(
                  controller: _search,
                  onChanged: (_) => setState(() {}),
                  autocorrect: false,
                  textInputAction: TextInputAction.search,
                  style: context.text.bodyLarge,
                  decoration: InputDecoration(
                    labelText: strings.searchOpenings,
                    hintText: strings.searchHint,
                    prefixIcon: const Icon(Icons.search),
                    suffixIcon: _search.text.isEmpty
                        ? null
                        : IconButton(
                            icon: const Icon(Icons.close),
                            tooltip: strings.clearSearch,
                            onPressed: () => setState(_search.clear),
                          ),
                    border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                  ),
                ),
              ),
              if (_search.text.trim().isEmpty) ..._library(all) else ..._results(),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _library(List<Course> all) {
    final strings = context.strings;
    final learned = ref.watch(learnedProvider).value ?? const {};
    final due = ref.watch(dueCardsProvider);
    final chosen = ref.watch(settingsProvider).value?.chosen ?? const <String>{};
    return [
      for (final side in Side.values)
        if (all.where((c) => c.side == side).toList() case final courses
            when courses.isNotEmpty) ...[
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 24, 12, 4),
            child: Row(
              children: [
                Expanded(
                  child: Text(
                    side == Side.white ? strings.whenYouPlayWhite : strings.whenYouPlayBlack,
                    style: context.text.titleMedium,
                  ),
                ),
                if (planReviews(courses, due) case final runs when runs.isNotEmpty)
                  TextButton(
                    onPressed: () => openReviews(context, courses, runs),
                    child: Text(strings.reviewMoves(runs.fold(0, (n, r) => n + r.asked.length))),
                  ),
              ],
            ),
          ),
          for (final course in courses)
            _CourseRow(
              course: course,
              learned: course.chapters.where((c) => learned.containsKey(c.id)).length,
              isChosen: chosen.contains(course.id),
            ),
        ],
    ];
  }

  List<Widget> _results() {
    final found =
        ref.watch(contentProvider).value?.searchOpenings(_search.text) ?? const <NamedOpening>[];
    if (found.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(context.strings.noOpeningFound, style: context.text.bodyLarge),
        ),
      ];
    }
    return [
      const SizedBox(height: 12),
      for (final opening in found)
        InkWell(
          onTap: () => Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => NamedOpeningScreen(opening: opening))),
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 10),
            child: Row(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                SizedBox(width: 48, child: Text(opening.eco, style: context.text.labelLarge)),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(opening.name, style: context.text.bodyLarge!.copyWith(height: 1.25)),
                      const SizedBox(height: 2),
                      Text(movesText(opening.moves), style: context.text.bodyMedium),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
    ];
  }
}

class _CourseRow extends StatelessWidget {
  const _CourseRow({required this.course, required this.learned, required this.isChosen});

  final Course course;
  final int learned;
  final bool isChosen;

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
          if (isChosen) ...[
            const SizedBox(width: 12),
            Icon(Icons.bookmark, size: 20, color: context.colors.inkSoft),
            const SizedBox(width: 4),
            Text(context.strings.learning, style: context.text.bodyMedium),
          ],
        ],
      ),
    ),
  );
}
