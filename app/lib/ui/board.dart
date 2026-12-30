import 'package:chessground/chessground.dart';
import 'package:dartchess/dartchess.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:material_ui/material_ui.dart';

import 'edge_guard.dart';
import 'feel.dart';
import 'look.dart';
import 'theme.dart';

/// The app's board, with the same look and behaviour everywhere. To a screen reader it is 64 squares
/// and the opponent's last move.
class BoardView extends ConsumerStatefulWidget {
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

  /// For blindfold questions. Legal moves are hidden too, since they would give pieces away, and a
  /// screen reader hears only the names of the squares.
  final bool hidePieces;

  /// When set, the board only takes taps on squares.
  final void Function(Square square)? onSquare;

  /// Squares marked with a star, to be visited by a piece.
  final Set<Square> stars;

  @override
  ConsumerState<BoardView> createState() => _BoardViewState();
}

class _BoardViewState extends ConsumerState<BoardView> {
  late GameData _shown;

  /// The last move, for people who cannot see it. Empty after a move they made on this board.
  String _spoken = '';

  /// The move just made here by hand, until the position shows it.
  Move? _own;

  /// Where a finger came down on a board that only takes taps.
  (int pointer, Square square)? _touched;

  @override
  void initState() {
    super.initState();
    _shown = widget.controller.game;
    widget.controller.addListener(_changed);
  }

  @override
  void didUpdateWidget(BoardView old) {
    super.didUpdateWidget(old);
    if (old.controller == widget.controller) return;
    old.controller.removeListener(_changed);
    widget.controller.addListener(_changed);
    _shown = widget.controller.game;
    _spoken = '';
    _own = null;
  }

  @override
  void dispose() {
    widget.controller.removeListener(_changed);
    super.dispose();
  }

  /// Plays the sound of a move when one was made. Positions that merely follow another, as when a wrong
  /// move is taken back, are silent.
  void _changed() {
    final (before, now) = (_shown, widget.controller.game);
    if (before.fen == now.fen) return;
    _shown = now;
    final own = _own;
    _own = null;
    final move = now.lastMove;
    if (move is! NormalMove || _halfMoves(now.fen) != _halfMoves(before.fen) + 1) return;
    feel.play(
      now.kingSquareInCheck != null
          ? Sound.check
          : _pieces(now.fen) < _pieces(before.fen)
          ? Sound.capture
          : Sound.move,
    );
    final piece = widget.controller.pieces[move.to];
    // Whoever made it: the opponent, the lesson that plays some moves itself, or a tap on an arrow.
    final isOwn = own is NormalMove && own.from == move.from;
    final strings = context.strings;
    setState(
      () => _spoken = isOwn || piece == null || widget.hidePieces
          ? ''
          : strings.spokenMove(
              strings.pieceNamed(piece.color.name, piece.role.name),
              move.from.name,
              move.to.name,
            ),
    );
  }

  static int _halfMoves(String fen) {
    final parts = fen.split(' ');
    return (int.tryParse(parts.elementAtOrNull(5) ?? '') ?? 1) * 2 +
        (parts.elementAtOrNull(1) == 'b' ? 1 : 0);
  }

  static int _pieces(String fen) => fen.split(' ').first.replaceAll(RegExp(r'[\d/]'), '').length;

  String _labelOf(Square square, Piece? piece) {
    final strings = context.strings;
    if (widget.hidePieces) return square.name;
    final name = piece == null
        ? (widget.stars.contains(square)
              ? strings.squareStar(square.name)
              : strings.squareEmpty(square.name))
        : strings.squareWith(square.name, strings.pieceNamed(piece.color.name, piece.role.name));
    // The circle around a piece that a question is about.
    final isMarked = widget.shapes.any((shape) => shape is Circle && shape.orig == square);
    return isMarked ? strings.squareMarked(name) : name;
  }

