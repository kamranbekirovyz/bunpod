import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ExploreCoverFanLoader extends StatefulWidget {
  const ExploreCoverFanLoader({
    super.key,
    required this.category,
    required this.region,
    required this.animated,
  });

  final Category category;
  final Region region;
  final bool animated;

  @override
  State<ExploreCoverFanLoader> createState() => _ExploreCoverFanLoaderState();
}

class _ExploreCoverFanLoaderState extends State<ExploreCoverFanLoader> {
  late final ExploreChartKey _chart = (
    region: widget.region.code,
    categoryId: widget.category.id,
  );

  late final ValueNotifier<bool> _open = ValueNotifier<bool>(!widget.animated);

  @override
  void initState() {
    super.initState();
    locator<ExploreCoversCubit>().ensure(_chart);

    // wait for page to open
    Future<void>.delayed(kThemeAnimationDuration, () {
      if (mounted) _open.value = true;
    });
  }

  @override
  void dispose() {
    _open.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<
      ExploreCoversCubit,
      Map<ExploreChartKey, List<ChannelPreview>>
    >(
      bloc: locator<ExploreCoversCubit>(),
      builder: (context, covers) {
        final List<ChannelPreview> shows = covers[_chart] ?? [];

        return ValueListenableBuilder<bool>(
          valueListenable: _open,
          builder: (context, open, _) {
            return ExploreCoverStack(
              category: widget.category,
              shows: shows,
              open: open && shows.isNotEmpty,
            );
          },
        );
      },
    );
  }
}
