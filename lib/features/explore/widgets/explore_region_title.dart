import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ExploreRegionTitle extends StatelessWidget {
  const ExploreRegionTitle({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = exploreTopCharts.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return BlocBuilder<RegionsCubit, List<Region>>(
      bloc: locator<RegionsCubit>(),
      builder: (context, _) {
        final Region region = locator<RegionsCubit>().selected;

        return Semantics(
          button: true,
          label: context.l10n.exploreRegionChange,
          child: GestureDetector(
            behavior: .opaque,
            onTap: () {
              Navigator.of(context).push(
                const ExploreRegionPage().asAdaptiveSheetRoute<void>(),
              );
            },
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  label,
                  style: tt.titleMedium?.copyWith(
                    color: cs.onPrimaryContainer,
                  ),
                ),
                4.gap,
                FittedBox(
                  fit: .scaleDown,
                  child: Row(
                    children: [
                      Text(
                        region.label(context.l10n),
                        style: GoogleFonts.unbounded(
                          textStyle: tt.headlineMedium,
                          fontWeight: .w700,
                          letterSpacing: -1,
                          color: cs.onPrimaryContainer,
                        ),
                      ),
                      8.gap,
                      Icon(
                        Icons.expand_more_rounded,
                        size: 32,
                        color: cs.onPrimaryContainer,
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        );
      },
    );
  }
}
