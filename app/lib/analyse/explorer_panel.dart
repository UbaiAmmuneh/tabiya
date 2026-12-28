import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../data/providers.dart';
import '../ui/line_badge.dart';
import '../ui/theme.dart';
import 'analysis_controller.dart';
import 'engine_panel.dart';
import 'engine_watch.dart';

/// Whose games the statistics count. Null counts everybody's.
class ExplorerBand extends Notifier<RatingBand?> {
  @override
  RatingBand? build() => null;

  void choose(RatingBand? band) => state = band;
}

final explorerBandProvider = NotifierProvider<ExplorerBand, RatingBand?>(ExplorerBand.new);

/// A move of the statistics in one band, with how its games ended.
typedef Popular = ({String uci, MoveCount games});

/// What people of [band] play, most popular first.
List<Popular> popularMoves(List<MoveStats> stats, RatingBand? band) {
  final all = [
    for (final move in stats)
      (
        uci: move.uci,
        games: band == null
            ? move.bands.fold(MoveCount.zero, (sum, count) => sum + count)
            : move.bands[band.index],
      ),
  ];
  return all.where((move) => move.games.total > 0).toList()
    ..sort((a, b) => b.games.total.compareTo(a.games.total));
}

/// What people play in the position on the board, and how it went for them.
class ExplorerPanel extends ConsumerWidget {
  const ExplorerPanel({super.key, required this.analysis, required this.engine});

  final AnalysisController analysis;
  final EngineWatch engine;

  static const _shown = 8;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final strings = context.strings;
    final position = analysis.at.position;
    final band = ref.watch(explorerBandProvider);
    final stats = ref.watch(contentProvider).value?.stats(positionKey(position));
    final moves = popularMoves(stats ?? const [], band);
    final total = moves.fold(0, (sum, move) => sum + move.games.total);
    final chosen = ref.watch(chosenProvider);
    final taught = ref.watch(taughtProvider).at(position.turn, positionKey(position));
    final opening = analysis.opening;
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        if (opening != null) Text(opening, style: context.text.titleLarge),
        if (moves.isNotEmpty) ...[
          _whose(context, ref, band, total),
          for (final move in moves.take(_shown))
            _MoveRow(
              name: position.makeSan(position.normalizeMove(readMove(move.uci)!)).$2,
              games: move.games,
              total: total,
              course: taught
                  .where((t) => t.$2.uci == move.uci && chosen.contains(t.$1.id))
                  .firstOrNull
                  ?.$1,
              onTap: () => analysis.play(readMove(move.uci)!),
            ),
        ] else ...[
          const SizedBox(height: 4),
          if (position.isGameOver)
            Text(
              position.isCheckmate
                  ? strings.gameOverMate(position.turn.opposite.name)
                  : strings.gameOverDraw,
              style: context.text.bodyLarge,
            )
          else ...[
            Text(
              analysis.tree.startFen == null ? strings.gamesRunOut : strings.noGamesForSetup,
              style: context.text.bodyLarge,
            ),
            for (final line in engine.opinion?.lines ?? const <EngineLine>[])
              EngineLineRow(
                line: line,
                position: position,
                most: 4,
                onPlay: (uci) => analysis.play(readMove(uci)!),
              ),
            if (engine.opinion == null)
              Padding(
                padding: const EdgeInsets.symmetric(vertical: 12),
                child: Text(
                  engine.isBroken ? strings.engineStuck : strings.engineStarts,
                  style: context.text.bodyMedium,
                ),
              ),
          ],
          // Other players may have been here, although those of this band have not.
          if (stats != null && stats.isNotEmpty) _whose(context, ref, band, total),
        ],
      ],
    );
  }

  Widget _whose(BuildContext context, WidgetRef ref, RatingBand? band, int total) {
    final strings = context.strings;
    String name(RatingBand? band) =>
        band == null ? strings.allPlayers : strings.playersRated(band.name);
    return Row(
      children: [
        Flexible(
          child: PopupMenuButton<RatingBand>(
            tooltip: strings.whoseGames,
            color: context.colors.paper,
            // A menu cannot give back null, so choosing everybody is done by its own item.
            onSelected: ref.read(explorerBandProvider.notifier).choose,
            itemBuilder: (_) => [
              PopupMenuItem(
                onTap: () => ref.read(explorerBandProvider.notifier).choose(null),
                child: Text(name(null), style: context.text.bodyLarge),
              ),
              for (final band in RatingBand.values)
                PopupMenuItem(
                  value: band,
                  child: Text(name(band), style: context.text.bodyLarge),
                ),
            ],
            child: ConstrainedBox(
              constraints: const BoxConstraints(minHeight: 48),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Flexible(child: Text(name(band), style: context.text.labelLarge)),
                  Icon(Icons.arrow_drop_down, color: context.colors.ink),
                ],
              ),
            ),
          ),
        ),
        const SizedBox(width: 8),
        Text(strings.gamesHere(total), style: context.text.bodyMedium),
      ],
    );
  }
}

class _MoveRow extends StatelessWidget {
  const _MoveRow({
    required this.name,
    required this.games,
    required this.total,
    required this.course,
    required this.onTap,
  });

  final String name;
  final MoveCount games;
  final int total;

  /// The opening of the learner's that plays this move.
  final Course? course;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final share = games.total / total;
    int percent(int count) => (100 * count / games.total).round();
    return Semantics(
      button: true,
      child: InkWell(
        onTap: onTap,
        child: ConstrainedBox(
          constraints: const BoxConstraints(minHeight: 48),
          child: Row(
            children: [
              ConstrainedBox(
                constraints: const BoxConstraints(minWidth: 58),
                child: Text(
                  name,
                  textDirection: TextDirection.ltr,
                  textAlign: Directionality.of(context) == TextDirection.ltr
                      ? TextAlign.left
                      : TextAlign.right,
                  style: context.text.labelLarge,
                ),
              ),
              if (course case final mine?)
                Semantics(
                  label: mine.isOwn ? strings.inYourOwnLines : strings.inYourOpening(mine.title),
                  child: LineBadge(LineStyle.of(mine.id), size: 26),
                )
              else
                const SizedBox(width: 26),
              SizedBox(
                width: 66,
                child: Text(
                  share < 0.005
                      ? strings.underOnePercent
                      : strings.shareOfGames((100 * share).round()),
                  textAlign: TextAlign.end,
                  style: context.text.bodyLarge,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Semantics(
                  label: strings.resultsOf(
                    percent(games.white),
                    percent(games.draws),
                    percent(games.black),
                  ),
                  child: _Results(games),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

/// White's wins, draws and Black's wins next to each other.
class _Results extends StatelessWidget {
  const _Results(this.games);

  final MoveCount games;

  @override
  Widget build(BuildContext context) => Container(
    height: 16,
    clipBehavior: Clip.antiAlias,
    decoration: BoxDecoration(
      borderRadius: BorderRadius.circular(4),
      border: Border.all(color: context.colors.inkSoft),
    ),
    child: Row(
      textDirection: TextDirection.ltr,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (final (count, color) in [
          (games.white, const Color(0xFFFFFFFF)),
          (games.draws, const Color(0xFF9AAABA)),
          (games.black, const Color(0xFF16293D)),
        ])
          if (count > 0)
            Expanded(
              flex: count,
              child: ColoredBox(color: color),
            ),
      ],
    ),
  );
}
