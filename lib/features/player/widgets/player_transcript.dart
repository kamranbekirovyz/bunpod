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

        return PlayerTranscriptList(
          episode: episode,
          lines: lines,
          scheme: scheme,
        );
      },
    );
  }
}
