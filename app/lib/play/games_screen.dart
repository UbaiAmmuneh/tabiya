import 'package:dartchess/dartchess.dart' show Side;
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart' show DateFormat;
import 'package:material_ui/material_ui.dart';

import '../data/database.dart';
import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/theme.dart';
import 'review_screen.dart';

/// How a finished game is called in lists: against whom, and how it ended.
String gameTitle(Strings strings, SavedGame game) {
  if (game.level == null) return strings.twoPlayersResult(game.winner?.name ?? 'draw');
  if (game.winner == null) return strings.drewAgainst(game.level!);
  return game.winner == game.learner
      ? strings.wonAgainst(game.level!)
      : strings.lostAgainst(game.level!);
}

/// Every finished game, with a search over openings, levels and results.
class GamesScreen extends ConsumerStatefulWidget {
  const GamesScreen({super.key});

  @override
  ConsumerState<GamesScreen> createState() => _GamesScreenState();
}

class _GamesScreenState extends ConsumerState<GamesScreen> {
  final _search = TextEditingController();

  @override
  void dispose() {
    _search.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final games = ref.watch(finishedGamesProvider).value ?? const <SavedGame>[];
    final words = _search.text.toLowerCase().split(' ').where((w) => w.isNotEmpty);
    final dates = DateFormat.yMMMd(Localizations.localeOf(context).toLanguageTag());
    final shown = [
      for (final game in games)
        if (words.every('${gameTitle(strings, game)} ${game.opening ?? ''}'.toLowerCase().contains))
          game,
    ];
    return Scaffold(
      appBar: AppBar(title: Text(strings.yourGames)),
      body: SafeArea(
        child: games.isEmpty
            ? Padding(
                padding: const EdgeInsets.all(20),
                child: Text(strings.noGamesYet, style: context.text.bodyLarge),
              )
            : ListView.builder(
                padding: const EdgeInsets.only(top: 8, bottom: 24),
                keyboardDismissBehavior: ScrollViewKeyboardDismissBehavior.onDrag,
                itemCount: shown.isEmpty ? 2 : shown.length + 1,
                itemBuilder: (context, i) {
                  if (i == 0) return _searchField(context);
                  if (shown.isEmpty) {
                    return Padding(
                      padding: const EdgeInsets.all(20),
                      child: Text(strings.noGameFound, style: context.text.bodyLarge),
                    );
                  }
                  return _row(context, shown[i - 1], dates);
                },
              ),
      ),
    );
  }

  Widget _searchField(BuildContext context) => Padding(
    padding: const EdgeInsets.fromLTRB(20, 4, 20, 8),
    child: TextField(
      controller: _search,
      onChanged: (_) => setState(() {}),
      autocorrect: false,
      textInputAction: TextInputAction.search,
      style: context.text.bodyLarge,
      decoration: InputDecoration(
        labelText: context.strings.searchGames,
        hintText: context.strings.searchGamesHint,
        prefixIcon: const Icon(Icons.search),
        suffixIcon: _search.text.isEmpty
            ? null
            : IconButton(
                icon: const Icon(Icons.close),
                tooltip: context.strings.clearSearch,
                onPressed: () => setState(_search.clear),
              ),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(8)),
      ),
    ),
  );

  Widget _row(BuildContext context, SavedGame game, DateFormat dates) {
    final colors = context.colors;
    final count = game.moves.split(' ').where((m) => m.isNotEmpty).length;
    final (icon, color) = switch ((game.winner, game.learner)) {
      (null, _) => (Icons.drag_handle, colors.inkSoft),
      (final winner, null) => (
        winner == Side.white ? Icons.circle_outlined : Icons.circle,
        colors.ink,
      ),
      (final winner, final learner) =>
        winner == learner ? (Icons.check, colors.right) : (Icons.close, colors.wrong),
    };
    return ListTile(
      contentPadding: const EdgeInsets.symmetric(horizontal: 20),
      leading: Icon(icon, color: color),
      title: Text(gameTitle(context.strings, game), style: context.text.titleMedium),
      subtitle: Text(
        [
          ?game.opening,
          context.strings.movesAndDate((count + 1) ~/ 2, dates.format(game.playedAt.toLocal())),
        ].join('\n'),
        style: context.text.bodyMedium,
      ),
      onTap: () =>
          Navigator.of(context)
              .push(MaterialPageRoute<void>(builder: (_) => ReviewScreen(saved: game))),
    );
  }
}
