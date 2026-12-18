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
            text: context.l10n.playerTranscriptFailed,
            scheme: scheme,
            action: context.l10n.commonTryAgain,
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
              semanticsLabel: context.l10n.playerTranscriptLoading,
            ),
          );
        }

        if (lines.isEmpty) {
          return PlayerSheetMessage(
            text: context.l10n.playerTranscriptEmpty,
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
