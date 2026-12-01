import 'dart:ui' show ImageFilter;

import 'package:bunpod/common/widgets/expandable_cover/cover_art_motion.dart';
import 'package:material_ui/material_ui.dart';

class CoverArtBackdrop extends StatelessWidget {
  const CoverArtBackdrop({
    super.key,
    required this.animation,
    required this.color,
    required this.fade,
  });

  final Animation<double> animation;
  final Color color;
  final double fade;

  static const double _blur = 24;
  static const double _dim = 0.5;

  @override
  Widget build(BuildContext context) {
    final Curve open = CoverArtMotion.open(context);
    final Curve close = CoverArtMotion.close(context);

    return AnimatedBuilder(
      animation: animation,
      builder: (context, _) {
        // same spring as the cover
        final Curve curve = animation.status == .reverse ? close : open;
        final double shown =
            curve.transform(animation.value).clamp(0.0, 1.0) * (1 - fade);

        return BackdropFilter(
          filter: ImageFilter.blur(
            sigmaX: _blur * shown,
            sigmaY: _blur * shown,
          ),
          child: ColoredBox(
            color: color.withValues(alpha: _dim * shown),
          ),
        );
      },
    );
  }
}
