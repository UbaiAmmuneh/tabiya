import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// The app's board, with the same look and behaviour everywhere.
class BoardView extends StatelessWidget {
  const BoardView({
    super.key,
    required this.controller,
    required this.orientation,
    this.onMove,
    this.shapes = const {},
    this.hidePieces = false,
    this.onSquare,
  });

  final ChessboardController controller;
  final Side orientation;
  final void Function(Move move)? onMove;
  final Set<Shape> shapes;

  /// For blindfold questions. Legal moves are hidden too, since they would give pieces away.
  final bool hidePieces;

  /// When set, the board only takes taps on squares.
  final void Function(Square square)? onSquare;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final size = box.biggest.shortestSide;
      final board = Chessboard(
        size: size,
        controller: controller,
        orientation: orientation,
        onMove: (move, {viaDragAndDrop}) => onMove?.call(move),
        shapes: shapes,
        settings: ChessboardSettings(
          colorScheme: boardColors,
          pieceAssets: PieceSet.cburnettAssets,
          enablePremoves: false,
          blindfoldMode: hidePieces,
          showValidMoves: !hidePieces,
          animationDuration: MediaQuery.disableAnimationsOf(context)
              ? Duration.zero
              : const Duration(milliseconds: 220),
        ),
      );
      return Semantics(
        label: context.strings.chessBoard,
        child: onSquare == null
            ? board
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (tap) => onSquare!(_squareAt(tap.localPosition, size)),
                child: IgnorePointer(child: board),
              ),
      );
    },
  );

  Square _squareAt(Offset at, double size) {
    final column = (at.dx / size * 8).floor().clamp(0, 7);
    final row = (at.dy / size * 8).floor().clamp(0, 7);
    return orientation == Side.white
        ? Square.fromCoords(File(column), Rank(7 - row))
        : Square.fromCoords(File(7 - column), Rank(row));
  }
}

/// What the board needs to show [position]. Only [player] may move, or nobody when null.
GameData boardData(Position position, {Move? lastMove, Side? player}) => GameData(
  fen: position.fen,
  playerSide: switch (player) {
    null => PlayerSide.none,
    Side.white => PlayerSide.white,
    Side.black => PlayerSide.black,
  },
  sideToMove: position.turn,
  validMoves: makeLegalMoves(position),
  lastMove: lastMove,
  kingSquareInCheck: position.isCheck ? position.board.kingOf(position.turn) : null,
);

/// An arrow along a move.
Arrow moveArrow(String uci, Color color, {double scale = 1}) => Arrow(
  color: color,
  orig: Square.parse(uci.substring(0, 2))!,
  dest: Square.parse(uci.substring(2, 4))!,
  scale: scale,
);

/// The arrows and circles a course draws for a move, thinner than the move itself.
Set<Shape> courseShapes(List<PgnCommentShape> shapes, Color color) => {
  for (final shape in shapes)
    if (shape.from == shape.to)
      Circle(color: color, orig: shape.from, scale: 0.7)
    else
      Arrow(color: color, orig: shape.from, dest: shape.to, scale: 0.45),
};
