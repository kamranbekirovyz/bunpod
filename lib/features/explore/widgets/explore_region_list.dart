import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreRegionList extends StatelessWidget {
  const ExploreRegionList({
    super.key,
    required this.regions,
    required this.selected,
    required this.onPick,
  });

  final List<Region> regions;
  final Region selected;
  final ValueChanged<Region> onPick;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      keyboardDismissBehavior: .onDrag,
      padding: .fromLTRB(16, 0, 16, 24 + BottomPadding.of(context)),
      itemCount: regions.length,
      itemBuilder: (context, index) {
        final Region region = regions[index];
        final bool isSelected = region.code == selected.code;
        final BorderRadius borderRadius = MenuSection.radiusFor(
          index,
          regions.length,
        );

        return ExploreRegionTile(
          key: ValueKey<String>(region.code),
          region: region,
          selected: isSelected,
          borderRadius: borderRadius,
          onTap: () {
            onPick(region);
          },
        );
      },
      separatorBuilder: (_, _) {
        return MenuSection.tileGap.gap;
      },
    );
  }
}
