import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

// The player, small, while the sheet covers the real one.
class PlayerMiniBar extends StatelessWidget {
  const PlayerMiniBar({
    super.key,
    required this.episode,
    required this.scheme,
    required this.onTap,
  });

  final Episode episode;
  final ColorScheme scheme;
  final VoidCallback onTap;

  static const double height = 64;

  // room a list leaves so its end is not under the bar
  static const double reserved = height + 16;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    return BlocBuilder<PlayerCubit, Playback>(
      bloc: locator<PlayerCubit>(),
      builder: (context, playback) {
        final bool current = playback.episode?.id == episode.id;
        final bool playing = current && playback.playing;

        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: playing ? 1.0 : 0.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, progress, _) {
            final double t = progress.clamp(0.0, 1.0);

            return Material(
              color: scheme.primary,
              elevation: 6,
              clipBehavior: .antiAlias,
              // squarish paused, a pill playing
              shape: RoundedSuperellipseBorder(
                borderRadius: .circular(lerpDouble(20, height / 2, t)!),
              ),
              child: InkWell(
                onTap: onTap,
                child: SizedBox(
                  height: height,
                  child: Padding(
                    padding: const .symmetric(horizontal: 8),
                    child: Row(
                      spacing: 12,
                      children: [
                        ClipRSuperellipse(
                          borderRadius: .circular(lerpDouble(14, 24, t)!),
                          child: SmoothImage(
                            url: episode.image ?? episode.cover,
                            width: 48,
                            height: 48,
                            placeholderColor: scheme.primaryContainer,
                            errorChild: Icon(
                              Icons.podcasts_rounded,
                              color: scheme.onPrimaryContainer,
                            ),
                          ),
                        ),
                        Expanded(
                          child: EpisodeProgressBuilder(
                            episode: episode,
                            builder: (context, episode) {
                              return Column(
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
                                  Text(
                                    episode.played
                                        ? context.l10n.commonPlayed
                                        : context.l10n.durationLeft(
                                            episode.remaining.remainingLabel(
                                              context.l10n,
                                            ),
                                          ),
                                    maxLines: 1,
                                    style: tt.labelMedium?.copyWith(
                                      color: scheme.onPrimary.withValues(
                                        alpha: 0.8,
                                      ),
                                      fontWeight: .w600,
                                    ),
                                  ),
                                ],
                              );
                            },
                          ),
                        ),
                        PlayerMiniPlayButton(
                          episode: episode,
                          current: current,
                          playing: playing,
                          loading: current && playback.loading,
                          shape: t,
                          scheme: scheme,
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            );
          },
        );
      },
    );
  }
}
