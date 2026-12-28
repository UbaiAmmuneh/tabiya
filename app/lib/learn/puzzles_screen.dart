import 'dart:async';

import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/content_database.dart';
import '../data/providers.dart';
import '../ui/page_list.dart';
import '../ui/theme.dart';
import 'learning_store.dart';
import 'puzzle_screen.dart';

/// All the ways to solve puzzles.
class PuzzlesScreen extends ConsumerWidget {
  const PuzzlesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final rating = ref.watch(puzzleRatingProvider).value;
    final due = ref.watch(duePuzzlesProvider);
    final settings = ref.watch(settingsProvider).value;

    Widget row(IconData icon, String title, String about, VoidCallback? onTap) => ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 2),
      leading: Icon(icon, color: onTap == null ? context.colors.inkSoft : context.colors.ink),
      title: Text(title, style: context.text.titleMedium),
      subtitle: Text(about, style: context.text.bodyMedium),
      onTap: onTap,
    );
    Widget run(IconData icon, PuzzleMode mode, String title, String about) {
      final best = settings?.best(mode) ?? 0;
      return row(
        icon,
        title,
        best == 0 ? about : '$about ${strings.runBest(best)}',
        () => unawaited(openPuzzles(context, mode)),
      );
    }

    void open(Widget page) =>
        Navigator.of(context).push(MaterialPageRoute<void>(builder: (_) => page));

    return Scaffold(
      appBar: AppBar(title: Text(strings.puzzles)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(top: 4, bottom: 24),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 12),
              child: Text(
                rating == null || rating.solved == 0
                    ? strings.puzzlesExplained
                    : rating.isSettled
                    ? strings.yourPuzzleRating(rating.value.round())
                    : strings.puzzleRatingSettles(rating.value.round()),
                style: context.text.bodyLarge,
              ),
            ),
            row(
              Icons.extension_outlined,
              strings.puzzlesMixed,
              strings.puzzlesMixedExplained,
              () => unawaited(openPuzzles(context, PuzzleMode.mixed)),
            ),
            row(
              Icons.replay,
              strings.puzzlesAgain,
              strings.puzzlesDue(due),
              due == 0 ? null : () => unawaited(openPuzzles(context, PuzzleMode.again)),
            ),
            run(
              Icons.timer_outlined,
              PuzzleMode.storm,
              strings.puzzleStorm,
              strings.puzzleStormExplained,
            ),
            run(Icons.link, PuzzleMode.streak, strings.puzzleStreak, strings.puzzleStreakExplained),
            row(
              Icons.category_outlined,
              strings.puzzlesByTheme,
              strings.puzzlesByThemeExplained,
              () => open(const _ThemesScreen()),
            ),
            row(
              Icons.call_split,
              strings.puzzlesByOpening,
              strings.puzzlesByOpeningExplained,
              () => open(const _PuzzleOpeningsScreen()),
            ),
          ],
        ),
      ),
    );
  }
}

/// Themes a learner can practise on their own, by kind.
const puzzleThemes = {
  'tactics': [
    'hangingPiece',
    'fork',
    'pin',
    'skewer',
    'discoveredAttack',
    'discoveredCheck',
    'doubleCheck',
    'capturingDefender',
    'deflection',
    'attraction',
    'interference',
    'clearance',
    'xRayAttack',
    'intermezzo',
    'trappedPiece',
    'sacrifice',
    'quietMove',
    'defensiveMove',
  ],
  'mates': [
    'mateIn1',
    'mateIn2',
    'mateIn3',
    'mateIn4',
    'backRankMate',
    'smotheredMate',
    'operaMate',
    'anastasiaMate',
    'arabianMate',
    'bodenMate',
    'hookMate',
    'epauletteMate',
    'dovetailMate',
    'swallowstailMate',
    'pillsburysMate',
    'morphysMate',
    'doubleBishopMate',
    'blindSwineMate',
  ],
  'attack': ['kingsideAttack', 'queensideAttack', 'exposedKing', 'attackingF2F7'],
  'pawns': ['advancedPawn', 'promotion', 'underPromotion', 'enPassant'],
  'endings': [
    'pawnEndgame',
    'rookEndgame',
    'queenEndgame',
    'queenRookEndgame',
    'bishopEndgame',
    'knightEndgame',
    'zugzwang',
  ],
};

class _ThemesScreen extends StatelessWidget {
  const _ThemesScreen();

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    return Scaffold(
      appBar: AppBar(title: Text(strings.puzzlesByTheme)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            for (final MapEntry(key: kind, value: themes) in puzzleThemes.entries) ...[
              Padding(
                padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
                child: Text(strings.themeKind(kind), style: context.text.titleLarge),
              ),
              for (final theme in themes)
                _Choice(
                  title: strings.themeName(theme),
                  onTap: () => unawaited(
                    openPuzzles(
                      context,
                      PuzzleMode.theme,
                      theme: theme,
                      title: strings.themeName(theme),
                    ),
                  ),
                ),
            ],
          ],
        ),
      ),
    );
  }
}

class _PuzzleOpeningsScreen extends ConsumerWidget {
  const _PuzzleOpeningsScreen();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final openings = ref.watch(contentProvider).value?.puzzleOpenings() ?? const <PuzzleOpening>[];
    return Scaffold(
      appBar: AppBar(title: Text(strings.puzzlesByOpening)),
      body: SafeArea(
        child: PageList(
          padding: const EdgeInsets.only(bottom: 24),
          children: [
            for (final opening in openings)
              _Choice(
                title: opening.name,
                about: strings.puzzlesCount(opening.puzzles),
                onTap: () => unawaited(
                  openPuzzles(context, PuzzleMode.theme, theme: opening.theme, title: opening.name),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _Choice extends StatelessWidget {
  const _Choice({required this.title, required this.onTap, this.about});

  final String title;
  final String? about;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) => InkWell(
    onTap: onTap,
    child: Container(
      constraints: const BoxConstraints(minHeight: 48),
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      alignment: AlignmentDirectional.centerStart,
      child: Row(
        children: [
          Expanded(child: Text(title, style: context.text.bodyLarge!.copyWith(height: 1.25))),
          if (about != null) ...[
            const SizedBox(width: 12),
            Text(about!, style: context.text.bodyMedium),
          ],
        ],
      ),
    ),
  );
}
