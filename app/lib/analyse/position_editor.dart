import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart' show MoveTree, SetupFault, faultIn;

import '../l10n/app_localizations.dart';
import '../ui/choices.dart';
import '../ui/board_layout.dart';
import '../ui/line_button.dart';
import '../ui/look.dart';
import '../ui/quiet_button.dart';
import '../ui/theme.dart';
import 'analysis_screen.dart';

/// A board on which pieces are put by hand.
class PositionEditor extends ConsumerStatefulWidget {
  const PositionEditor({super.key});

  @override
  ConsumerState<PositionEditor> createState() => _PositionEditorState();
}

/// A corner the king may still castle to.
typedef _Corner = ({Side side, CastlingSide wing});

class _PositionEditorState extends ConsumerState<PositionEditor> {
  Pieces _pieces = {...readFen(kInitialBoardFEN)};

  /// The piece a tap puts down. Null takes pieces away.
  Piece? _brush = Piece.whitePawn;
  Side _turn = Side.white;
  final Set<_Corner> _castling = {..._corners};

  static const List<_Corner> _corners = [
    (side: Side.white, wing: CastlingSide.king),
    (side: Side.white, wing: CastlingSide.queen),
    (side: Side.black, wing: CastlingSide.king),
    (side: Side.black, wing: CastlingSide.queen),
  ];

  void _put(Square square) => setState(() {
    _pieces = {..._pieces};
    final brush = _brush;
    // A second tap with the same piece takes it away again.
    if (brush == null || _pieces[square] == brush) {
      _pieces.remove(square);
      return;
    }
    // There is only one king of each colour, so it moves here.
    if (brush.role == Role.king) _pieces.removeWhere((_, piece) => piece == brush);
    _pieces[square] = brush;
  });

  void _fill(Pieces pieces) => setState(() {
    _pieces = {...pieces};
    _turn = Side.white;
    _castling
      ..clear()
      ..addAll(_corners);
  });

  /// Whether king and rook still stand where they would have to.
  bool _canCastle(_Corner corner) {
    final rank = corner.side == Side.white ? Rank.first : Rank.eighth;
    final file = corner.wing == CastlingSide.king ? File.h : File.a;
    return _pieces[Square.fromCoords(File.e, rank)] == Piece(color: corner.side, role: Role.king) &&
        _pieces[Square.fromCoords(file, rank)] == Piece(color: corner.side, role: Role.rook);
  }

  String get _fen {
    final castling = [
      for (final corner in _corners)
        if (_castling.contains(corner) && _canCastle(corner))
          switch (corner) {
            (side: Side.white, wing: CastlingSide.king) => 'K',
            (side: Side.white, wing: CastlingSide.queen) => 'Q',
            (side: Side.black, wing: CastlingSide.king) => 'k',
            _ => 'q',
          },
    ].join();
    final turn = _turn == Side.white ? 'w' : 'b';
    return '${writeFen(_pieces)} $turn ${castling.isEmpty ? '-' : castling} - 0 1';
  }

