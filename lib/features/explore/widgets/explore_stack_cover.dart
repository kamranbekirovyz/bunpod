import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:expressive_shapes/expressive_shapes.dart';

class ExploreStackCover extends StatelessWidget {
  const ExploreStackCover({
    super.key,
    required this.image,
    required this.size,
    required this.border,
    required this.front,
    required this.scheme,
  });

  final String? image;
  final double size;
  final double border;
  final bool front;
  final ColorScheme scheme;

  static const double _radius = 20;

  static final ShapeBorder _frontShape = MaterialShapeBorder(
    shape: ShapeValues.cover,
  );

  @override
  Widget build(BuildContext context) {
    final String? image = this.image;
    final ShapeBorder outerShape = front
        ? _frontShape
        : RoundedRectangleBorder(
            borderRadius: .circular(_radius),
          );
    // smaller radius inside, or border looks thicker at corners
    final ShapeBorder innerShape = front
        ? _frontShape
        : RoundedRectangleBorder(
            borderRadius: .circular(_radius - border),
          );

    final Widget glyph = Icon(
      Icons.podcasts_rounded,
      size: size * 0.36,
      color: scheme.onSecondaryContainer,
    );

    return Container(
      width: size,
      height: size,
      padding: .all(border),
      decoration: ShapeDecoration(
        color: scheme.surface,
        shape: outerShape,
      ),
      child: ClipPath(
        clipper: ShapeBorderClipper(shape: innerShape),
        child: ColoredBox(
          color: scheme.secondaryContainer,
          child: image == null
              ? Center(child: glyph)
              : SmoothImage(
                  url: image,
                  width: size,
                  placeholderColor: scheme.secondaryContainer,
                  placeholderChild: glyph,
                  errorChild: glyph,
                ),
        ),
      ),
    );
  }
}
