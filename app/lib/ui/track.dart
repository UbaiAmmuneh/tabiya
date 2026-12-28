import 'dart:math';

import 'package:material_ui/material_ui.dart';
import 'package:tabiya_core/tabiya_core.dart';

import 'theme.dart';

/// One stop on a track.
@immutable
class Stop {
  const Stop({
    required this.label,
    required this.isStation,
    this.mastery = Mastery.unseen,
    this.isInterchange = false,
  });

  /// The move's name, or null when showing it would give an answer away.
  final String? label;

  /// The learner's moves are stations. The opponent's are ticks the line passes through.
  final bool isStation;
  final Mastery mastery;

  /// Whether another line reaches the position after this move by a different route.
  final bool isInterchange;
}

/// A line of moves drawn like a route on a transit map.
///
/// In a lesson it shows how far along the line the learner is. On the Opening Map it shows how
/// well each move is remembered.
class Track extends StatefulWidget {
  const Track({
    super.key,
    required this.stops,
    required this.line,
    this.position,
    this.padding = 20,
    this.onStop,
    this.follow,
  });

  final List<Stop> stops;
  final LineStyle line;

  /// The next stop, in a lesson. Null on the map, where stops show mastery.
  final int? position;
  final double padding;

  /// Called with the index of a stop that is tapped. Screens that use it need buttons as well, for
  /// people who cannot see the track.
  final void Function(int index)? onStop;

  /// The stop to bring into view, on a map. In a lesson it is [position].
  final int? follow;

  static const gap = 46.0;

  /// How far the rail runs below the top edge.
  static const railY = 15.0;

  /// The height a track takes up, which grows a little with the reader's text size.
  static double heightOf(BuildContext context) => 34 + _scaler(context).scale(16);

  static TextScaler _scaler(BuildContext context) =>
      MediaQuery.textScalerOf(context).clamp(maxScaleFactor: 1.3);

  @override
  State<Track> createState() => _TrackState();
}

class _TrackState extends State<Track> {
  final _scroll = ScrollController();

  @override
  void initState() {
    super.initState();
    if ((_target ?? 0) > 0) WidgetsBinding.instance.addPostFrameCallback((_) => _follow());
  }

  @override
  void didUpdateWidget(Track old) {
    super.didUpdateWidget(old);
    if (_target != (old.position ?? old.follow) || widget.stops.length != old.stops.length) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _follow());
    }
  }

  int? get _target => widget.position ?? widget.follow;

  void _follow() {
    if (!mounted || !_scroll.hasClients || _target == null) return;
    final target = _target! * Track.gap - _scroll.position.viewportDimension / 2;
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
    final scaler = Track._scaler(context);
    final position = widget.position;
    return Semantics(
      label: position == null
          ? widget.stops.map((s) => s.label).whereType<String>().join(', ')
          : context.strings.moveOf(min(position + 1, widget.stops.length), widget.stops.length),
      // Moves run from left to right in every language, like the board's files.
      child: Directionality(
        textDirection: TextDirection.ltr,
        child: ExcludeSemantics(
          child: SingleChildScrollView(
            controller: _scroll,
            scrollDirection: Axis.horizontal,
            padding: EdgeInsets.symmetric(horizontal: widget.padding),
            child: GestureDetector(
              onTapUp: widget.onStop == null || widget.stops.isEmpty
                  ? null
                  : (tap) => widget.onStop!(
                      (tap.localPosition.dx ~/ Track.gap).clamp(0, widget.stops.length - 1),
                    ),
              child: CustomPaint(
                size: Size(widget.stops.length * Track.gap, Track.heightOf(context)),
                painter: _TrackPainter(
                  stops: widget.stops,
                  line: widget.line,
                  position: position,
                  colors: context.colors,
                  label: context.text.labelLarge!.copyWith(fontSize: scaler.scale(13), height: 1),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _TrackPainter extends CustomPainter {
  _TrackPainter({
    required this.stops,
    required this.line,
    required this.position,
    required this.colors,
    required this.label,
  });

  final List<Stop> stops;
  final LineStyle line;
  final int? position;
  final MapColors colors;
  final TextStyle label;

  static const _y = Track.railY;

  @override
  void paint(Canvas canvas, Size size) {
    if (stops.isEmpty) return;
    double x(int i) => (i + 0.5) * Track.gap;
    final reached = position ?? stops.length;
    final rail = Paint()
      ..strokeWidth = 7
      ..strokeCap = StrokeCap.round;
    canvas.drawLine(Offset(x(0), _y), Offset(x(stops.length - 1), _y), rail..color = colors.rule);
    if (reached > 0) {
      final end = min(reached, stops.length - 1);
      canvas.drawLine(Offset(x(0), _y), Offset(x(end), _y), rail..color = line.color);
    }
    for (var i = 0; i < stops.length; i++) {
      final stop = stops[i];
      final center = Offset(x(i), _y);
      final passed = i < reached;
      if (stop.isInterchange) _interchange(canvas, center);
      if (stop.isStation) {
        _station(canvas, center, stop, passed: passed, current: i == position);
      } else {
        // An opponent's move: a gap in the rail, like a stop the train runs through.
        canvas.drawCircle(center, 2.5, Paint()..color = colors.paper);
      }
      final text = stop.label;
      if (text == null) continue;
      final painter = TextPainter(
        text: TextSpan(
          text: text,
          style: label.copyWith(
            color: stop.isStation ? colors.ink : colors.inkSoft,
            fontWeight: stop.isStation ? FontWeight.w600 : FontWeight.w400,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();
      painter.paint(canvas, Offset(center.dx - painter.width / 2, _y + 17));
    }
  }

  /// Two short strokes across the rail, the way maps mark where another line joins.
  void _interchange(Canvas canvas, Offset center) {
    final stroke = Paint()
      ..color = colors.ink
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round;
    for (final dx in [-Track.gap / 2 + 3, -Track.gap / 2 - 3]) {
      final x = center.dx + dx;
      canvas.drawLine(Offset(x, center.dy - 8), Offset(x, center.dy + 8), stroke);
    }
  }

  void _station(
    Canvas canvas,
    Offset center,
    Stop stop, {
    required bool passed,
    required bool current,
  }) {
    void disc(double radius, Color color) =>
        canvas.drawCircle(center, radius, Paint()..color = color);
    if (current) {
      disc(13, colors.ink);
      disc(9, colors.paper);
      disc(5, line.color);
      return;
    }
    disc(10, passed ? line.color : colors.rule);
    if (position != null) {
      if (!passed) disc(6, colors.paper);
      return;
    }
    // On the map, a station fills up as the move becomes part of long-term memory.
    switch (stop.mastery) {
      case Mastery.unseen:
        disc(10, colors.rule);
        disc(6.5, colors.paper);
      case Mastery.learning:
        disc(6.5, colors.paper);
      case Mastery.familiar:
        disc(6.5, colors.paper);
        canvas.drawArc(
          Rect.fromCircle(center: center, radius: 6.5),
          pi / 2,
          pi,
          true,
          Paint()..color = line.color,
        );
      case Mastery.solid:
        break;
      case Mastery.mastered:
        disc(13, colors.ink);
        disc(10, line.color);
    }
  }

  @override
  bool shouldRepaint(_TrackPainter old) =>
      old.stops != stops || old.position != position || old.colors != colors || old.label != label;
}
