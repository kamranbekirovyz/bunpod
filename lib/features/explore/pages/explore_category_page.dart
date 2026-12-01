import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class ExploreCategoryPage extends StatefulWidget {
  const ExploreCategoryPage({super.key, required this.category});

  final Category category;

  @override
  State<ExploreCategoryPage> createState() => _ExploreCategoryPageState();
}

class _ExploreCategoryPageState extends State<ExploreCategoryPage> {
  final Region _region = locator<RegionsCubit>().selected;

  late final ExploreChartCubit _chartCubit;

  late final List<ChannelPreview> _preview =
      locator<ExploreCoversCubit>().state[(
        region: _region.code,
        categoryId: widget.category.id,
      )] ??
      const [];

  @override
  void initState() {
    super.initState();
    _chartCubit = ExploreChartCubit();
    _load();
  }

  @override
  void dispose() {
    _chartCubit.close();
    super.dispose();
  }

  void _load() {
    _chartCubit.load(
      region: _region.code,
      categoryId: widget.category.id,
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.category.scheme(context);

    return Theme(
      data: Theme.of(context).copyWith(colorScheme: cs),
      child: Scaffold(
        backgroundColor: cs.surface,
        body: CustomScrollView(
          slivers: [
            ExploreCategoryHeader(category: widget.category),
            SliverPadding(
              padding: .fromLTRB(16, 16, 16, 24 + BottomPadding.of(context)),
              sliver:
                  BlocBuilder<
                    ExploreChartCubit,
                    ViewState<List<ChannelPreview>>
                  >(
                    bloc: _chartCubit,
                    builder: (context, chart) {
                      return ExploreChart(
                        chart: chart,
                        preview: _preview,
                        onRetry: _load,
                      );
                    },
                  ),
            ),
          ],
        ),
      ),
    );
  }
}
