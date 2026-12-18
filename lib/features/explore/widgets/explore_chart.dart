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
              message: context.l10n.exploreChartFailed,
              onRetry: onRetry,
            ),
          ),
        ],
      );
    }

    if (chart.data?.isEmpty ?? false) {
      return SliverToBoxAdapter(
        child: ExploreMessage(
          icon: Icons.podcasts_rounded,
          message: context.l10n.exploreChartEmpty,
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
