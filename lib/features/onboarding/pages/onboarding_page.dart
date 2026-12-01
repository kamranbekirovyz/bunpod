import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OnboardingPage extends StatefulWidget {
  const OnboardingPage({super.key});

  static Future<bool?> show(BuildContext context) {
    return Navigator.of(context).push(
      const OnboardingPage().asAdaptiveSheetRoute<bool>(
        dismissible: false,
      ),
    );
  }

  @override
  State<OnboardingPage> createState() => _OnboardingPageState();
}

class _OnboardingPageState extends State<OnboardingPage> {
  late final ExploreChartCubit _chartCubit;
  late final FollowPicksCubit _followPicksCubit;

  String? _region;

  @override
  void initState() {
    super.initState();
    _chartCubit = ExploreChartCubit();
    _followPicksCubit = FollowPicksCubit();
    _load();
  }

  @override
  void dispose() {
    _chartCubit.close();
    _followPicksCubit.close();
    super.dispose();
  }

  void _load() {
    _region = locator<RegionsCubit>().selected.code;
    _chartCubit.load(region: _region!);
  }

  void _onRegionsChanged() {
    // also called while typing in region search
    if (_region != locator<RegionsCubit>().selected.code) _load();
  }

  Future<void> _import() async {
    await Navigator.of(context).push(
      const OpmlImportPage().asAdaptiveSheetRoute<void>(),
    );
    await locator<SubscriptionsCubit>().load();

    final bool followsAny =
        locator<SubscriptionsCubit>().state?.isNotEmpty ?? false;

    if (followsAny && mounted) Navigator.of(context).pop(true);
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocListener(
      listeners: [
        BlocListener<FollowPicksCubit, bool?>(
          bloc: _followPicksCubit,
          listener: (context, followed) {
            if (followed == true) {
              HapticsHelper.success();
              Navigator.of(context).pop(true);
            }
          },
        ),
        BlocListener<RegionsCubit, List<Region>>(
          bloc: locator<RegionsCubit>(),
          listener: (context, _) {
            _onRegionsChanged();
          },
        ),
      ],
      child: Scaffold(
        body: Column(
          children: [
            OnboardingHeader(onImport: _import),
            Expanded(
              child: Stack(
                children: [
                  ProgressiveFade(
                    edge: .bottomCenter,
                    inset: BottomPadding.of(context),
                    height: 96,
                    child: CustomScrollView(
                      slivers: [
                        SliverPadding(
                          padding: const .fromLTRB(16, 16, 16, 0),
                          sliver:
                              BlocBuilder<
                                ExploreChartCubit,
                                ViewState<List<ChannelPreview>>
                              >(
                                bloc: _chartCubit,
                                builder: (context, chart) {
                                  return ExploreChart(
                                    chart: chart,
                                    onRetry: _load,
                                    tileBuilder: (show, rank, borderRadius) {
                                      return OnboardingPickTile(
                                        show: show,
                                        rank: rank,
                                        borderRadius: borderRadius,
                                        followPicksCubit: _followPicksCubit,
                                      );
                                    },
                                  );
                                },
                              ),
                        ),
                        // Clearance so the last row scrolls out from under the CTA.
                        SliverToBoxAdapter(
                          child: SizedBox(
                            height: 120 + BottomPadding.of(context),
                          ),
                        ),
                      ],
                    ),
                  ),
                  OnboardingFollowButton(
                    followPicksCubit: _followPicksCubit,
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
