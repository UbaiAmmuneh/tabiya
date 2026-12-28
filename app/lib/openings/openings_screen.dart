import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/content_database.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/line_badge.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'course_screen.dart';
import 'coverage_screen.dart';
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
          data: (all) => PageList(
            padding: const EdgeInsets.only(top: 20, bottom: 24),
            hidesKeyboard: true,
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
              if (_search.text.trim().isEmpty) ..._library(all) else ..._results(all),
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
    final chosen = ref.watch(chosenProvider);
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
          CoverageRow(side: side),
          // What the learner is busy with stays in sight. The rest waits under its first moves.
          for (final course in courses.where((c) => chosen.contains(c.id)))
            _row(course, learned, chosen),
          for (final family in OpeningFamily.values.where((family) => family.side == side))
            ..._family(
              family,
              [
                for (final course in courses)
                  if (!chosen.contains(course.id) && OpeningFamily.of(course) == family) course,
              ],
              learned,
              chosen,
            ),
        ],
    ];
  }

  Widget _row(Course course, Map<String, DateTime> learned, Set<String> chosen) => _CourseRow(
    course: course,
    learned: course.chapters.where((c) => learned.containsKey(c.id)).length,
    isChosen: chosen.contains(course.id),
  );

  final _open = <OpeningFamily>{};

  /// A part of the library, opened by a tap on its name.
  List<Widget> _family(
    OpeningFamily family,
    List<Course> courses,
    Map<String, DateTime> learned,
    Set<String> chosen,
  ) {
    if (courses.isEmpty) return const [];
    final strings = context.strings;
    final count = courses.length;
    final isOpen = _open.contains(family);
    return [
      Semantics(
        button: true,
        expanded: isOpen,
        child: InkWell(
          onTap: () => setState(() => isOpen ? _open.remove(family) : _open.add(family)),
          child: ConstrainedBox(
            constraints: const BoxConstraints(minHeight: 56),
            child: Padding(
              padding: const EdgeInsets.fromLTRB(20, 8, 16, 8),
              child: Row(
                children: [
                  Expanded(
                    child: Text(familyName(strings, family, count), style: context.text.bodyLarge),
                  ),
                  Icon(
                    isOpen ? Icons.expand_less : Icons.expand_more,
                    color: context.colors.inkSoft,
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
      if (isOpen)
        for (final course in courses) _row(course, learned, chosen),
    ];
  }

  List<Widget> _results(List<Course> all) {
    final query = searchText(_search.text);
    final taught = [
      for (final course in all)
        if (searchText(course.title).contains(query)) course,
    ];
    final learned = ref.watch(learnedProvider).value ?? const {};
    final chosen = ref.watch(chosenProvider);
    final found =
        ref.watch(contentProvider).value?.searchOpenings(_search.text) ?? const <NamedOpening>[];
    if (found.isEmpty && taught.isEmpty) {
      return [
        Padding(
          padding: const EdgeInsets.all(20),
          child: Text(context.strings.noOpeningFound, style: context.text.bodyLarge),
        ),
      ];
    }
    return [
      const SizedBox(height: 12),
      for (final course in taught) _row(course, learned, chosen),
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
                      Text(
                        movesText(opening.moves),
                        textDirection: TextDirection.ltr,
                        style: context.text.bodyMedium,
                      ),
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

/// What a part of the library is called, with the number of openings in it.
String familyName(Strings strings, OpeningFamily family, int count) => switch (family) {
  OpeningFamily.e4e5 => strings.familyE4e5(count),
  OpeningFamily.e4Others => strings.familyE4Others(count),
  OpeningFamily.d4 => strings.familyD4(count),
  OpeningFamily.otherFirst => strings.familyOtherFirst(count),
  OpeningFamily.againstE4 => strings.familyAgainstE4(count),
  OpeningFamily.sicilian => strings.familySicilian(count),
  OpeningFamily.againstD4 => strings.familyAgainstD4(count),
  OpeningFamily.againstOthers => strings.familyAgainstOthers(count),
};
