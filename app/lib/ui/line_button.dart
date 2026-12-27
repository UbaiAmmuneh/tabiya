import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// The main action of a screen, in its opening's colour, or in ink when it belongs to none.
class LineButton extends StatelessWidget {
  const LineButton({super.key, this.line, required this.label, required this.onPressed});

  final LineStyle? line;
  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => FilledButton(
    onPressed: onPressed,
    style: FilledButton.styleFrom(
      backgroundColor: line?.color,
      foregroundColor: line?.onColor,
      minimumSize: const Size.fromHeight(52),
      textStyle: context.text.labelLarge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    child: Text(label, textAlign: TextAlign.center),
  );
}
