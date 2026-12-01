import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreBrowse extends StatelessWidget {
  const ExploreBrowse({super.key});

  static const SliverGridDelegate _gridDelegate =
      SliverGridDelegateWithMaxCrossAxisExtent(
        maxCrossAxisExtent: 240,
        mainAxisExtent: 160,
        mainAxisSpacing: 12,
        crossAxisSpacing: 12,
      );

  @override
  Widget build(BuildContext context) {
    return CustomScrollView(
      slivers: [
        const SliverToBoxAdapter(
          child: ExploreHeader(),
        ),
        SliverPadding(
          padding: .fromLTRB(16, 16, 16, 24 + BottomPadding.of(context)),
          sliver: SliverGrid.builder(
            gridDelegate: _gridDelegate,
            itemCount: exploreCategories.length,
            itemBuilder: (context, index) {
              return ExploreCategoryTile(
                category: exploreCategories[index],
              );
            },
          ),
        ),
      ],
    );
  }
}
