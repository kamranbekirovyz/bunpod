import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreChart extends StatelessWidget {
  const ExploreChart({
    super.key,
    required this.chart,
    required this.onRetry,
    this.preview = const [],
    this.tileBuilder,
  });

  final ViewState<List<ChannelPreview>> chart;
  final VoidCallback onRetry;
  final List<ChannelPreview> preview;
  final ExploreTileBuilder? tileBuilder;

  @override
  Widget build(BuildContext context) {
    if (chart.isFailed) {
      return SliverMainAxisGroup(
        slivers: [
          ExploreChartList(
            shows: preview,
            tileBuilder: tileBuilder,
          ),
          SliverToBoxAdapter(
            child: ExploreMessage(
              icon: Icons.cloud_off_rounded,
              message: "Couldn't load these shows.",
              onRetry: onRetry,
            ),
          ),
        ],
      );
    }

    if (chart.data?.isEmpty ?? false) {
      return const SliverToBoxAdapter(
        child: ExploreMessage(
          icon: Icons.podcasts_rounded,
          message: 'No shows here in this region yet.',
        ),
      );
    }

    return ExploreChartList(
      shows: chart.data,
      preview: preview,
      tileBuilder: tileBuilder,
    );
  }
}
