import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingHeader extends StatelessWidget {
  const OnboardingHeader({super.key, required this.onImport});

  final VoidCallback onImport;

  @override
  Widget build(BuildContext context) {
    return Container(
      color: exploreTopCharts.scheme(context).primaryContainer,
      padding: .fromLTRB(24, TopPadding.of(context) + 24, 16, 24),
      child: Row(
        children: [
          const Expanded(
            child: ExploreRegionTitle(label: 'Pick from top charts in'),
          ),
          12.gap,
          OnboardingImportButton(onTap: onImport),
        ],
      ),
    );
  }
}
