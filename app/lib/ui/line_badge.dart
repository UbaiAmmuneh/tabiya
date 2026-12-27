import 'package:material_ui/material_ui.dart';

import 'theme.dart';

/// The round code that identifies an opening everywhere in the app.
class LineBadge extends StatelessWidget {
  const LineBadge(this.line, {super.key, this.size = 40});

  final LineStyle line;
  final double size;

  @override
  Widget build(BuildContext context) => ExcludeSemantics(
    child: Container(
      width: size,
      height: size,
      alignment: Alignment.center,
      decoration: BoxDecoration(color: line.color, shape: BoxShape.circle),
      child: Text(
        line.code,
        textScaler: TextScaler.noScaling,
        style: TextStyle(
          color: line.onColor,
          fontSize: size * 0.44,
          fontWeight: FontWeight.w700,
          height: 1,
        ),
      ),
    ),
  );
}
