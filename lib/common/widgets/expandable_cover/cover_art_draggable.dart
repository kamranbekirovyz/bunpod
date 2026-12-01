import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class CoverArtDraggable extends StatefulWidget {
  const CoverArtDraggable({
    super.key,
    required this.onClose,
    required this.builder,
    required this.child,
  });

  final VoidCallback onClose;

  // away is 0 at center, 1 when dragged far
  final Widget Function(BuildContext context, double away, Widget child)
  builder;
  final Widget child;

  @override
  State<CoverArtDraggable> createState() => _CoverArtDraggableState();
}

class _CoverArtDraggableState extends State<CoverArtDraggable> {
  static const double _closeDistance = 110;
  static const double _closeVelocity = 700;
  static const double _farDistance = 320;
  static const double _shrink = 0.2;

  final ValueNotifier<Offset> _drag = ValueNotifier<Offset>(Offset.zero);

  bool _dragging = false;

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  void _onUpdate(DragUpdateDetails details) {
    _dragging = true;
    _drag.value += details.delta;
  }

  void _onEnd(DragEndDetails details) {
    final bool far = _drag.value.distance > _closeDistance;
    final bool thrown =
        details.velocity.pixelsPerSecond.distance > _closeVelocity;

    far || thrown ? widget.onClose() : _release();
  }

  void _release() {
    _dragging = false;
    _drag.value = Offset.zero;
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: .opaque,
      onTap: widget.onClose,
      onPanUpdate: _onUpdate,
      onPanEnd: _onEnd,
      onPanCancel: _release,
      child: ValueListenableBuilder<Offset>(
        valueListenable: _drag,
        builder: (context, drag, child) {
          return MotionBuilder<Offset>(
            motion: const MaterialSpringMotion.expressiveSpatialDefault(),
            value: drag,
            converter: const OffsetMotionConverter(),
            // follows the finger, springs only when let go
            active: !_dragging && !MediaQuery.disableAnimationsOf(context),
            builder: (context, offset, child) {
              final double away = (offset.distance / _farDistance).clamp(
                0.0,
                1.0,
              );

              return widget.builder(
                context,
                away,
                Transform.translate(
                  offset: offset,
                  child: Transform.scale(
                    scale: 1 - _shrink * away,
                    child: child,
                  ),
                ),
              );
            },
            child: child,
          );
        },
        child: widget.child,
      ),
    );
  }
}
