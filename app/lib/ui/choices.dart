import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// A question with a few answers side by side, of which one is chosen.
class Choices<T> extends StatelessWidget {
  const Choices({
    super.key,
    required this.title,
    required this.options,
    required this.value,
    required this.onChanged,
    this.explained,
  });

  final String title;
  final Map<T, String> options;
  final T value;
  final ValueChanged<T> onChanged;

  /// What the current choice means.
  final String? explained;

  @override
  Widget build(BuildContext context) => Padding(
    padding: const EdgeInsets.only(top: 20),
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(title, style: context.text.titleMedium),
        const SizedBox(height: 4),
        Wrap(
          spacing: 8,
          children: [
            for (final MapEntry(key: option, value: label) in options.entries)
              ChoiceChip(
                label: Text(label),
                selected: option == value,
                onSelected: (_) => onChanged(option),
                showCheckmark: false,
                labelStyle: context.text.bodyLarge!.copyWith(
                  height: 1.2,
                  color: option == value ? context.colors.paper : context.colors.ink,
                ),
                color: WidgetStatePropertyAll(
                  option == value ? context.colors.ink : context.colors.paper,
                ),
                side: BorderSide(color: option == value ? context.colors.ink : context.colors.rule),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
              ),
          ],
        ),
        if (explained != null) ...[
          const SizedBox(height: 4),
          Text(explained!, style: context.text.bodyMedium),
        ],
      ],
    ),
  );
}