  @override
  Widget build(BuildContext context) {
    final look = ref.watch(lookProvider);
    final choose = widget.onSquare;
    return LayoutBuilder(
      builder: (context, box) {
        final size = box.biggest.shortestSide;
        final square = size / 8;
        final board = Chessboard(
          size: size,
          controller: widget.controller,
          orientation: widget.orientation,
          onMove: (move, {viaDragAndDrop}) {
            _own = move;
            widget.onMove?.call(move);
          },
          shapes: widget.shapes,
          promotionLabel: (role) => context.strings.becomes(role.name),
          squareLabel: choose == null ? _labelOf : null,
          moveHint: widget.hidePieces ? null : context.strings.moveHere,
          cancelLabel: context.strings.cancel,
          settings: ChessboardSettings(
            colorScheme: look.board.scheme,
            pieceAssets: look.pieces.assets,
            enableCoordinates: look.showsCoordinates,
            enablePremoves: false,
            blindfoldMode: widget.hidePieces,
            showValidMoves: !widget.hidePieces,
            animationDuration: context.wantsNoMotion ? Duration.zero : look.speed.time,
          ),
        );
        final all = Semantics(
          container: true,
          explicitChildNodes: true,
          label: context.strings.chessBoard,
          child: Stack(
            children: [
              if (choose == null)
                board
              else ...[
                Listener(
                  behavior: HitTestBehavior.opaque,
                  onPointerDown: (touch) =>
                      _touched ??= (touch.pointer, _squareAt(touch.localPosition, size)),
                  onPointerUp: (touch) {
                    final touched = _touched;
                    if (touched?.$1 != touch.pointer) return;
                    _touched = null;
                    // A finger that slides on to another square has changed its mind.
                    final square = _squareAt(touch.localPosition, size);
                    if (square == touched!.$2) choose(square);
                  },
                  onPointerCancel: (touch) {
                    if (_touched?.$1 == touch.pointer) _touched = null;
                  },
                  child: IgnorePointer(child: board),
                ),
                SpokenSquares(
                  size: size,
                  orientation: widget.orientation,
                  controller: widget.controller,
                  label: _labelOf,
                  onTap: choose,
                  isAlwaysActive: true,
                ),
              ],
              for (final star in widget.stars)
                Positioned(
                  left: square * (widget.orientation == Side.white ? star.file : 7 - star.file),
                  top: square * (widget.orientation == Side.white ? 7 - star.rank : star.rank),
                  child: IgnorePointer(
                    // The square says that it has a star.
                    child: Icon(Icons.star_rounded, size: square, color: MapColors.light.ink),
                  ),
                ),
              if (_spoken.isNotEmpty)
                Positioned(
                  left: 0,
                  top: 0,
                  width: 1,
                  height: 1,
                  child: Semantics(container: true, liveRegion: true, label: _spoken),
                ),
            ],
          ),
        );
        // A board that only shows something may be swiped away like the rest of the screen.
        if (widget.onMove == null && choose == null) return all;
        return ListenableBuilder(
          listenable: widget.controller,
          builder: (context, child) =>
              EdgeGuard(left: _rowsToKeep(0), right: _rowsToKeep(7), child: child!),
          child: all,
        );
      },
    );
  }

  Square _squareAt(Offset at, double size) => _squareIn(
    column: (at.dx / size * 8).floor().clamp(0, 7),
    row: (at.dy / size * 8).floor().clamp(0, 7),
  );

  Square _squareIn({required int column, required int row}) => widget.orientation == Side.white
      ? Square.fromCoords(File(column), Rank(7 - row))
      : Square.fromCoords(File(7 - column), Rank(row));

  /// The rows of a [column] at the edge of the screen, first those where a finger will pick something up:
  /// pieces that can move, then the player's others, then the rest from the bottom.
  List<int> _rowsToKeep(int column) {
    final game = widget.controller.game;
    final player = switch (game.playerSide) {
      PlayerSide.white => Side.white,
      PlayerSide.black => Side.black,
      PlayerSide.both => game.sideToMove,
      PlayerSide.none => null,
    };
    int order(int row) {
      final square = _squareIn(column: column, row: row);
      if (player == null || widget.controller.pieces[square]?.color != player) return 2;
      return game.validMoves[square]?.isNotEmpty ?? false ? 0 : 1;
    }

    return [
      for (final wanted in [0, 1, 2])
        for (var row = 7; row >= 0; row--)
          if (order(row) == wanted) row,
    ];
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
