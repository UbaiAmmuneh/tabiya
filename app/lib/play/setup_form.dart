import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../openings/openings_screen.dart' show familyName;
import '../ui/choices.dart';
import '../ui/line_badge.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import 'clock_choices.dart';
import 'game_screen.dart';
import 'game_setup.dart';
import 'level_line.dart';

/// How a level plays, for `levelAbout`.
String _kindOf(int level) => switch (level) {
  <= 3 => 'beginner',
  <= 7 => 'casual',
  <= 9 => 'club',
  <= 15 => 'held',
  _ => 'full',
};

/// Everything to choose before a game against the computer. Remembers the last choices.
class SetupForm extends ConsumerStatefulWidget {
  const SetupForm({super.key, required this.initial, this.canChooseStart = true});

  final GameSetup initial;

  /// False when the game starts from a position that was already chosen.
  final bool canChooseStart;

  @override
  ConsumerState<SetupForm> createState() => _SetupFormState();
}

class _SetupFormState extends ConsumerState<SetupForm> {
  late GameSetup _setup = widget.initial;

  /// Follows a change from outside, as when a copy was brought back. Starting a game saves what is
  /// chosen here, which changes nothing.
  @override
  void didUpdateWidget(SetupForm old) {
    super.didUpdateWidget(old);
    final saved = widget.initial.toJson();
    if (saved != old.initial.toJson() && saved != _setup.toJson()) _setup = widget.initial;
  }

  void _change(GameSetup setup) => setState(() => _setup = setup);

  Future<void> _start() async {
    await ref.read(settingsWriterProvider).play(_setup);
    if (mounted) await openNewGame(context, ref, _setup);
  }

  Future<void> _chooseOpening(List<Course> courses) async {
    final chosen = await showModalBottomSheet<GameSetup>(
      context: context,
      showDragHandle: true,
      isScrollControlled: true,
      backgroundColor: context.colors.paper,
      builder: (_) => _StartSheet(
        setup: _setup,
        courses: courses,
        chosen: ref.read(settingsProvider).value?.chosen ?? AppSettings.starterOpenings,
      ),
    );
    if (chosen != null) _change(chosen);
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final level = _setup.level ?? 1;
    final beaten = ref.watch(beatenProvider);
    final courses = ref.watch(coursesProvider).value ?? const <Course>[];
    final course = courses.where((c) => c.id == _setup.courseId).firstOrNull;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        LevelLine(
          level: level,
          beaten: beaten,
          onChanged: (level) => _change(_setup.copyWith(level: level)),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const SizedBox(height: 12),
              Text(strings.levelNumber(level), style: context.text.titleLarge),
              const SizedBox(height: 4),
              Text(
                [
                  strings.levelRating(botLevels[level - 1].rating),
                  strings.levelAbout(_kindOf(level)),
                  if (beaten[level] case final how?)
                    how == Mastery.solid ? strings.beaten : strings.beatenWithCoach,
                ].join(' '),
                style: context.text.bodyLarge,
              ),
              if (course == null)
                Choices<Side?>(
                  title: strings.youPlay,
                  options: {
                    Side.white: strings.playWhite,
                    Side.black: strings.playBlack,
                    null: strings.playEither,
                  },
                  value: _setup.side,
                  onChanged: (side) => _change(_setup.copyWith(side: () => side)),
                ),
              Choices<bool>(
                title: strings.helpTitle,
                options: {true: strings.withCoach, false: strings.serious},
                value: _setup.withCoach,
                explained: _setup.withCoach
                    ? strings.coachExplained
                    : _setup.startFen != null || _setup.startMoves.isNotEmpty
                    ? strings.seriousUnrated
                    : strings.seriousExplained,
                onChanged: (coach) =>
                    _change(_setup.copyWith(withCoach: coach, clock: coach ? () => null : null)),
              ),
              if (!_setup.withCoach)
                ClockChoices(
                  value: _setup.clock,
                  onChanged: (clock) => _change(_setup.copyWith(clock: () => clock)),
                ),
            ],
          ),
        ),
        if (widget.canChooseStart) ...[
          const SizedBox(height: 16),
          ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20),
            leading: course == null ? null : LineBadge(LineStyle.of(course.id)),
            title: Text(strings.openingTitle, style: context.text.titleMedium),
            subtitle: Text(
              course?.title ??
                  (_setup.startFen == null ? strings.anyOpening : strings.startPosition),
              style: context.text.bodyLarge,
            ),
            trailing: const Icon(Icons.chevron_right),
            onTap: () => _chooseOpening(courses),
          ),
        ],
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 16, 20, 0),
          child: LineButton(
            line: course == null ? null : LineStyle.of(course.id),
            label: strings.startGame,
            onPressed: _start,
          ),
        ),
      ],
    );
  }
}

