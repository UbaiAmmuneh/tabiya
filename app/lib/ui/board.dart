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
    this.stars = const {},
  });

  final ChessboardController controller;
  final Side orientation;
  final void Function(Move move)? onMove;
  final Set<Shape> shapes;

  /// For blindfold questions. Legal moves are hidden too, since they would give pieces away.
  final bool hidePieces;

  /// When set, the board only takes taps on squares.
  final void Function(Square square)? onSquare;

  /// Squares marked with a star, to be visited by a piece.
  final Set<Square> stars;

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
        promotionLabel: (role) => context.strings.becomes(role.name),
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
      final view = Semantics(
        label: context.strings.chessBoard,
        child: onSquare == null
            ? board
            : GestureDetector(
                behavior: HitTestBehavior.opaque,
                onTapUp: (tap) => onSquare!(_squareAt(tap.localPosition, size)),
                child: IgnorePointer(child: board),
              ),
      );
      if (stars.isEmpty) return view;
      final square = size / 8;
      return Stack(
        children: [
          view,
          for (final star in stars)
            Positioned(
              left: square * (orientation == Side.white ? star.file : 7 - star.file),
              top: square * (orientation == Side.white ? 7 - star.rank : star.rank),
              child: IgnorePointer(
                child: Icon(
                  Icons.star_rounded,
                  size: square,
                  color: MapColors.light.ink,
                  semanticLabel: star.name,
                ),
              ),
            ),
        ],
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

/// The arrows and circles of a lesson. Red ones show an attack, yellow ones something to look at.
Set<Shape> lessonShapes(List<PgnCommentShape> shapes, MapColors colors) => {
  for (final shape in shapes)
    ...courseShapes(
      [shape],
      switch (shape.color) {
        CommentShapeColor.red => colors.wrong,
        CommentShapeColor.yellow => colors.note,
        _ => colors.right,
      },
    ),
};

/// The arrows and circles a course draws for a move, thinner than the move itself.
Set<Shape> courseShapes(List<PgnCommentShape> shapes, Color color) => {
  for (final shape in shapes)
    if (shape.from == shape.to)
      Circle(color: color, orig: shape.from, scale: 0.7)
    else
      Arrow(color: color, orig: shape.from, dest: shape.to, scale: 0.45),
};
