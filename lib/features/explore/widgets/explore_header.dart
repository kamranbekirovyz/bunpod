import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreHeader extends StatelessWidget {
  const ExploreHeader({super.key});

  void _openTopCharts(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          return const ExploreCategoryPage(category: exploreTopCharts);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: .opaque,
      // see all button is already there for screen readers
      excludeFromSemantics: true,
      onTap: () {
        _openTopCharts(context);
      },
      child: ExploreInk(
        // goes under app bar
        padding: .fromLTRB(
          24,
          MediaQuery.paddingOf(context).top + 8,
          24,
          24,
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            ExploreRegionTitle(label: context.l10n.exploreTopChartsIn),
            20.gap,
            const SizedBox(
              height: 128,
              child: ExploreCoverFan(category: exploreTopCharts),
            ),
            24.gap,
            ExploreSeeAllButton(
              onTap: () {
                _openTopCharts(context);
              },
            ),
          ],
        ),
      ),
    );
  }
}