  /// What is wrong with the position, or null when it can be analysed.
  String? _problem(Strings strings) {
    final setup = Setup.parseFen(_fen);
    return switch (faultIn(setup)) {
      null => Chess.fromSetup(setup).isGameOver ? strings.setupOver : null,
      (what: SetupFault.kings, side: _) => strings.setupNeedsKings,
      (what: SetupFault.pawnRows, side: _) => strings.setupPawns,
      (what: SetupFault.pawns, :final side) => strings.setupTooManyPawns(side.name),
      (what: SetupFault.pieces, :final side) => strings.setupTooManyPieces(side.name),
      (what: SetupFault.check, :final side) => strings.setupCheck(side.name),
      (what: SetupFault.impossible, side: _) => strings.setupImpossible,
    };
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final look = ref.watch(lookProvider);
    final problem = _problem(strings);
    final possible = _corners.where(_canCastle).toList();
    return Scaffold(
      appBar: AppBar(title: Text(strings.setUpPosition)),
      body: SafeArea(
        child: BoardLayout(
          top: const SizedBox.shrink(),
          // A piece is drawn across the squares here. Away from the edge that is no swipe back.
          board: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 32),
            child: LayoutBuilder(
              builder: (context, box) => Semantics(
                container: true,
                explicitChildNodes: true,
                label: strings.chessBoard,
                child: SpokenEditor(
                  size: box.biggest.shortestSide,
                  pieces: _pieces,
                  label: (square, piece) => piece == null
                      ? strings.squareEmpty(square.name)
                      : strings.squareWith(
                          square.name,
                          strings.pieceNamed(piece.color.name, piece.role.name),
                        ),
                  onTap: _put,
                  child: ChessboardEditor(
                    size: box.biggest.shortestSide,
                    orientation: Side.white,
                    pieces: _pieces,
                    pointerMode: EditorPointerMode.edit,
                    settings: ChessboardSettings(
                      colorScheme: look.board.scheme,
                      pieceAssets: look.pieces.assets,
                    ),
                    onEditedSquare: _put,
                  ),
                ),
              ),
            ),
          ),
          words: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              for (final side in Side.values)
                Row(
                  children: [
                    for (final role in const [
                      Role.pawn,
                      Role.knight,
                      Role.bishop,
                      Role.rook,
                      Role.queen,
                      Role.king,
                    ])
                      _Brush(
                        label: strings.pieceNamed(side.name, role.name),
                        isChosen: _brush == Piece(color: side, role: role),
                        onTap: () => setState(() => _brush = Piece(color: side, role: role)),
                        child: Image(
                          image: look.pieces.assets[Piece(color: side, role: role).kind]!,
                        ),
                      ),
                    if (side == Side.white)
                      _Brush(
                        label: strings.eraser,
                        isChosen: _brush == null,
                        onTap: () => setState(() => _brush = null),
                        child: Icon(Icons.backspace_outlined, color: MapColors.light.ink),
                      )
                    else
                      const Spacer(),
                  ],
                ),
              Choices<Side>(
                title: strings.whoMoves,
                options: {Side.white: strings.playWhite, Side.black: strings.playBlack},
                value: _turn,
                onChanged: (side) => setState(() => _turn = side),
              ),
              if (possible.isNotEmpty) ...[
                const SizedBox(height: 20),
                Text(strings.mayCastle, style: context.text.titleMedium),
                for (final corner in possible)
                  SwitchListTile(
                    contentPadding: EdgeInsets.zero,
                    title: Text(
                      corner.wing == CastlingSide.king
                          ? strings.castleShort(corner.side.name)
                          : strings.castleLong(corner.side.name),
                      style: context.text.bodyLarge,
                    ),
                    value: _castling.contains(corner),
                    onChanged: (may) =>
                        setState(() => may ? _castling.add(corner) : _castling.remove(corner)),
                  ),
              ],
              const SizedBox(height: 20),
              QuietButton(label: strings.clearBoard, onPressed: () => _fill(const {})),
              const SizedBox(height: 8),
              QuietButton(
                label: strings.firstPosition,
                onPressed: () => _fill(readFen(kInitialBoardFEN)),
              ),
            ],
          ),
          actions: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              if (problem != null) ...[
                Semantics(liveRegion: true, child: Text(problem, style: context.text.bodyLarge)),
                const SizedBox(height: 8),
              ],
              LineButton(
                label: strings.analysePosition,
                onPressed: problem != null
                    ? null
                    : () => Navigator.of(context).pushReplacement(
                        MaterialPageRoute<void>(
                          builder: (_) => AnalysisScreen(
                            tree: MoveTree(startFen: _fen),
                            side: _turn,
                            panel: AnalysisPanel.engine,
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
}

class _Brush extends StatelessWidget {
  const _Brush({
    required this.label,
    required this.isChosen,
    required this.onTap,
    required this.child,
  });

  final String label;
  final bool isChosen;
  final VoidCallback onTap;
  final Widget child;

  @override
  Widget build(BuildContext context) => Expanded(
    child: Semantics(
      label: label,
      button: true,
      selected: isChosen,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          height: 48,
          padding: const EdgeInsets.all(5),
          decoration: BoxDecoration(
            // The pieces are drawn for the board, so they stand on its colour in both themes.
            color: isChosen ? const Color(0xFFF2C94C) : const Color(0xFFDCE5ED),
            border: Border.all(color: context.colors.paper),
            borderRadius: BorderRadius.circular(8),
          ),
          child: ExcludeSemantics(child: child),
        ),
      ),
    ),
  );
}
