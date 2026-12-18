import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;

class ExploreSearchIdle extends StatelessWidget {
  const ExploreSearchIdle({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        mainAxisSize: .min,
        children: [
          Container(
            width: 72,
            height: 72,
            alignment: .center,
            decoration: ShapeDecoration(
              color: cs.secondaryContainer,
              shape: MaterialShapeBorder(
                shape: MaterialShapes.cookie9Sided,
              ),
            ),
            child: Icon(
              Icons.podcasts_rounded,
              size: 32,
              color: cs.onSecondaryContainer,
            ),
          ),
          16.gap,
          Text(
            context.l10n.exploreSearchIdle,
            style: tt.bodyLarge?.copyWith(color: cs.onSurfaceVariant),
            textAlign: .center,
          ),
        ],
      ),
    );
  }
}
