import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../today/session.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import '../ui/track.dart';
import 'level_test.dart';

/// Good first openings, the one that suits most people first in each list: one as White, one
/// against 1. e4 and one against 1. d4 cover every game.
const firstOpenings = (
  white: ['italian-game', 'ruy-lopez', 'scotch-game', 'queens-gambit', 'london-system'],
  againstE4: [
    'open-games-black',
    'caro-kann',
    'french-defence',
    'scandinavian-defence',
    'sicilian-najdorf',
  ],
  againstD4: ['queens-gambit-declined', 'slav-defence', 'kings-indian'],
);

/// The three openings to suggest.
List<String> openingsFor(Experience? experience) => switch (experience) {
  Experience.club => ['ruy-lopez', 'caro-kann', 'queens-gambit-declined'],
  Experience.advanced => ['ruy-lopez', 'sicilian-najdorf', 'queens-gambit-declined'],
  _ => ['italian-game', 'open-games-black', 'queens-gambit-declined'],
};

enum _Page { experience, goal, minutes, openings, level }

/// A few questions, each of which can be skipped, so that the first day fits the learner.
class WelcomeScreen extends ConsumerStatefulWidget {
  const WelcomeScreen({super.key, required this.onDone});

  final VoidCallback onDone;

  @override
  ConsumerState<WelcomeScreen> createState() => _WelcomeScreenState();
}

class _WelcomeScreenState extends ConsumerState<WelcomeScreen> {
  int _at = 0;
  Experience? _experience;
  Goal? _goal;
  int? _minutes;
  List<String>? _openings;
  bool _isSaving = false;

  /// Someone new to chess has the rules to learn first. Openings and a test would mean nothing yet.
  List<_Page> get _pages =>
      _experience == Experience.none ? const [_Page.experience, _Page.minutes] : _Page.values;

  void _next() => _at + 1 < _pages.length ? setState(() => _at++) : _finish();

  /// Saves the answers together, so that leaving halfway starts over instead of saving half.
  Future<void> _finish([Placement? test]) async {
    if (_isSaving) return;
    setState(() => _isSaving = true);
    final write = ref.read(settingsWriterProvider);
    final experience = _experience;
    if (_goal case final goal?) await write.goal(goal);
    if (_minutes case final minutes?) await write.minutes(minutes);
    if (_openings case final openings?) await write.openings(openings.toSet());
    if (test != null) {
      await write.placed(test, ref.read(clockProvider)());
    } else if (experience != null) {
      await write.experience(experience);
    }
    if (test?.rating ?? experience?.guess case final rating?) await write.firstOpponent(rating);
    await write.welcomed();
    if (mounted) widget.onDone();
  }

