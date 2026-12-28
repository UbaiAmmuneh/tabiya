import 'dart:math';

import 'package:material_ui/material_ui.dart';

/// A list that fills the screen, whose content never gets wider than reads well.
///
/// The room at the sides belongs to the list, so it can be dragged from there too.
class PageList extends StatelessWidget {
  const PageList({
    super.key,
    this.padding = EdgeInsets.zero,
    this.hidesKeyboard = false,
    required List<Widget> this.children,
  }) : itemCount = null,
       itemBuilder = null;

  const PageList.builder({
    super.key,
    this.padding = EdgeInsets.zero,
    this.hidesKeyboard = false,
    required int this.itemCount,
    required NullableIndexedWidgetBuilder this.itemBuilder,
  }) : children = null;

  final EdgeInsets padding;

  /// Whether the keyboard goes away as soon as the list is moved.
  final bool hidesKeyboard;
  final List<Widget>? children;
  final int? itemCount;
  final NullableIndexedWidgetBuilder? itemBuilder;

  @override
  Widget build(BuildContext context) => LayoutBuilder(
    builder: (context, box) {
      final room = max(0.0, (box.maxWidth - ReadingWidth.max) / 2);
      final inside = padding + EdgeInsets.symmetric(horizontal: room);
      final keyboard = hidesKeyboard
          ? ScrollViewKeyboardDismissBehavior.onDrag
          : ScrollViewKeyboardDismissBehavior.manual;
      return children == null
          ? ListView.builder(
              padding: inside,
              keyboardDismissBehavior: keyboard,
              itemCount: itemCount,
              itemBuilder: itemBuilder!,
            )
          : ListView(padding: inside, keyboardDismissBehavior: keyboard, children: children!);
    },
  );
}

/// Keeps words and buttons beside or below a board from getting wider than reads well.
class ReadingWidth extends StatelessWidget {
  const ReadingWidth({super.key, required this.child});

  static const max = 640.0;

  final Widget child;

  @override
  Widget build(BuildContext context) => Align(
    alignment: Alignment.topCenter,
    child: ConstrainedBox(
      constraints: const BoxConstraints(maxWidth: max),
      child: child,
    ),
  );
}
