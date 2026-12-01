import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class ExploreMorphCard extends StatefulWidget {
  const ExploreMorphCard({
    super.key,
    required this.color,
    required this.radius,
    required this.pressedRadius,
    required this.onTap,
    required this.child,
  });

  final Color color;
  final BorderRadius radius;
  final BorderRadius pressedRadius;
  final VoidCallback onTap;
  final Widget child;

  @override
  State<ExploreMorphCard> createState() => _ExploreMorphCardState();
}

class _ExploreMorphCardState extends State<ExploreMorphCard> {
  final ValueNotifier<bool> _pressed = ValueNotifier<bool>(false);

  @override
  void dispose() {
    _pressed.dispose();
    super.dispose();
  }

  void _setPressed(bool pressed) {
    _pressed.value = pressed;
  }

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: _pressed,
      builder: (context, pressed, _) {
        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: pressed ? 1.0 : 0.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, t, child) {
            return Material(
              color: widget.color,
              borderRadius: BorderRadius.lerp(
                widget.radius,
                widget.pressedRadius,
                t.clamp(0.0, 1.0),
              ),
              clipBehavior: .antiAlias,
              child: InkWell(
                onTap: widget.onTap,
                onHighlightChanged: _setPressed,
                child: child,
              ),
            );
          },
          child: widget.child,
        );
      },
    );
  }
}
