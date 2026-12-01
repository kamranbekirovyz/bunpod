import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingPickTile extends StatelessWidget {
  const OnboardingPickTile({
    super.key,
    required this.show,
    required this.rank,
    required this.borderRadius,
    required this.followPicksCubit,
  });

  final ChannelPreview show;
  final int rank;
  final BorderRadius borderRadius;
  final FollowPicksCubit followPicksCubit;

  void _toggle() {
    final int? appleId = show.appleId;
    if (appleId == null) return;

    followPicksCubit.toggle(appleId);

    final bool first =
        followPicksCubit.picked.contains(appleId) &&
        followPicksCubit.picked.length == 1;

    first ? HapticsHelper.medium() : HapticsHelper.selection();
  }

  @override
  Widget build(BuildContext context) {
    return StreamBuilder<Set<int>>(
      stream: followPicksCubit.picked$,
      initialData: followPicksCubit.picked,
      builder: (context, snapshot) {
        return ExploreChartTile(
          show: show,
          rank: rank,
          borderRadius: borderRadius,
          picked: snapshot.requireData.contains(show.appleId),
          onTap: _toggle,
        );
      },
    );
  }
}
