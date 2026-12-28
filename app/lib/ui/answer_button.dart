import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// One of several answers to a question. Once it is judged it gets a colour and a sign, so that it
/// can be told apart without seeing colour.
class AnswerButton extends StatelessWidget {
  const AnswerButton({super.key, required this.text, this.color, this.icon, this.onTap});

  final String text;
  final Color? color;
  final IconData? icon;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(bottom: 10),
    child: Semantics(
      button: onTap != null,
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(8),
        child: Container(
          constraints: const BoxConstraints(minHeight: 48),
          width: double.infinity,
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 11),
          alignment: AlignmentDirectional.centerStart,
          decoration: BoxDecoration(
            border: Border.all(
              color: color ?? context.colors.rule,
              width: icon == null ? 1.5 : 2.5,
            ),
            borderRadius: BorderRadius.circular(8),
          ),
          child: Row(
            children: [
              Expanded(child: Text(text, style: context.text.bodyLarge!.copyWith(height: 1.3))),
              if (icon != null) ...[const SizedBox(width: 10), Icon(icon, color: color)],
            ],
          ),
        ),
      ),
    ),
  );
}
