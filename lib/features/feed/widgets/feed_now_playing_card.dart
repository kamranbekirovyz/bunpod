import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:motor/motor.dart';

class FeedNowPlayingCard extends StatelessWidget {
  const FeedNowPlayingCard({super.key, required this.episode});

  final Episode episode;

  static const double height = 64;

  void _openPlayer(BuildContext context) {
    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          return PlayerPage(episode: episode);
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = episode.scheme(context);

    return GestureDetector(
      onTap: () => _openPlayer(context),
      behavior: .translucent,
      child: Container(
        height: height,
        decoration: BoxDecoration(
          color: cs.primary,
          borderRadius: .circular(height / 2),
        ),
        child: _Content(episode: episode, scheme: cs),
      ),
    );
  }
}

class _Content extends StatelessWidget {
  const _Content({required this.episode, required this.scheme});

  final Episode episode;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .fromLTRB(12, 8, 8, 8),
      child: Row(
        children: [
          _Cover(imageUrl: episode.cover, scheme: scheme),
          12.gap,
          Expanded(
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .start,
              children: [
                Text(
                  episode.title ?? '',
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: tt.titleSmall?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: .w700,
                  ),
                ),
                _TimeLeft(episode: episode, scheme: scheme),
              ],
            ),
          ),
          8.gap,
          _PlayButton(episode: episode, scheme: scheme),
        ],
      ),
    );
  }
}

class _TimeLeft extends StatelessWidget {
  const _TimeLeft({required this.episode, required this.scheme});

  final Episode episode;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return Text(
      episode.played
          ? context.l10n.commonPlayed
          : context.l10n.durationLeft(
              episode.remaining.remainingLabel(context.l10n),
            ),
      style: tt.labelMedium?.copyWith(
        color: scheme.onPrimary.withValues(alpha: 0.8),
        fontWeight: FontWeight.w600,
      ),
    );
  }
}

class _PlayButton extends StatelessWidget {
  const _PlayButton({
    required this.episode,
    required this.scheme,
  });

  final Episode episode;
  final ColorScheme scheme;

  static const double _size = 48;

  @override
  Widget build(BuildContext context) {
    final PlayerCubit player = locator<PlayerCubit>();

    return BlocSelector<PlayerCubit, Playback, (bool, bool, bool)>(
      bloc: player,
      selector: (playback) {
        final bool current = playback.episode?.id == episode.id;

        return (
          current,
          current && playback.playing,
          current && playback.loading,
        );
      },
      builder: (context, state) {
        final (bool current, bool playing, bool loading) = state;

        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: playing ? 1.0 : 0.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, t, child) {
            return ClipPath(
              clipper: ShapeBorderClipper(
                shape: _paused.lerpTo(_playing, t.clamp(0.0, 1.0))!,
              ),
              child: child,
            );
          },
          child: Material(
            color: scheme.onPrimary,
            child: InkWell(
              onTap: () {
                if (playing) {
                  HapticsHelper.light();
                  player.toggle();
                  return;
                }

                HapticsHelper.medium();
                current ? player.toggle() : player.play(episode);
              },
              child: SizedBox(
                width: _size,
                height: _size,
                child: Stack(
                  alignment: .center,
                  children: [
                    AnimatedOpacity(
                      opacity: loading ? 1 : 0,
                      duration: const Duration(milliseconds: 200),
                      child: LoadingIndicator(
                        activeIndicatorColor: scheme.primary,
                      ),
                    ),
                    AnimatedOpacity(
                      opacity: loading ? 0 : 1,
                      duration: const Duration(milliseconds: 200),
                      child: Icon(
                        playing
                            ? Icons.pause_rounded
                            : Icons.play_arrow_rounded,
                        color: scheme.primary,
                        size: _size / 2,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }
}

final MaterialShapeBorder _paused = MaterialShapeBorder(
  shape: MaterialShapes.cookie7Sided,
);
final MaterialShapeBorder _playing = MaterialShapeBorder(
  shape: MaterialShapes.sunny,
);

class _Cover extends StatelessWidget {
  const _Cover({
    required this.imageUrl,
    required this.scheme,
  });

  final String imageUrl;
  final ColorScheme scheme;

  static const double _size = 40;

  @override
  Widget build(BuildContext context) {
    return ClipPath(
      clipper: ShapeBorderClipper(
        shape: MaterialShapeBorder(shape: ShapeValues.coverFocused),
      ),
      child: SizedBox(
        width: _size,
        height: _size,
        child: SmoothImage(
          url: imageUrl,
          placeholderColor: scheme.primaryContainer,
          placeholderChild: Icon(
            Icons.podcasts_rounded,
            color: scheme.onPrimaryContainer,
          ),
          errorChild: Icon(
            Icons.podcasts_rounded,
            color: scheme.onPrimaryContainer,
          ),
        ),
      ),
    );
  }
}
