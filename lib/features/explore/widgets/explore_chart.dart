import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreChart extends StatelessWidget {
  const ExploreChart({
    super.key,
    required this.chart,
    required this.preview,
    required this.onRetry,
  });

  final ViewState<List<ChannelPreview>> chart;
  final List<ChannelPreview> preview;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    if (chart.isFailed) {
      return SliverMainAxisGroup(
        slivers: [
          ExploreChartList(shows: preview),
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
    );
  }
}
