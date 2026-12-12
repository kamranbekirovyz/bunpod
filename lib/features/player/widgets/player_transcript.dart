import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class PlayerTranscript extends StatelessWidget {
  const PlayerTranscript({
    super.key,
    required this.episode,
    required this.cubit,
    required this.scheme,
  });

  final Episode episode;
  final TranscriptCubit cubit;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<TranscriptCubit, ViewState<List<TranscriptLine>>>(
      bloc: cubit,
      builder: (context, state) {
        if (state is ViewFailed) {
          return PlayerSheetMessage(
            text: 'Could not load the transcript',
            scheme: scheme,
            action: 'Try again',
            onAction: () {
              cubit.load(episode);
            },
          );
        }

        final List<TranscriptLine>? lines = state.data;

        if (lines == null) {
          return Center(
            child: LoadingIndicator(
              activeIndicatorColor: scheme.primary,
              containerColor: Colors.transparent,
              semanticsLabel: 'Loading transcript',
            ),
          );
        }

        if (lines.isEmpty) {
          return PlayerSheetMessage(
            text: 'This episode has no transcript',
            scheme: scheme,
          );
        }

        return EpisodeProgressBuilder(
          episode: episode,
          builder: (context, episode) {
            final Duration listened = episode.listened;

            // last one that already started
            final int current = lines.lastIndexWhere((line) {
              return line.start <= listened;
            });

            return MediaQuery.removePadding(
              context: context,
              removeTop: true,
              child: ScrollConfiguration(
                // paragraphs differ in height, the bar would jump around
                behavior: ScrollConfiguration.of(context).copyWith(
                  scrollbars: false,
                ),
                child: ListView.builder(
                  padding: .fromLTRB(
                    8,
                    0,
                    8,
                    BottomPadding.of(context) + PlayerMiniBar.reserved + 16,
                  ),
                  itemCount: lines.length,
                  itemBuilder: (context, index) {
                    final TranscriptLine line = lines[index];

                    return PlayerTranscriptTile(
                      line: line,
                      named:
                          index == 0 ||
                          lines[index - 1].speaker != line.speaker,
                      current: index == current,
                      passed: index < current,
                      scheme: scheme,
                      onTap: () async {
                        HapticsHelper.light();

                        final PlayerCubit player = locator<PlayerCubit>();

                        await player.seekEpisode(episode, line.start);
                        await player.play(episode);
                      },
                    );
                  },
                ),
              ),
            );
          },
        );
      },
    );
  }
}
