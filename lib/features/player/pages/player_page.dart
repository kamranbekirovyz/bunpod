import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PlayerPage extends StatefulWidget {
  const PlayerPage({
    super.key,
    required this.episode,
    this.fromChannel = false,
  });

  final Episode episode;

  /// Whether the player was opened from this episode's channel page. When true,
  /// tapping the channel name pops back instead of pushing a duplicate page.
  final bool fromChannel;

  @override
  State<PlayerPage> createState() => _PlayerPageState();
}

class _PlayerPageState extends State<PlayerPage> {
  late final ChaptersCubit _chaptersCubit;
  late final TranscriptCubit _transcriptCubit;

  @override
  void initState() {
    super.initState();
    _chaptersCubit = ChaptersCubit()..load(widget.episode);
    _transcriptCubit = TranscriptCubit();
  }

  @override
  void dispose() {
    _chaptersCubit.close();
    _transcriptCubit.close();
    super.dispose();
  }

  void _openChannel() {
    if (widget.fromChannel) {
      Navigator.of(context).pop();
      return;
    }
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          return ChannelPage(
            id: widget.episode.channelId,
            channel: widget.episode.channel,
            preview: ChannelPreview.fromChannel(widget.episode.channel),
          );
        },
      ),
    );
  }

  void _openFavorites() {
    HapticsHelper.medium();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          return const FavoritesPage();
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final Episode episode = widget.episode;
    final ColorScheme cs = episode.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return PlayerSheet(
      episode: episode,
      chapters: _chaptersCubit,
      transcript: _transcriptCubit,
      scheme: cs,
      child: Scaffold(
        backgroundColor: cs.surface,
        appBar: AppBar(
          backgroundColor: cs.surface,
          leading: const StyledBackButton(),
        ),
        body: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              16.gap,
              GestureDetector(
                onTap: _openChannel,
                behavior: HitTestBehavior.opaque,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Flexible(
                      child: Text(
                        (episode.channel?.title ?? '').toUpperCase(),
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: tt.labelMedium?.copyWith(
                          color: cs.onSurfaceVariant,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                    ),
                    4.gap,
                    Icon(
                      Icons.chevron_right_rounded,
                      size: 18,
                      color: cs.onSurfaceVariant,
                    ),
                  ],
                ),
              ),
              12.gap,
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.only(right: 56),
                  child: PlayerTitle(
                    episode: episode,
                    scheme: cs,
                  ),
                ),
              ),
              24.gap,
              EpisodeProgressBuilder(
                episode: episode,
                builder: (context, episode) {
                  return PlayerProgress(
                    episode: episode,
                    scheme: cs,
                  );
                },
              ),
              8.gap,
              BlocBuilder<PlayerCubit, Playback>(
                bloc: locator<PlayerCubit>(),
                builder: (context, playback) {
                  final PlayerCubit player = locator<PlayerCubit>();
                  final FavoritesCubit favorites = locator<FavoritesCubit>();
                  final bool current = playback.episode?.id == episode.id;

                  return BlocBuilder<FavoritesCubit, List<Episode>?>(
                    bloc: favorites,
                    builder: (context, _) {
                      return PlayerControls(
                        scheme: cs,
                        playing: current && playback.playing,
                        loading: current && playback.loading,
                        fav: favorites.contains(episode),
                        onPlayPause: () {
                          if (current && playback.playing) {
                            HapticsHelper.light();
                            player.toggle();
                            return;
                          }

                          HapticsHelper.medium();
                          current ? player.toggle() : player.play(episode);
                        },
                        onRewind: () {
                          if (!current) return;

                          HapticsHelper.light();
                          player.rewind();
                        },
                        onFastForward: () {
                          if (!current) return;

                          HapticsHelper.light();
                          player.fastForward();
                        },
                        onFav: () {
                          favorites.contains(episode)
                              ? HapticsHelper.light()
                              : HapticsHelper.success();

                          favorites.toggle(episode);
                        },
                        onFavLongPress: _openFavorites,
                      );
                    },
                  );
                },
              ),
              SizedBox(
                height: PlayerSheet.reservedOf(context),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
