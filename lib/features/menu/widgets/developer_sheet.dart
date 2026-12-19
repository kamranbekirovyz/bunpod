import 'package:bunpod/bunpod.dart';
import 'package:expressive_sheet/expressive_sheet.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:google_fonts/google_fonts.dart';
import 'package:expressive_shapes/expressive_shapes.dart';

class DeveloperSheet extends StatelessWidget {
  const DeveloperSheet({super.key});

  static Future<void> show(BuildContext context) {
    return showExpressiveSheet<void>(
      context: context,
      builder: (context) {
        return const DeveloperSheet();
      },
    );
  }

  // outer corners sit concentric with the sheet's, inner ones stay tight so
  // the email and the two links read as one block
  static const Radius _outer = .circular(28);
  static const Radius _inner = .circular(8);
  static const double _gap = 2;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: .all(16),
      child: ConstrainedBox(
        constraints: const BoxConstraints(
          maxWidth: 560,
        ),
        child: Material(
          color: cs.surfaceContainerHigh,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(52),
          ),
          clipBehavior: .antiAlias,
          child: Padding(
            padding: const .all(24),
            child: Column(
              mainAxisSize: .min,
              crossAxisAlignment: .stretch,
              children: [
                8.gap,
                Align(
                  alignment: .centerLeft,
                  child: ClipPath(
                    clipper: ShapeBorderClipper(
                      shape: MaterialShapeBorder(
                        shape: MaterialShapes.bun,
                      ),
                    ),
                    child: SizedBox(
                      width: 96,
                      height: 96,
                      child: SmoothImage(
                        url: AppValues.makerImageUrl,
                      ),
                    ),
                  ),
                ),
                24.gap,
                Text(
                  context.l10n.developerRole.toUpperCase(),
                  style: GoogleFonts.googleSansCode(
                    textStyle: tt.labelMedium,
                    fontWeight: .w700,
                    letterSpacing: 1.4,
                    color: cs.primary,
                  ),
                ),
                6.gap,
                Text(
                  AppValues.makerName,
                  style: GoogleFonts.unbounded(
                    textStyle: tt.headlineSmall,
                    fontWeight: .w700,
                    letterSpacing: -0.6,
                    color: cs.onSurface,
                  ),
                ),
                12.gap,
                Text(
                  context.l10n.developerPitch,
                  style: tt.titleMedium?.copyWith(
                    height: 1.35,
                    fontWeight: .w400,
                    color: cs.onSurfaceVariant,
                  ),
                ),
                28.gap,
                const DeveloperEmail(
                  borderRadius: .vertical(top: _outer, bottom: _inner),
                ),
                _gap.gap,
                Row(
                  children: [
                    Expanded(
                      child: DeveloperLinkButton(
                        label: context.l10n.developerPortfolio,
                        url: AppValues.makerPortfolioUrl,
                        prominent: true,
                        borderRadius: const .only(
                          topLeft: _inner,
                          topRight: _inner,
                          bottomLeft: _outer,
                          bottomRight: _inner,
                        ),
                      ),
                    ),
                    _gap.gap,
                    Expanded(
                      child: DeveloperLinkButton(
                        label: context.l10n.developerFollowOnX,
                        url: AppValues.makerXUrl,
                        borderRadius: const .only(
                          topLeft: _inner,
                          topRight: _inner,
                          bottomLeft: _inner,
                          bottomRight: _outer,
                        ),
                      ),
                    ),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
