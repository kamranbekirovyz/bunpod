import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

typedef ExploreTileBuilder = Widget Function(
  ChannelPreview show,
  int rank,
  BorderRadius borderRadius,
);

class ExploreChartList extends StatelessWidget {
  const ExploreChartList({
    super.key,
    required this.shows,
    this.preview = const [],
    this.ranked = true,
    this.tileBuilder,
  });

  final List<ChannelPreview>? shows;
  final List<ChannelPreview> preview;
  final bool ranked;
  final ExploreTileBuilder? tileBuilder;

  static const int _placeholders = 8;
  static const int _staggered = 8;

  @override
  Widget build(BuildContext context) {
    final List<ChannelPreview>? shows = this.shows;
    final bool loading = shows == null;
    final int count = shows?.length ?? _placeholders;
    final List<ChannelPreview> ready = shows ?? preview;

    return ShimmerScope(
      active: loading,
      child: SliverList.separated(
        itemCount: count,
        separatorBuilder: (_, _) {
          return MenuSection.tileGap.gap;
        },
        itemBuilder: (BuildContext context, int index) {
          final ChannelPreview? show = ready.elementAtOrNull(index);
          final BorderRadius radius = MenuSection.radiusFor(index, count);

          return SizedBox(
            height: ExploreChartTile.height,
            child: ShimmerReveal(
              loading: show == null,
              delay: Duration(milliseconds: 40 * (index % _staggered)),
              placeholder: ShimmerPlaceholder(
                width: double.infinity,
                height: ExploreChartTile.height,
                shape: RoundedRectangleBorder(borderRadius: radius),
              ),
              child: show == null
                  ? const SizedBox.shrink()
                  : tileBuilder?.call(show, index + 1, radius) ??
                        ExploreChartTile(
                          show: show,
                          rank: ranked ? index + 1 : null,
                          borderRadius: radius,
                        ),
            ),
          );
        },
      ),
    );
  }
}
