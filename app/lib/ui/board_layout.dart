import 'dart:math';

import 'package:material_ui/material_ui.dart';

import 'page_list.dart';

/// Puts a board, a strip above it, words and actions where they fit best: under each other on a
/// phone held upright, side by side on its side.
class BoardLayout extends StatelessWidget {
  const BoardLayout({
    super.key,
    required this.top,
    required this.board,
    required this.words,
    required this.actions,
    this.scroll,
  });

  final Widget top;
  final Widget board;
  final Widget words;
  final Widget actions;
  final ScrollController? scroll;

  /// With less room than this, the actions scroll along with the words instead of covering them.
  static const _roomForBoth = 190.0;

  @override
  Widget build(BuildContext context) {
    final panel = ReadingWidth(
      child: LayoutBuilder(
        builder: (context, box) {
          final together = box.maxHeight < _roomForBoth;
          final buttons = Padding(
            padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
            child: actions,
          );
          return Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Expanded(
                child: SingleChildScrollView(
                  controller: scroll,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.stretch,
                    children: [
                      Padding(padding: const EdgeInsets.fromLTRB(20, 14, 20, 8), child: words),
                      if (together) buttons,
                    ],
                  ),
                ),
              ),
              if (!together) buttons,
            ],
          );
        },
      ),
    );
    return OrientationBuilder(
      builder: (context, orientation) => orientation == Orientation.landscape
          ? Row(
              children: [
                BoardSquare(child: board),
                Expanded(
                  child: Column(
                    children: [
                      const SizedBox(height: 8),
                      top,
                      Expanded(child: panel),
                    ],
                  ),
                ),
              ],
            )
          : Column(
              children: [
                const SizedBox(height: 4),
                top,
                const SizedBox(height: 6),
                BoardSquare(child: board),
                Expanded(child: panel),
              ],
            ),
    );
  }
}

/// A board as large as fits, that leaves room for the words on a screen that is nearly square, such as
/// an unfolded phone or half a tablet.
class BoardSquare extends StatelessWidget {
  const BoardSquare({super.key, required this.child});

  /// Room for the words beside and below the board.
  static const _beside = 300.0;
  static const _below = 220.0;

  /// Up to this width, which every phone has, the board takes all of it when the screen is upright.
  static const _phone = 440.0;

  /// What stands above the board: the bar with the title, and the line of stations.
  static const _above = 100.0;

  final Widget child;

  @override
  Widget build(BuildContext context) {
    final MediaQueryData(:size, :padding) = MediaQuery.of(context);
    final largest = size.width > size.height
        ? size.width - padding.horizontal - _beside
        : max(_phone, size.height - padding.vertical - _above - _below);
    return ConstrainedBox(
      constraints: BoxConstraints(maxWidth: max(0, largest)),
      child: AspectRatio(aspectRatio: 1, child: child),
    );
  }
}
