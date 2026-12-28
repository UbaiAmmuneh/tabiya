import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import '../ui/theme.dart';

/// The 20 levels as one line on the map. A station fills in once its level has been beaten.
class LevelLine extends StatefulWidget {
  const LevelLine({super.key, required this.level, required this.beaten, required this.onChanged});

  final int level;

  /// `familiar` for a win with the coach, `solid` for one without.
  final Map<int, Mastery> beaten;
  final ValueChanged<int> onChanged;

  static const _gap = 52.0;

  @override
  State<LevelLine> createState() => _LevelLineState();
}

class _LevelLineState extends State<LevelLine> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addPostFrameCallback((_) => _center());
  }

  @override
  void didUpdateWidget(LevelLine old) {
    super.didUpdateWidget(old);
    if (old.level != widget.level) WidgetsBinding.instance.addPostFrameCallback((_) => _center());
  }

  /// Keeps the chosen level in the middle, so that its neighbours are always in reach.
  void _center() {
    if (!mounted || !_scroll.hasClients) return;
    final target =
        20 + (widget.level - 0.5) * LevelLine._gap - _scroll.position.viewportDimension / 2;
    final offset = target.clamp(0.0, _scroll.position.maxScrollExtent);
    if (MediaQuery.disableAnimationsOf(context)) {
      _scroll.jumpTo(offset);
    } else {
      _scroll.animateTo(offset, duration: const Duration(milliseconds: 250), curve: Curves.easeOut);
    }
  }

  @override
  void dispose() {
    _scroll.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final strings = context.strings;
    final scaler = MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);
    // The line climbs from left to right in every language, like the tracks of moves.
    return Directionality(
      textDirection: TextDirection.ltr,
      child: SingleChildScrollView(
        controller: _scroll,
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 20),
        child: Row(
          children: [
            for (final BotLevel(:number) in botLevels)
              Semantics(
                button: true,
                selected: number == widget.level,
                label: strings.levelNumber(number),
                value: switch (widget.beaten[number]) {
                  null => null,
                  Mastery.solid => strings.beaten,
                  _ => strings.beatenWithCoach,
                },
                excludeSemantics: true,
                onTap: () => widget.onChanged(number),
                child: GestureDetector(
                  behavior: HitTestBehavior.opaque,
                  onTap: () => widget.onChanged(number),
                  child: CustomPaint(
                    painter: _StationPainter(
                      isFirst: number == 1,
                      isLast: number == botLevels.length,
                      isChosen: number == widget.level,
                      beaten: widget.beaten[number],
                      colors: context.colors,
                    ),
                    child: SizedBox(
                      width: LevelLine._gap,
                      height: 44 + scaler.scale(20),
                      child: Align(
                        alignment: Alignment.bottomCenter,
                        child: Text(
                          '$number',
                          textScaler: scaler,
                          style: context.text.labelLarge!.copyWith(
                            fontSize: 15,
                            color: number == widget.level
                                ? context.colors.ink
                                : context.colors.inkSoft,
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _StationPainter extends CustomPainter {
  _StationPainter({
    required this.isFirst,
    required this.isLast,
    required this.isChosen,
    required this.beaten,
    required this.colors,
  });

  final bool isFirst;
  final bool isLast;
  final bool isChosen;
  final Mastery? beaten;
  final MapColors colors;

  static const _y = 22.0;

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, _y);
    final rail = Paint()
      ..color = colors.ink
      ..strokeWidth = 7;
    canvas.drawLine(
      Offset(isFirst ? center.dx : 0, _y),
      Offset(isLast ? center.dx : size.width, _y),
      rail,
    );
    void disc(double radius, Color color) =>
        canvas.drawCircle(center, radius, Paint()..color = color);
    if (isChosen) {
      disc(19, colors.ink);
      disc(15.5, colors.paper);
    }
    disc(11, colors.ink);
    if (beaten == Mastery.solid) return;
    disc(7, colors.paper);
    if (beaten == Mastery.familiar) {
      canvas.drawArc(
        Rect.fromCircle(center: center, radius: 7),
        pi / 2,
        pi,
        true,
        Paint()..color = colors.ink,
      );
    }
  }

  @override
  bool shouldRepaint(_StationPainter old) =>
      old.isChosen != isChosen || old.beaten != beaten || old.colors != colors;
}
