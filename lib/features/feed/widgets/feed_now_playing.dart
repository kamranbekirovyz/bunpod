import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class FeedNowPlaying extends StatelessWidget {
  const FeedNowPlaying({
    super.key,
    required this.suggested,
  });

  final Episode? suggested;

  @override
  Widget build(BuildContext context) {
    return BlocSelector<PlayerCubit, Playback, Episode?>(
      bloc: locator<PlayerCubit>(),
      selector: (playback) => playback.episode,
      builder: (context, playing) {
        final Episode? shown = playing ?? suggested;

        if (shown == null) {
          final bool loading = locator<FeedCubit>().state[null] == null;

          if (!loading) return const SizedBox.shrink();

          return const ShimmerScope(
            child: ShimmerPlaceholder(
              width: double.infinity,
              height: FeedNowPlayingCard.height,
            ),
          );
        }

        return EpisodeProgressBuilder(
          episode: shown,
          builder: (context, episode) {
            return FeedNowPlayingCard(
              episode: episode,
            );
          },
        );
      },
    );
  }
}
