import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerTranscriptTile extends StatelessWidget {
  const PlayerTranscriptTile({
    super.key,
    required this.line,
    required this.index,
    required this.current,
    required this.playing,
    required this.image,
    required this.named,
    required this.voice,
    required this.scheme,
    required this.onTap,
  });

  final TranscriptLine line;
  final int index;

  // index of the paragraph being spoken
  final ValueListenable<int> current;

  final ValueListenable<bool> playing;

  // the speaker's photo, when the episode lists them
  final String? image;

  // first paragraph of this speaker's turn
  final bool named;

  // which speaker of the episode, for their colour
  final int voice;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String? speaker = line.speaker;
    final Color accent = switch (voice % 3) {
      1 => scheme.tertiary,
      2 => scheme.secondary,
      _ => scheme.primary,
    };

    return ListenableBuilder(
      listenable: Listenable.merge([current, playing]),
      builder: (context, _) {
        final int spoken = current.value;
        final bool now = index == spoken;
        final bool talking = playing.value && now;
        final bool passed = index < spoken;

        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: now ? 1.0 : 0.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, progress, _) {
            final double t = progress.clamp(0.0, 1.0);

            return Padding(
              padding: .only(top: named ? 12 : 0),
              child: Material(
                color: Color.lerp(
                  scheme.surface.withValues(alpha: 0),
                  scheme.surface,
                  t,
                ),
                clipBehavior: .antiAlias,
                shape: RoundedSuperellipseBorder(
                  borderRadius: .circular(lerpDouble(12, 24, t)!),
                ),
                child: InkWell(
                  onTap: onTap,
                  child: Padding(
                    padding: const .symmetric(horizontal: 16, vertical: 10),
                    child: Column(
                      crossAxisAlignment: .stretch,
                      spacing: 4,
                      children: [
                        Row(
                          spacing: 8,
                          children: [
                            if (speaker != null)
                              PlayerSpeakerAvatar(
                                name: speaker,
                                image: image,
                                talking: talking,
                                size: 36,
                                accent: accent,
                                scheme: scheme,
                              ),
                            if (speaker != null)
                              Flexible(
                                child: Text(
                                  speaker,
                                  maxLines: 1,
                                  overflow: .ellipsis,
                                  style: tt.labelLarge?.copyWith(
                                    color: accent,
                                    fontWeight: .w700,
                                  ),
                                ),
                              ),
                            Text(
                              line.start.clockLabel,
                              style: tt.labelMedium?.copyWith(
                                color: scheme.onSurfaceVariant,
                                fontFeatures: const [
                                  FontFeature.tabularFigures(),
                                ],
                              ),
                            ),
                          ],
                        ),
                        // same weight always, so the lines never re-wrap
                        Text(
                          line.text,
                          style: tt.bodyLarge?.copyWith(
                            color: Color.lerp(
                              passed
                                  ? scheme.onSurfaceVariant
                                  : scheme.onSurface,
                              scheme.onSurface,
                              t,
                            ),
                            height: 1.5,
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
      },
    );
  }
}
