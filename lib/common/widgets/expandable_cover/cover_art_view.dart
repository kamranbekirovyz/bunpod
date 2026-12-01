import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;

class CoverArtView extends StatelessWidget {
  const CoverArtView({
    super.key,
    required this.art,
    required this.open,
  });

  final CoverArt art;
  final double open;

  // same for small and big, or it flashes while flying
  static const double _imageWidth = 360;

  static final MaterialShapeBorder _closedShape = MaterialShapeBorder(
    shape: ShapeValues.cover,
  );

  // almost sharp, or corners of the cover are cut
  static final MaterialShapeBorder _openShape = MaterialShapeBorder(
    shape: RoundedPolygon.rectangle(
      width: 1,
      height: 1,
      rounding: const CornerRounding(radius: 0.04),
      centerX: 0.5,
      centerY: 0.5,
    ),
  );

  @override
  Widget build(BuildContext context) {
    final Widget glyph = FractionallySizedBox(
      widthFactor: 0.3,
      heightFactor: 0.3,
      child: FittedBox(
        child: Icon(
          Icons.podcasts_rounded,
          color: art.scheme.onPrimaryContainer,
        ),
      ),
    );

    return Transform.rotate(
      angle: art.tilt * (1 - open),
      child: ClipPath(
        clipper: ShapeBorderClipper(
          shape:
              _closedShape.lerpTo(_openShape, open.clamp(0.0, 1.0)) ??
              _openShape,
        ),
        child: SmoothImage(
          url: art.image,
          width: _imageWidth,
          placeholderColor: art.scheme.primaryContainer,
          placeholderChild: glyph,
          errorChild: glyph,
        ),
      ),
    );
  }
}
