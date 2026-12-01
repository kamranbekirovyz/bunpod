import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class GrayscaleFade extends StatelessWidget {
  const GrayscaleFade({
    super.key,
    required this.gray,
    required this.motion,
    required this.child,
  });

  final bool gray;
  final Motion motion;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SingleMotionBuilder(
      motion: motion,
      value: gray ? 0.0 : 1.0,
      active: !MediaQuery.disableAnimationsOf(context),
      builder: (context, t, child) {
        final double s = t.clamp(0.0, 1.0);
        final double r = 0.2126 * (1 - s);
        final double g = 0.7152 * (1 - s);
        final double b = 0.0722 * (1 - s);

        return ColorFiltered(
          colorFilter: ColorFilter.matrix([
            r + s, g, b, 0, 0, //
            r, g + s, b, 0, 0, //
            r, g, b + s, 0, 0, //
            0, 0, 0, 1, 0, //
          ]),
          child: child,
        );
      },
      child: child,
    );
  }
}
