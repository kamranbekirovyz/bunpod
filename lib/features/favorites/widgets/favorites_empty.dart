import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;

class FavoritesEmpty extends StatelessWidget {
  const FavoritesEmpty({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 40),
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: .center,
            decoration: ShapeDecoration(
              color: cs.tertiaryContainer,
              shape: MaterialShapeBorder(
                shape: MaterialShapes.gem,
              ),
            ),
            child: Icon(
              Icons.favorite_rounded,
              size: 32,
              color: cs.onTertiaryContainer,
            ),
          ),
          16.gap,
          Text(
            'Tap the heart on an episode to keep it here.',
            textAlign: .center,
            style: tt.bodyLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        ],
      ),
    );
  }
}
