import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ExploreCoverFan extends StatelessWidget {
  const ExploreCoverFan({
    super.key,
    required this.category,
    this.animated = true,
  });

  final Category category;
  final bool animated;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<RegionsCubit, List<Region>>(
      bloc: locator<RegionsCubit>(),
      builder: (context, _) {
        final Region region = locator<RegionsCubit>().selected;

        return ExploreCoverFanLoader(
          // start over on new region
          key: ValueKey<String>(region.code),
          category: category,
          region: region,
          animated: animated,
        );
      },
    );
  }
}
