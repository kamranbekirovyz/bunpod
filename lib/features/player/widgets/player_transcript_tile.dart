import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerTranscriptTile extends StatelessWidget {
  const PlayerTranscriptTile({
    super.key,
    required this.line,
    required this.named,
    required this.current,
    required this.passed,
    required this.scheme,
    required this.onTap,
  });

  final TranscriptLine line;

  // first paragraph of this speaker's turn
  final bool named;
  final bool current;
  final bool passed;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String? speaker = line.speaker;

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialFast(),
      value: current ? 1.0 : 0.0,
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
            shape: RoundedRectangleBorder(
              borderRadius: .circular(lerpDouble(12, 20, t)!),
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
                        if (named && speaker != null)
                          Flexible(
                            child: Text(
                              speaker,
                              maxLines: 1,
                              overflow: .ellipsis,
                              style: tt.labelLarge?.copyWith(
                                color: scheme.primary,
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
                    Text(
                      line.text,
                      style: tt.bodyLarge?.copyWith(
                        color: passed
                            ? scheme.onSurfaceVariant
                            : scheme.onSurface,
                        fontWeight: current ? .w600 : .w400,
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
  }
}
