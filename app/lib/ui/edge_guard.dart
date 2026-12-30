import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

const _screen = MethodChannel('tabiya/screen');

/// Keeps every touch on [child] for the child, also at the edge of the screen, where a finger that
/// slides inwards would otherwise go back to the last screen. Beside the child it still does.
///
/// The child hears of touches through a [Listener]. Anything else in it that waits for a gesture, such
/// as a [GestureDetector], would wait in vain.
class EdgeGuard extends StatefulWidget {
  const EdgeGuard({super.key, required this.child});

  final Widget child;

  @override
  State<EdgeGuard> createState() => _EdgeGuardState();
}

class _EdgeGuardState extends State<EdgeGuard> {
  /// What Android was told last, and by whom. A new screen speaks before the old one is gone.
  static _EdgeGuardState? _speaker;
  static Rect? _told;

  bool _isShown = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    _isShown = ModalRoute.isCurrentOf(context) ?? true;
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
    if (_speaker == this) unawaited(_tell(null));
    super.dispose();
  }

  void _tellSoon() {
    // On Android the gesture belongs to the phone, which has to be asked to leave this area alone.
    if (defaultTargetPlatform != TargetPlatform.android) return;
    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      if (_isShown) {
        final box = context.findRenderObject()! as RenderBox;
        // Measured within its own screen, which may still be on its way in.
        final screen = ModalRoute.of(context)?.subtreeContext?.findRenderObject();
        final area = box.localToGlobal(Offset.zero, ancestor: screen) & box.size;
        final pixels = View.of(context).devicePixelRatio;
        _speaker = this;
        unawaited(
          _tell(
            Rect.fromLTRB(
              area.left * pixels,
              area.top * pixels,
              area.right * pixels,
              area.bottom * pixels,
            ),
          ),
        );
      } else if (_speaker == this) {
        unawaited(_tell(null));
      }
    });
  }

  static Future<void> _tell(Rect? area) async {
    if (area == null) _speaker = null;
    if (area == _told) return;
    _told = area;
    try {
      await _screen.invokeMethod<void>(
        'keepTouches',
        area == null
            ? null
            : [area.left.round(), area.top.round(), area.right.round(), area.bottom.round()],
      );
    } on MissingPluginException {
      // Tests have no phone.
    }
  }

  @override
  Widget build(BuildContext context) => RawGestureDetector(
    excludeFromSemantics: true,
    gestures: {
      EagerGestureRecognizer: GestureRecognizerFactoryWithHandlers<EagerGestureRecognizer>(
        EagerGestureRecognizer.new,
        (_) {},
      ),
    },
    child: widget.child,
  );
}
