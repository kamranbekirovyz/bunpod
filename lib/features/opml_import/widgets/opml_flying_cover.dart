import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:motor/motor.dart';

class OpmlFlyingCover extends StatelessWidget {
  const OpmlFlyingCover({
    super.key,
    required this.channel,
    required this.index,
    required this.spot,
  });

  final Channel channel;
  final int index;
  final Offset spot;

  static const double size = 88;
  static const double _border = 3;
  static const double _fall = 420;

  static final List<MaterialShapeBorder> _shapes = [
    MaterialShapeBorder(shape: MaterialShapes.clover4Leaf),
    MaterialShapeBorder(shape: MaterialShapes.cookie7Sided),
    MaterialShapeBorder(shape: MaterialShapes.square),
    MaterialShapeBorder(shape: MaterialShapes.cookie9Sided),
    MaterialShapeBorder(shape: MaterialShapes.circle),
  ];

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final bool reduceMotion = MediaQuery.disableAnimationsOf(context);
    final MaterialShapeBorder shape = _shapes[index % _shapes.length];
    final int side = index.isEven ? 1 : -1;

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialSlow(),
      from: reduceMotion ? 1 : 0,
      value: 1,
      active: !reduceMotion,
      builder: (context, t, child) {
        return Transform.translate(
          // jumps in from below
          offset: spot + Offset(side * 80 * (1 - t), _fall * (1 - t)),
          child: Transform.rotate(
            angle: side * 1.2 * (1 - t),
            child: Opacity(
              opacity: (t * 2).clamp(0.0, 1.0),
              child: child,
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
          shape: shape,
        ),
        child: ClipPath(
          clipper: ShapeBorderClipper(shape: shape),
          child: SmoothImage(
            url: channel.image ?? '',
            width: size,
            placeholderColor: cs.secondaryContainer,
            errorChild: Icon(
              Icons.podcasts_rounded,
              color: cs.onSecondaryContainer,
            ),
          ),
        ),
      ),
    );
  }
}
