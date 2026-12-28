import 'package:material_ui/material_ui.dart';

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
    final panel = LayoutBuilder(
      builder: (context, box) {
        final together = box.maxHeight < _roomForBoth;
        final buttons = Padding(padding: const EdgeInsets.fromLTRB(20, 4, 20, 12), child: actions);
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
    );
    return OrientationBuilder(
      builder: (context, orientation) => orientation == Orientation.landscape
          ? Row(
              children: [
                AspectRatio(aspectRatio: 1, child: board),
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
                AspectRatio(aspectRatio: 1, child: board),
                Expanded(child: panel),
              ],
            ),
    );
  }
}
