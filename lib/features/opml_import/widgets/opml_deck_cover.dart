import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:motor/motor.dart';

class OpmlDeckCover extends StatelessWidget {
  const OpmlDeckCover({
    super.key,
    required this.channel,
    required this.size,
    required this.depth,
    required this.side,
  });

  final Channel channel;
  final double size;
  final int depth;
  final int side;

  static const double maxSize = 240;
  static const double _border = 5;

  static final MaterialShapeBorder _shape = MaterialShapeBorder(
    shape: ShapeValues.cover,
  );

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialDefault(),
      // starts below the deck
      from: reduceMotion ? depth.toDouble() : -1,
      value: depth.toDouble(),
      active: !reduceMotion,
      builder: (context, t, child) {
        final double below = math.max(0, -t);
        final double behind = math.max(0, t);

        return Transform.translate(
          offset: Offset(side * size * 0.16 * behind, size * 1.8 * below),
          child: Transform.rotate(
            angle: side * (0.1 * behind + 0.2 * below),
            child: Transform.scale(
              scale: math.max(0, 1 - 0.1 * behind),
              child: Opacity(
                // last ones fade away
                opacity: (3.5 - behind).clamp(0.0, 1.0),
                child: child,
              ),
            ),
          ),
        );
      },
      child: Container(
        width: size,
        height: size,
        padding: const .all(_border),
        decoration: ShapeDecoration(
          color: cs.surface,
          shape: _shape,
        ),
        child: ClipPath(
          clipper: ShapeBorderClipper(shape: _shape),
          child: SmoothImage(
            url: channel.image ?? '',
            width: maxSize,
            placeholderColor: cs.secondaryContainer,
            errorChild: Icon(
              Icons.podcasts_rounded,
              size: size * 0.3,
              color: cs.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}
