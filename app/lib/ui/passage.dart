import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// A title and what it means, read aloud when it changes.
class Passage extends StatelessWidget {
  const Passage({
    super.key,
    required this.title,
    required this.body,
    this.more,
    this.icon,
    this.color,
  });

  final String title;
  final String body;
  final String? more;
  final IconData? icon;
  final Color? color;

  @override
  Widget build(BuildContext context) => Semantics(
    liveRegion: true,
    child: Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            if (icon != null) ...[Icon(icon, color: color, size: 26), const SizedBox(width: 8)],
            Expanded(child: Text(title, style: context.text.titleLarge)),
          ],
        ),
        if (body.isNotEmpty) ...[
          const SizedBox(height: 6),
          Text(body, style: context.text.bodyLarge),
        ],
        if (more != null) ...[
          const SizedBox(height: 10),
          Text(more!, style: context.text.bodyMedium),
        ],
      ],
    ),
  );
}
