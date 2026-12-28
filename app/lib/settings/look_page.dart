import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import '../data/providers.dart';
import '../l10n/app_localizations.dart';
import '../ui/board.dart';
import '../ui/choices.dart';
import '../ui/look.dart';
import '../ui/theme.dart';
import 'settings_screen.dart';

String boardName(Strings strings, BoardColors board) => switch (board) {
  BoardColors.slate => strings.boardSlate,
  BoardColors.green => strings.boardGreen,
  BoardColors.wood => strings.boardWood,
  BoardColors.grey => strings.boardGrey,
};

String piecesName(Strings strings, PieceLook pieces) => switch (pieces) {
  PieceLook.cburnett => strings.piecesCburnett,
  PieceLook.merida => strings.piecesMerida,
  PieceLook.chessnut => strings.piecesChessnut,
  PieceLook.rhosgfx => strings.piecesRhosgfx,
  PieceLook.fantasy => strings.piecesFantasy,
};

/// Colours, pieces and movement, with a board that shows every change at once.
class LookPage extends ConsumerStatefulWidget {
  const LookPage({super.key});

  @override
  ConsumerState<LookPage> createState() => _LookPageState();
}

class _LookPageState extends ConsumerState<LookPage> {
  static final _before = Chess.fromSetup(
    Setup.parseFen('r1bqkbnr/pppp1ppp/2n5/4p3/4P3/5N2/PPPP1PPP/RNBQKB1R w KQkq - 2 3'),
  );
  static final _move = Move.parse('f1c4')!;

  final _board = ChessboardController(game: boardData(_before));
  bool _isMoved = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _play());
  }

  @override
  void dispose() {
    _board.dispose();
    super.dispose();
  }

  /// Plays a move on the board, or takes it back, to show how fast pieces are.
  void _play() {
    if (!mounted) return;
    _isMoved = !_isMoved;
    _board.updatePosition(
      _isMoved ? boardData(_before.play(_move), lastMove: _move) : boardData(_before),
    );
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final look = ref.watch(lookProvider);
    final write = ref.read(settingsWriterProvider);
    final screen = MediaQuery.sizeOf(context);
    return SettingsPage(
      title: strings.settingsLook,
      top: Padding(
        padding: const EdgeInsets.only(bottom: 8),
        // Half the page at most, so that the choices stay in reach.
        child: SizedBox.square(
          dimension: (screen.shortestSide - 40).clamp(120, screen.height * 0.36).toDouble(),
          child: BoardView(controller: _board, orientation: Side.white),
        ),
      ),
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Choices<BoardColors>(
                title: strings.boardColour,
                options: {for (final board in BoardColors.values) board: boardName(strings, board)},
                value: look.board,
                onChanged: (board) => write.look('board', board),
              ),
              Choices<PieceLook>(
                title: strings.pieceSet,
                options: {
                  for (final pieces in PieceLook.values) pieces: piecesName(strings, pieces),
                },
                value: look.pieces,
                onChanged: (pieces) => write.look('pieces', pieces),
              ),
              Choices<MoveSpeed>(
                title: strings.moveSpeed,
                options: {
                  MoveSpeed.still: strings.speedStill,
                  MoveSpeed.fast: strings.speedFast,
                  MoveSpeed.normal: strings.speedNormal,
                  MoveSpeed.slow: strings.speedSlow,
                },
                value: look.speed,
                onChanged: (speed) async {
                  await write.look('speed', speed);
                  WidgetsBinding.instance.addPostFrameCallback((_) => _play());
                },
              ),
              Choices<ThemeMode>(
                title: strings.appTheme,
                options: {
                  ThemeMode.system: strings.themeSystem,
                  ThemeMode.light: strings.themeLight,
                  ThemeMode.dark: strings.themeDark,
                },
                value: look.theme,
                onChanged: (theme) => write.look('theme', theme),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        SettingsSwitch(
          title: strings.showCoordinates,
          value: look.showsCoordinates,
          onChanged: (on) => write.look('coordinates', on),
        ),
      ],
    );
  }
}