/// Where the game starts: anywhere, in an opening to rehearse, or in a pasted position.
class _StartSheet extends StatefulWidget {
  const _StartSheet({required this.setup, required this.courses, required this.chosen});

  final GameSetup setup;
  final List<Course> courses;

  /// The openings being learned, which come first.
  final Iterable<String> chosen;

  @override
  State<_StartSheet> createState() => _StartSheetState();
}

class _StartSheetState extends State<_StartSheet> {
  final _fen = TextEditingController();
  bool _pasting = false;
  bool _isInvalid = false;

  @override
  void dispose() {
    _fen.dispose();
    super.dispose();
  }

  void _use({Course? course, String? fen}) => Navigator.of(context).pop(
    widget.setup.copyWith(
      courseId: () => course?.id,
      // An opening is learned for one side.
      side: course == null ? null : () => course.side,
      startFen: () => fen,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    Widget option(String title, VoidCallback run, {Widget? leading}) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: leading,
      title: Text(title, style: context.text.bodyLarge),
      onTap: run,
    );
    List<Widget> section(String title, List<Course> courses) => [
      if (courses.isNotEmpty)
        Padding(
          padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
          child: Semantics(header: true, child: Text(title, style: context.text.titleMedium)),
        ),
      for (final course in courses)
        option(
          course.title,
          () => _use(course: course),
          leading: LineBadge(LineStyle.of(course.id), size: 34),
        ),
    ];
    final learned = [
      for (final course in widget.courses)
        if (widget.chosen.contains(course.id)) course,
    ];
    final others = [
      for (final course in widget.courses)
        if (!widget.chosen.contains(course.id)) course,
    ];
    // As wide as the badges, so that all the names line up.
    Widget icon(IconData icon) => SizedBox(width: 34, child: Icon(icon, color: context.colors.ink));
    return SafeArea(
      child: Padding(
        padding: EdgeInsets.only(bottom: MediaQuery.viewInsetsOf(context).bottom),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: _pasting
                ? [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 16),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          Text(strings.pasteExplained, style: context.text.bodyLarge),
                          const SizedBox(height: 12),
                          TextField(
                            controller: _fen,
                            autocorrect: false,
                            enableSuggestions: false,
                            minLines: 1,
                            maxLines: 3,
                            style: context.text.bodyLarge,
                            onChanged: (_) => setState(() => _isInvalid = false),
                            decoration: InputDecoration(
                              labelText: strings.pastePosition,
                              errorText: _isInvalid ? strings.positionInvalid : null,
                              errorMaxLines: 3,
                              border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
                            ),
                          ),
                          const SizedBox(height: 16),
                          LineButton(
                            label: strings.usePosition,
                            onPressed: () {
                              final fen = readFen(_fen.text);
                              if (fen == null) return setState(() => _isInvalid = true);
                              _use(fen: fen);
                            },
                          ),
                        ],
                      ),
                    ),
                  ]
                : [
                    Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 8),
                      child: Text(strings.rehearseExplained, style: context.text.bodyMedium),
                    ),
                    option(strings.anyOpening, _use, leading: icon(Icons.shuffle)),
                    option(
                      strings.pastePosition,
                      () => setState(() => _pasting = true),
                      leading: icon(Icons.content_paste),
                    ),
                    ...section(strings.learning, learned),
                    for (final family in OpeningFamily.values)
                      if (others.where((course) => OpeningFamily.of(course) == family).toList()
                          case final members)
                        ...section(familyName(strings, family, members.length), members),
                    const SizedBox(height: 12),
                  ],
          ),
        ),
      ),
    );
  }
}

/// The form on a page of its own, for a game from a position that is already chosen.
class NewGameScreen extends StatelessWidget {
  const NewGameScreen({super.key, required this.title, required this.setup});

  final String title;
  final GameSetup setup;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(title: Text(title, maxLines: 2)),
    body: SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.only(top: 8, bottom: 24),
        child: SetupForm(initial: setup, canChooseStart: false),
      ),
    ),
  );
}
