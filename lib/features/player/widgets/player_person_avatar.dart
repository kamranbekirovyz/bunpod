import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;

// A person's photo cut to a soft shape, a different one for each person.
// [morph] goes 0 to 1 while the card is pressed: the shape turns into the
// next one and twists a little around the photo.
class PlayerPersonAvatar extends StatelessWidget {
  const PlayerPersonAvatar({
    super.key,
    required this.person,
    required this.index,
    required this.size,
    required this.morph,
    required this.scheme,
  });

  final Person person;
  final int index;
  final double size;
  final double morph;
  final ColorScheme scheme;

  static final List<MaterialShapeBorder> _shapes = [
    MaterialShapeBorder(shape: MaterialShapes.cookie9Sided),
    MaterialShapeBorder(shape: MaterialShapes.clover8Leaf),
    MaterialShapeBorder(shape: MaterialShapes.cookie6Sided),
    MaterialShapeBorder(shape: MaterialShapes.sunny),
    MaterialShapeBorder(shape: MaterialShapes.cookie12Sided),
    MaterialShapeBorder(shape: MaterialShapes.cookie7Sided),
  ];

  @override
  Widget build(BuildContext context) {
    final String name = (person.name ?? '').trim();
    final String? image = person.image;
    final MaterialShapeBorder rest = _shapes[index % _shapes.length];
    final MaterialShapeBorder held = _shapes[(index + 1) % _shapes.length];
    final double angle = morph * 0.5;

    final Widget initial = Center(
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: Theme.of(context).textTheme.headlineMedium?.copyWith(
          color: scheme.onSecondaryContainer,
          fontWeight: .w700,
        ),
      ),
    );

    return Transform.rotate(
      angle: angle,
      child: ClipPath(
        clipper: ShapeBorderClipper(
          shape: rest.lerpTo(held, morph.clamp(0.0, 1.0))!,
        ),
        child: Transform.rotate(
          angle: -angle,
          child: SizedBox.square(
            dimension: size,
            child: image == null || image.isEmpty
                ? ColoredBox(
                    color: scheme.secondaryContainer,
                    child: initial,
                  )
                : SmoothImage(
                    url: image,
                    width: size,
                    height: size,
                    placeholderColor: scheme.secondaryContainer,
                    errorChild: initial,
                  ),
          ),
        ),
      ),
    );
  }
}
