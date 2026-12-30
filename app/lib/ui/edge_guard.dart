import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _screen = MethodChannel('tabiya/screen');

/// How much of each side Android leaves to an app, in points. It cuts off what is above that.
const _granted = 200;

/// Keeps every touch on [child] for the child, also at the edge of the screen, where a finger that
/// slides inwards would otherwise go back to the last screen. Beside the child it still does.
///
/// The child hears of touches through a [Listener]. Anything else in it that waits for a gesture, such
/// as a [GestureDetector], would wait in vain.
class EdgeGuard extends StatefulWidget {
  const EdgeGuard({super.key, required this.left, required this.right, required this.child});

  /// The rows of the child, an eighth of its height each, counted from the top and with the most important
  /// first. On Android only the first few of each side can be kept, about four on a phone.
  final List<int> left;
  final List<int> right;
  final Widget child;

  @override
  State<EdgeGuard> createState() => _EdgeGuardState();
}

/// It stands in the way of "back" itself instead of through a [PopScope], which only does so from the next
/// frame on. Android can be quicker than that.
class _EdgeGuardState extends State<EdgeGuard> implements PopEntry<Object?> {
  /// What Android was told last, and by whom. A new screen speaks before the old one is gone.
  static _EdgeGuardState? _speaker;
  static List<int>? _told;

  // On Android the gesture belongs to the phone, which has to be asked to leave an area alone.
  final _isAndroid = defaultTargetPlatform == TargetPlatform.android;
  bool _isShown = false;

  /// False while a finger is on the child, and shortly after Android has taken it away from there. The
  /// "back" that follows was meant as a move, so the screen stays.
  @override
  final ValueNotifier<bool> canPopNotifier = ValueNotifier(true);
  ModalRoute<Object?>? _route;
  Timer? _release;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isShown = ModalRoute.isCurrentOf(context) ?? true;
    if (_isAndroid) {
      final route = ModalRoute.of(context);
      if (route != _route) {
        _route?.unregisterPopEntry(this);
        _route = route?..registerPopEntry(this);
      }
    }
    // The place of the child changes with the size of the screen.
    MediaQuery.sizeOf(context);
    _tellSoon();
  }

  @override
  void didUpdateWidget(EdgeGuard old) {
    super.didUpdateWidget(old);
    _tellSoon();
  }

  @override
  void dispose() {
    _release?.cancel();
    _route?.unregisterPopEntry(this);
    canPopNotifier.dispose();
    if (_speaker == this) unawaited(_tell(null));
    super.dispose();
  }

  void _hold({required bool isHeld}) {
    _release?.cancel();
    canPopNotifier.value = !isHeld;
  }

  @override
  void onPopInvokedWithResult(bool didPop, Object? result) {
    if (!didPop) _hold(isHeld: false);
  }

  @override
  void onPopInvoked(bool didPop) => throw UnimplementedError();

  void _tellSoon() {
    if (!_isAndroid) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_isShown) {
        final box = context.findRenderObject()! as RenderBox;
        // Measured within its own screen, which may still be on its way in.
        final screen = ModalRoute.of(context)?.subtreeContext?.findRenderObject();
        final area = box.localToGlobal(Offset.zero, ancestor: screen) & box.size;
        final pixels = View.of(context).devicePixelRatio;
        final row = area.height / 8;
        // Most of a row is as good as all of it.
        final kept = (_granted / row + 0.3).floor();
        _speaker = this;
        unawaited(
          _tell([
            for (final (rows, from, to) in [
              (widget.left, area.left, area.center.dx),
              (widget.right, area.center.dx, area.right),
            ])
              for (final at in rows.take(kept))
                for (final side in [from, area.top + at * row, to, area.top + (at + 1) * row])
                  (side * pixels).round(),
          ]),
        );
      } else if (_speaker == this) {
        unawaited(_tell(null));
      }
    });
  }

  /// Four numbers for each area: left, top, right and bottom.
  static Future<void> _tell(List<int>? areas) async {
    if (areas == null) _speaker = null;
    if (listEquals(areas, _told)) return;
    _told = areas;
    try {
      await _screen.invokeMethod<void>('keepTouches', areas);
    } on MissingPluginException {
      // Tests have no phone.
    }
  }

  @override
  Widget build(BuildContext context) {
    final guarded = RawGestureDetector(
      excludeFromSemantics: true,
      gestures: {
        EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
          EagerGestureRecognizer.new,
          (_) {},
        ),
      },
      child: widget.child,
    );
    if (!_isAndroid) return guarded;
    return Listener(
      onPointerDown: (_) => _hold(isHeld: true),
      onPointerUp: (_) => _hold(isHeld: false),
      onPointerCancel: (_) {
        _release?.cancel();
        _release = Timer(const Duration(milliseconds: 1500), () => _hold(isHeld: false));
      },
      child: guarded,
    );
  }
}
