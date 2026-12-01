import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:expressive_shapes/expressive_shapes.dart';

class ExploreRank extends StatelessWidget {
  const ExploreRank({super.key, required this.rank});

  final int rank;

  static const double _size = 36;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    final (Color? background, Color foreground) = switch (rank) {
      1 => (cs.primary, cs.onPrimary),
      2 || 3 => (cs.primaryContainer, cs.onPrimaryContainer),
      _ => (null, cs.onSurfaceVariant),
    };

    return Container(
      width: _size,
      height: _size,
      alignment: .center,
      decoration: background == null
          ? null
          : ShapeDecoration(
              color: background,
              shape: MaterialShapeBorder(shape: MaterialShapes.cookie9Sided),
            ),
      child: Text(
        '$rank',
        style: GoogleFonts.unbounded(
          textStyle: tt.labelLarge,
          fontWeight: .w700,
          color: foreground,
          fontFeatures: const [.tabularFigures()],
        ),
      ),
    );
  }
}
