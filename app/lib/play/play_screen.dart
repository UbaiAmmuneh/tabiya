import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../ui/choices.dart';
import '../ui/line_button.dart';
import '../ui/theme.dart';
import 'game_screen.dart';
import 'game_setup.dart';
import 'games_screen.dart';
import 'mistakes_screen.dart';
import 'setup_form.dart';

/// Games: against the computer, between two people, and the ones already played.
class PlayScreen extends ConsumerWidget {
  const PlayScreen({super.key});

  /// Older games that were left are still in the database, but nobody goes back to ten of them.
  static const _openShown = 3;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final settings = ref.watch(settingsProvider).value;
    final open = ref.watch(openGamesProvider).value ?? const <SavedGame>[];
    final finished = ref.watch(finishedGamesProvider).value ?? const <SavedGame>[];
    final rating = ref.watch(ratingProvider).value ?? const PlayerRating();
    final mistakes = ref.watch(mistakesProvider).value ?? const <Mistake>[];
    final due = ref.watch(dueMistakesProvider);
    // The form starts from the saved choices, so it has to wait for them.
    if (settings == null) return const Scaffold();
    Widget inset(Widget child) =>
        Padding(padding: const EdgeInsets.symmetric(horizontal: 20), child: child);
    Widget row(IconData icon, String title, String about, VoidCallback? onTap) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: context.colors.ink),
      title: Text(title, style: context.text.titleMedium),
      subtitle: Text(about, style: context.text.bodyMedium),
      onTap: onTap,
    );
    void show(Widget screen) =>
        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => screen));

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(top: 20, bottom: 24),
          children: [
            inset(Text(strings.tabPlay, style: context.text.headlineMedium)),
            if (rating.games > 0) ...[
              const SizedBox(height: 4),
              inset(
                Text(
                  [
                    strings.yourRating(rating.value.round()),
                    if (!rating.isSettled)
                      strings.ratingSettles(PlayerRating.settledAfter - rating.games),
                  ].join('. '),
                  style: context.text.bodyLarge,
                ),
              ),
            ],
            if (open.isNotEmpty) ...[
              const SizedBox(height: 20),
              inset(Text(strings.carryOn, style: context.text.titleLarge)),
              for (final game in open.take(_openShown))
                row(
                  Icons.play_circle_outline,
                  opponentName(context, game),
                  strings.moveNumber(game.moves.split(' ').length ~/ 2 + 1),
                  () => show(GameScreen(saved: game)),
                ),
              const SizedBox(height: 20),
              inset(Text(strings.newGame, style: context.text.titleLarge)),
            ],
            const SizedBox(height: 16),
            SetupForm(initial: settings.play),
            const SizedBox(height: 28),
            row(
              Icons.people_outline,
              strings.twoPlayers,
              strings.twoPlayersExplained,
              () => show(const _TwoPlayersScreen()),
            ),
            if (mistakes.isNotEmpty)
              row(
                Icons.healing_outlined,
                strings.yourMistakes,
                strings.mistakesToSolve(due.length),
                () => show(const MistakesScreen()),
              ),
            row(
              Icons.history,
              strings.yourGames,
              strings.gamesPlayed(finished.length),
              () => show(const GamesScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

/// The few choices for two people on one device.
class _TwoPlayersScreen extends ConsumerStatefulWidget {
  const _TwoPlayersScreen();

  @override
  ConsumerState<_TwoPlayersScreen> createState() => _TwoPlayersScreenState();
}

class _TwoPlayersScreenState extends ConsumerState<_TwoPlayersScreen> {
  TimeControl? _clock;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final turns = ref.watch(settingsProvider).value?.turnsBoard ?? true;
    return Scaffold(
      appBar: AppBar(title: Text(strings.twoPlayers)),
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Choices<TimeControl?>(
                title: strings.clockTitle,
                options: {
                  null: strings.noClock,
                  for (final clock in GameSetup.clocks) clock: clockName(context, clock),
                },
                value: _clock,
                onChanged: (clock) => setState(() => _clock = clock),
              ),
            ),
            SwitchListTile(
              contentPadding: const EdgeInsets.symmetric(horizontal: 20),
              title: Text(strings.turnEveryMove, style: context.text.bodyLarge),
              value: turns,
              onChanged: (on) => ref.read(settingsWriterProvider).turnsBoard(on: on),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 20, 20, 0),
              child: LineButton(
                label: strings.startGame,
                onPressed: () =>
                    openNewGame(context, ref, GameSetup.twoPlayers(clock: _clock), replace: true),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
