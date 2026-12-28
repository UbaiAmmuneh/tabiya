import 'package:material_ui/material_ui.dart';

import '../ui/theme.dart';

/// White's winning chances from the first position to the last. Tapping it goes to that moment.
class ChancesGraph extends StatelessWidget {
  const ChancesGraph({
    super.key,
    required this.chances,
    required this.at,
    required this.moments,
    required this.onChanged,
  });

  /// From 0 to 100, one for every position.
  final List<double> chances;
  final int at;

  /// The positions after the moves that decided the game.
  final Set<int> moments;
  final ValueChanged<int> onChanged;

  static const height = 56.0;

  @override
  Widget build(BuildContext context) => Semantics(
    label: context.strings.chancesGraph,
    // Games are played from left to right in every language.
    child: Directionality(
      textDirection: TextDirection.ltr,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: LayoutBuilder(
          builder: (context, box) {
            void go(Offset touch) => onChanged(
              (touch.dx / box.maxWidth * (chances.length - 1)).round().clamp(0, chances.length - 1),
            );
            return GestureDetector(
              excludeFromSemantics: true,
              onTapUp: (tap) => go(tap.localPosition),
              onHorizontalDragUpdate: (drag) => go(drag.localPosition),
              child: CustomPaint(
                size: Size(box.maxWidth, height),
                painter: _GraphPainter(chances, at, moments, context.colors),
              ),
            );
          },
        ),
      ),
    ),
  );
}

class _GraphPainter extends CustomPainter {
  _GraphPainter(this.chances, this.at, this.moments, this.colors);

  final List<double> chances;
  final int at;
  final Set<int> moments;
  final MapColors colors;

  /// The colours of the pieces, the same in light and dark mode.
  static const _white = Color(0xFFF1F5F9);
  static const _black = Color(0xFF16293D);

  @override
  void paint(Canvas canvas, Size size) {
    final last = chances.length - 1;
    if (last < 1) return;
    final frame = RRect.fromRectAndRadius(Offset.zero & size, const Radius.circular(6));
    Offset point(int i) => Offset(size.width * i / last, size.height * (1 - chances[i] / 100));
    canvas
      ..save()
      ..clipRRect(frame)
      ..drawRect(Offset.zero & size, Paint()..color = _black);
    final area = Path()..moveTo(0, size.height);
    for (var i = 0; i <= last; i++) {
      area.lineTo(point(i).dx, point(i).dy);
    }
    canvas
      ..drawPath(
        area
          ..lineTo(size.width, size.height)
          ..close(),
        Paint()..color = _white,
      )
      ..drawLine(
        Offset(0, size.height / 2),
        Offset(size.width, size.height / 2),
        Paint()..color = const Color(0xFF8193A5),
      )
      ..restore()
      ..drawRRect(
        frame,
        Paint()
          ..color = colors.rule
          ..style = PaintingStyle.stroke
          ..strokeWidth = 1.5,
      );
    for (final i in moments) {
      canvas
        ..drawCircle(point(i), 6, Paint()..color = _white)
        ..drawCircle(point(i), 4.5, Paint()..color = MapColors.light.wrong);
    }
    final x = point(at).dx.clamp(1.5, size.width - 1.5);
    canvas.drawLine(
      Offset(x, -3),
      Offset(x, size.height + 3),
      Paint()
        ..color = const Color(0xFFE8792B)
        ..strokeWidth = 3,
    );
  }

  @override
  bool shouldRepaint(_GraphPainter old) =>
      old.at != at || old.chances != chances || old.colors != colors;
}
