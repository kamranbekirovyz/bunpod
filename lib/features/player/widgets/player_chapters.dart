import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class PlayerChapters extends StatelessWidget {
  const PlayerChapters({
    super.key,
    required this.episode,
    required this.cubit,
    required this.scheme,
  });

  final Episode episode;
  final ChaptersCubit cubit;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<ChaptersCubit, ViewState<List<Chapter>>>(
      bloc: cubit,
      builder: (context, state) {
        if (state is ViewFailed) {
          return PlayerSheetMessage(
            text: context.l10n.playerChaptersFailed,
            scheme: scheme,
            action: context.l10n.commonTryAgain,
            onAction: () {
              cubit.load(episode);
            },
          );
        }

        final List<Chapter>? chapters = state.data;

        if (chapters == null) {
          return Align(
            alignment: .topCenter,
            child: Padding(
              padding: const .only(top: 48),
              child: LoadingIndicator(
                activeIndicatorColor: scheme.primary,
                containerColor: Colors.transparent,
                semanticsLabel: context.l10n.playerChaptersLoading,
              ),
            ),
          );
        }

        if (chapters.isEmpty) {
          return PlayerSheetMessage(
            text: context.l10n.playerChaptersEmpty,
            scheme: scheme,
          );
        }

        return EpisodeProgressBuilder(
          episode: episode,
          builder: (context, episode) {
            final int listened = episode.listened.inSeconds;

            // last one that already started
            final int current = chapters.lastIndexWhere((chapter) {
              return (chapter.start ?? 0) <= listened;
            });

            return ListView.separated(
              padding: .fromLTRB(
                8,
                8,
                8,
                BottomPadding.of(context) + PlayerMiniBar.reserved + 16,
              ),
              itemCount: chapters.length,
              separatorBuilder: (context, index) {
                return const SizedBox(height: 2);
              },
              itemBuilder: (context, index) {
                final Chapter chapter = chapters[index];

                return PlayerChapterTile(
                  chapter: chapter,
                  current: index == current,
                  passed: index < current,
                  scheme: scheme,
                  onTap: () async {
                    HapticsHelper.light();

                    await locator<PlayerCubit>().seekEpisode(
                      episode,
                      Duration(
                        seconds: chapter.start ?? 0,
                      ),
                    );

                    await locator<PlayerCubit>().play(episode);
                  },
                );
              },
            );
          },
        );
      },
    );
  }
}
