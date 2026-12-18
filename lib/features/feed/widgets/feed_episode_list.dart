import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class FeedEpisodeList extends StatelessWidget {
  const FeedEpisodeList({
    super.key,
    required this.feed,
    required this.controller,
    required this.topPadding,
    required this.coverSource,
  });

  final Feed? feed;
  final ScrollController controller;

  final double topPadding;
  final EpisodeCoverSource coverSource;

  @override
  Widget build(BuildContext context) {
    final Feed? feed = this.feed;

    return CustomScrollView(
      controller: controller,
      slivers: [
        SliverToBoxAdapter(
          child: SizedBox(height: topPadding),
        ),
        if (feed == null)
          const FeedSkeleton()
        else ...[
          for (final (int i, FeedDateGroup group) in feed.groups.indexed)
            FeedDateGroupSliver(
              key: ValueKey<String>(group.bucket),
              group: group,
              arrivals: feed.arrivals,
              coverSource: coverSource,
              first: i == 0,
            ),
          SliverToBoxAdapter(
            child: 112.gap,
          ),
        ],
      ],
    );
  }
}
