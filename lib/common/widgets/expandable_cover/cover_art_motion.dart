import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

abstract final class CoverArtMotion {
  static const Duration duration = Duration(milliseconds: 420);

  static Curve open(BuildContext context) {
    return _curve(
      context,
      const MaterialSpringMotion.expressiveSpatialDefault().copyWith(
        stiffness: 520,
      ),
    );
  }

  // calmer than opening
  static Curve close(BuildContext context) {
    return _curve(
      context,
      const MaterialSpringMotion.standardSpatialDefault(),
    ).flipped;
  }

  static Curve _curve(BuildContext context, SpringMotion motion) {
    return SpringHeroCurve(
      navigator: Navigator.of(context),
      duration: duration,
      motion: motion,
    );
  }
}
