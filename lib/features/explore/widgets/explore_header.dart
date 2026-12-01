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
    final ColorScheme cs = exploreTopCharts.scheme(context);
    final double screenHeight = MediaQuery.sizeOf(context).height;

    return Stack(
      clipBehavior: .none,
      children: [
        // or white shows on pull down
        Positioned(
          top: -screenHeight,
          left: 0,
          right: 0,
          // one pixel over, or thin line shows
          height: screenHeight + 1,
          child: ColoredBox(color: cs.primaryContainer),
        ),
        GestureDetector(
          behavior: .opaque,
          // see all button is already there for screen readers
          excludeFromSemantics: true,
          onTap: () {
            _openTopCharts(context);
          },
          child: Container(
            // goes under app bar
            padding: .fromLTRB(
              24,
              MediaQuery.paddingOf(context).top + 8,
              24,
              24,
            ),
            decoration: BoxDecoration(
              color: cs.primaryContainer,
              borderRadius: const .vertical(
                bottom: .circular(52),
              ),
            ),
            child: Column(
              crossAxisAlignment: .stretch,
              children: [
                const ExploreRegionTitle(),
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
        ),
      ],
    );
  }
}
