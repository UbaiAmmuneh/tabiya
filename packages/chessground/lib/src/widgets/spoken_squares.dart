// Added for Tabiya: the board for people who use a screen reader.
import 'package:dartchess/dartchess.dart';
import 'package:flutter/rendering.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter/semantics.dart';
import 'package:flutter/widgets.dart';

import '../models.dart';
import 'board_controller.dart';
import 'geometry.dart';

/// Names a square and what stands on it.
typedef SquareLabel = String Function(Square square, Piece? piece);

/// Gives a screen reader the 64 squares of a board, from the top left one to the bottom right one.
///
/// It draws nothing and lets every touch through. A double tap of a screen reader calls [onTap].
class SpokenSquares extends StatefulWidget with ChessboardGeometry {
  const SpokenSquares({
    super.key,
    required this.size,
    required this.orientation,
    required this.controller,
    required this.label,
    required this.onTap,
    this.isAlwaysActive = false,
  });

  @override
  final double size;
  @override
  final Side orientation;
  final ChessboardController controller;
  final SquareLabel label;
  final void Function(Square square) onTap;

  /// Whether squares can be chosen even while nobody may move.
  final bool isAlwaysActive;

  @override
  State<SpokenSquares> createState() => _SpokenSquaresState();
}

class _SpokenSquaresState extends State<SpokenSquares> {
  late Listenable _board;

  @override
  void initState() {
    super.initState();
    _board = _listen();
  }

  Listenable _listen() => Listenable.merge([
    widget.controller.piecesNotifier,
    widget.controller.gameNotifier,
    widget.controller.pendingPromotionNotifier,
    widget.controller.highlightNotifier,
  ])..addListener(_changed);

  @override
  void didUpdateWidget(SpokenSquares old) {
    super.didUpdateWidget(old);
    if (old.controller == widget.controller) return;
    _board.removeListener(_changed);
    _board = _listen();
  }

  @override
  void dispose() {
    _board.removeListener(_changed);
    super.dispose();
  }

  /// The board also tells of changes while widgets are being built. Those wait for the next frame.
  void _changed() {
    if (SchedulerBinding.instance.schedulerPhase == SchedulerPhase.persistentCallbacks) {
      SchedulerBinding.instance.addPostFrameCallback((_) {
        if (mounted) setState(() {});
      });
    } else {
      setState(() {});
    }
  }

  @override
  Widget build(BuildContext context) => CustomPaint(
    size: Size.square(widget.size),
    painter: _SquaresPainter(
      pieces: widget.controller.pieces,
      // The choice of a new piece covers the board.
      isCovered: widget.controller.pendingPromotionNotifier.value != null,
      isActive: widget.isAlwaysActive || widget.controller.interactive,
      selected: widget.controller.highlightNotifier.selected,
      geometry: widget,
      label: widget.label,
      onTap: widget.onTap,
      direction: Directionality.of(context),
    ),
  );
}

/// The same for a board that is being set up. Every square can be chosen.
class SpokenEditor extends StatelessWidget with ChessboardGeometry {
  const SpokenEditor({
    super.key,
    required this.size,
    required this.pieces,
    required this.label,
    required this.onTap,
    required this.child,
  });

  @override
  final double size;
  @override
  Side get orientation => Side.white;
  final Pieces pieces;
  final SquareLabel label;
  final void Function(Square square) onTap;

  /// The board itself, which has nothing to say.
  final Widget child;

  @override
  Widget build(BuildContext context) => CustomPaint(
    foregroundPainter: _SquaresPainter(
      pieces: pieces,
      isCovered: false,
      isActive: true,
      selected: null,
      geometry: this,
      label: label,
      onTap: onTap,
      direction: Directionality.of(context),
    ),
    child: ExcludeSemantics(child: child),
  );
}

class _SquaresPainter extends CustomPainter {
  const _SquaresPainter({
    required this.pieces,
    required this.isCovered,
    required this.isActive,
    required this.selected,
    required this.geometry,
    required this.label,
    required this.onTap,
    required this.direction,
  });

  final Pieces pieces;
  final bool isCovered;
  final bool isActive;
  final Square? selected;
  final ChessboardGeometry geometry;
  final SquareLabel label;
  final void Function(Square square) onTap;
  final TextDirection direction;

  @override
  void paint(Canvas canvas, Size size) {}

  @override
  bool? hitTest(Offset position) => false;

  @override
  SemanticsBuilderCallback get semanticsBuilder => (_) {
    if (isCovered) return const [];
    final isWhite = geometry.orientation == Side.white;
    return [
      for (var place = 0; place < 64; place++)
        if (Square.fromCoords(
              File(isWhite ? place % 8 : 7 - place % 8),
              Rank(isWhite ? 7 - place ~/ 8 : place ~/ 8),
            )
            case final square)
          CustomPainterSemantics(
            key: ValueKey(square),
            rect: geometry.squareOffset(square) & Size.square(geometry.squareSize),
            properties: SemanticsProperties(
              // Tests and tools find a square by this.
              identifier: 'square-${square.name}',
              sortKey: OrdinalSortKey(place.toDouble()),
              label: label(square, pieces[square]),
              textDirection: direction,
              button: isActive ? true : null,
              selected: selected == square ? true : null,
              onTap: isActive ? () => onTap(square) : null,
            ),
          ),
    ];
  };

  @override
  bool shouldRepaint(_SquaresPainter old) => false;

  @override
  bool shouldRebuildSemantics(_SquaresPainter old) => true;
}
