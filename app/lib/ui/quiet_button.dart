import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// The second choice next to a `LineButton`.
class QuietButton extends StatelessWidget {
  const QuietButton({super.key, required this.label, required this.onPressed});

  final String label;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) => OutlinedButton(
    onPressed: onPressed,
    style: OutlinedButton.styleFrom(
      minimumSize: const Size.fromHeight(52),
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      foregroundColor: context.colors.ink,
      side: BorderSide(color: context.colors.ink, width: 1.5),
      textStyle: context.text.labelLarge,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
    ),
    child: Text(label, textAlign: TextAlign.center),
  );
}