  Future<void> _takeTest() async {
    final test = await openLevelTest(context, _experience ?? Experience.rules);
    if (test != null && mounted) await _finish(test);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final page = _pages[_at];
    return PopScope(
      canPop: _at == 0,
      onPopInvokedWithResult: (didPop, _) {
        if (!didPop) setState(() => _at--);
      },
      child: Scaffold(
        body: SafeArea(
          child: Column(
            children: [
              SizedBox(
                height: 56,
                child: Row(
                  children: [
                    if (_at > 0)
                      IconButton(
                        icon: const BackButtonIcon(),
                        tooltip: MaterialLocalizations.of(context).backButtonTooltip,
                        onPressed: () => setState(() => _at--),
                      )
                    else
                      const SizedBox(width: 20),
                    Expanded(
                      child: _at == 0
                          ? Text('Tabiya', style: context.text.titleLarge)
                          : const SizedBox.shrink(),
                    ),
                    if (page != _Page.level)
                      TextButton(
                        onPressed: _isSaving ? null : _next,
                        child: Text(strings.skip, style: context.text.labelLarge),
                      ),
                    const SizedBox(width: 8),
                  ],
                ),
              ),
              Semantics(
                label: strings.stepOf(_at + 1, _pages.length),
                excludeSemantics: true,
                child: SizedBox(
                  height: Track.railY * 2,
                  child: ClipRect(
                    child: OverflowBox(
                      alignment: AlignmentDirectional.topStart,
                      maxHeight: Track.heightOf(context),
                      child: Track(
                        line: LineStyle.of('rules'),
                        position: _at,
                        stops: [for (final _ in _pages) const Stop(label: null, isStation: true)],
                      ),
                    ),
                  ),
                ),
              ),
              Expanded(
                child: Center(
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 560),
                    child: Column(
                      children: [
                        Expanded(
                          child: ListView(
                            key: ValueKey(page),
                            padding: const EdgeInsets.fromLTRB(20, 20, 20, 24),
                            children: _questions(page),
                          ),
                        ),
                        // Three lists of openings are longer than a phone, so this stays in sight.
                        if (page == _Page.openings)
                          Padding(
                            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
                            child: LineButton(
                              label: strings.learnThese,
                              onPressed: () {
                                _openings ??= openingsFor(_experience);
                                _next();
                              },
                            ),
                          ),
                      ],
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  List<Widget> _questions(_Page page) {
    final strings = context.strings;
    return switch (page) {
      _Page.experience => [
        Text(strings.welcomeExplained, style: context.text.bodyLarge),
        const SizedBox(height: 24),
        ..._heading(strings.howMuchChess),
        for (final (value, title, about) in [
          (Experience.none, strings.experienceNone, strings.experienceNoneAbout),
          (Experience.rules, strings.experienceRules, strings.experienceRulesAbout),
          (Experience.club, strings.experienceClub, strings.experienceClubAbout),
          (Experience.advanced, strings.experienceAdvanced, strings.experienceAdvancedAbout),
        ])
          _Option(
            title: title,
            about: about,
            isChosen: _experience == value,
            onTap: () {
              if (_experience != value) _openings = null;
              _experience = value;
              _next();
            },
          ),
      ],
      _Page.goal => [
        ..._heading(strings.whatDoYouWant),
        for (final (value, title, about) in [
          (Goal.all, strings.goalAll, strings.goalAllAbout),
          (Goal.openings, strings.goalOpenings, strings.goalOpeningsAbout),
          (Goal.skills, strings.goalSkills, strings.goalSkillsAbout),
        ])
          _Option(
            title: title,
            about: about,
            isChosen: _goal == value,
            onTap: () {
              _goal = value;
              _next();
            },
          ),
      ],
      _Page.minutes => [
        ..._heading(strings.howLongEachDay, strings.howLongEachDayAbout),
        for (final value in DayPlan.choices)
          _Option(
            title: strings.minutesADay(value),
            isChosen: _minutes == value,
            onTap: () {
              _minutes = value;
              _next();
            },
          ),
      ],
      _Page.openings => [
        ..._heading(strings.threeOpenings, strings.threeOpeningsAbout),
        _OpeningChoices(
          chosen: _openings ?? openingsFor(_experience),
          onChanged: (ids) => setState(() => _openings = ids),
        ),
      ],
      _Page.level => [
        ..._heading(strings.findYourLevel, strings.findYourLevelAbout),
        const SizedBox(height: 8),
        LineButton(
          line: LineStyle.puzzles,
          label: strings.solveTwelve(Placement.length),
          onPressed: _isSaving ? null : _takeTest,
        ),
        const SizedBox(height: 12),
        TextButton(
          onPressed: _isSaving ? null : _finish,
          child: Text(strings.withoutTheTest, style: context.text.labelLarge),
        ),
      ],
    };
  }

  List<Widget> _heading(String title, [String? about]) => [
    Semantics(header: true, child: Text(title, style: context.text.headlineMedium)),
    if (about != null) ...[const SizedBox(height: 6), Text(about, style: context.text.bodyLarge)],
    const SizedBox(height: 18),
  ];
}

/// An answer that leads on at once.
class _Option extends StatelessWidget {
  const _Option({required this.title, this.about, required this.isChosen, required this.onTap});

  final String title;
  final String? about;
  final bool isChosen;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Semantics(
      button: true,
      selected: isChosen,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            border: Border.all(
              color: isChosen ? context.colors.ink : context.colors.rule,
              width: isChosen ? 2.5 : 1.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(title, style: context.text.titleMedium),
              if (about != null) Text(about!, style: context.text.bodyMedium),
            ],
          ),
        ),
      ),
    ),
  );
}

/// One opening for each kind of game.
class _OpeningChoices extends ConsumerWidget {
  const _OpeningChoices({required this.chosen, required this.onChanged});

  /// As White, against 1. e4 and against 1. d4.
  final List<String> chosen;
  final ValueChanged<List<String>> onChanged;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final courses = {
      for (final course in ref.watch(coursesProvider).value ?? const <Course>[]) course.id: course,
    };
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        for (final (i, (title, ids)) in [
          (strings.asWhite, firstOpenings.white),
          (strings.againstE4, firstOpenings.againstE4),
          (strings.againstD4, firstOpenings.againstD4),
        ].indexed) ...[
          Padding(
            padding: const EdgeInsets.only(top: 10, bottom: 2),
            child: Text(title, style: context.text.titleMedium),
          ),
          RadioGroup<String>(
            groupValue: chosen[i],
            onChanged: (id) => onChanged([...chosen]..[i] = id!),
            child: Column(
              children: [
                for (final id in ids)
                  if (courses[id] case final course?)
                    RadioListTile<String>(
                      contentPadding: EdgeInsets.zero,
                      value: id,
                      controlAffinity: ListTileControlAffinity.trailing,
                      secondary: LineBadge(LineStyle.of(id), size: 34),
                      title: Text(course.title, style: context.text.bodyLarge),
                    ),
              ],
            ),
          ),
        ],
      ],
    );
  }
}
