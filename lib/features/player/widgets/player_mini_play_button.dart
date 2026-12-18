import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:material_ui/material_ui.dart';

class PlayerMiniPlayButton extends StatelessWidget {
  const PlayerMiniPlayButton({
    super.key,
    required this.episode,
    required this.current,
    required this.playing,
    required this.loading,
    required this.shape,
    required this.scheme,
  });

  final Episode episode;
  final bool current;
  final bool playing;
  final bool loading;

  // 0 squarish, 1 round
  final double shape;
  final ColorScheme scheme;

  static const double size = 48;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: scheme.onPrimary,
      clipBehavior: .antiAlias,
      shape: RoundedSuperellipseBorder(
        borderRadius: .circular(lerpDouble(14, size / 2, shape)!),
      ),
      child: InkWell(
        onTap: () {
          final PlayerCubit player = locator<PlayerCubit>();

          if (playing) {
            HapticsHelper.light();
            player.toggle();

            return;
          }

          HapticsHelper.medium();
          current ? player.toggle() : player.play(episode);
        },
        child: SizedBox.square(
          dimension: size,
          child: Stack(
            alignment: .center,
            children: [
              AnimatedOpacity(
                opacity: loading ? 1 : 0,
                duration: const Duration(milliseconds: 200),
                child: LoadingIndicator(
                  activeIndicatorColor: scheme.primary,
                  containerColor: Colors.transparent,
                  semanticsLabel: context.l10n.commonLoading,
                ),
              ),
              AnimatedOpacity(
                opacity: loading ? 0 : 1,
                duration: const Duration(milliseconds: 200),
                child: Icon(
                  playing ? Icons.pause_rounded : Icons.play_arrow_rounded,
                  color: scheme.primary,
                  size: 28,
                  semanticLabel: playing
                      ? context.l10n.playerPause
                      : context.l10n.playerPlay,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
