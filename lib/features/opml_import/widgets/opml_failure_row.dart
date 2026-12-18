import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;

class OpmlFailureRow extends StatelessWidget {
  const OpmlFailureRow({
    super.key,
    required this.failure,
    required this.borderRadius,
  });

  final OpmlFailure failure;
  final BorderRadius borderRadius;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final String title = failure.feed.title ?? '';

    return Container(
      padding: const .all(16),
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: borderRadius,
      ),
      child: Row(
        children: [
          Container(
            width: 56,
            height: 56,
            alignment: .center,
            decoration: ShapeDecoration(
              color: cs.errorContainer,
              shape: MaterialShapeBorder(
                shape: MaterialShapes.ghostish,
              ),
            ),
            child: Icon(
              Icons.sentiment_very_dissatisfied_rounded,
              color: cs.onErrorContainer,
            ),
          ),
          16.gap,
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title.isEmpty ? context.l10n.opmlImportUntitledShow : title,
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: tt.titleMedium?.copyWith(
                    color: cs.onSurface,
                    fontWeight: .w700,
                  ),
                ),
                4.gap,
                Text(
                  failure.reason,
                  style: tt.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
