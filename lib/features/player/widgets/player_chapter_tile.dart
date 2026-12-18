import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerChapterTile extends StatelessWidget {
  const PlayerChapterTile({
    super.key,
    required this.chapter,
    required this.current,
    required this.passed,
    required this.scheme,
    required this.onTap,
  });

  final Chapter chapter;
  final bool current;
  final bool passed;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final Color resting = passed ? scheme.onSurfaceVariant : scheme.onSurface;

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialFast(),
      value: current ? 1.0 : 0.0,
      builder: (context, progress, _) {
        final double t = progress.clamp(0.0, 1.0);
        final Color foreground = Color.lerp(
          resting,
          scheme.onSurface,
          t,
        )!;

        return Material(
          color: Color.lerp(
            scheme.surface.withValues(alpha: 0),
            scheme.surface,
            t,
          ),
          clipBehavior: .antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: .circular(lerpDouble(12, 24, t)!),
          ),
          child: InkWell(
            onTap: onTap,
            child: ConstrainedBox(
              constraints: const BoxConstraints(
                minHeight: 48,
              ),
              child: Padding(
                padding: const .symmetric(horizontal: 16, vertical: 10),
                child: Row(
                  spacing: 12,
                  children: [
                    SizedBox(
                      width: 52,
                      child: Text(
                        Duration(seconds: chapter.start ?? 0).clockLabel,
                        style: tt.labelLarge?.copyWith(
                          // only the time takes the accent
                          color: Color.lerp(foreground, scheme.primary, t),
                          fontWeight: current ? .w700 : null,
                          fontFeatures: const [
                            .tabularFigures(),
                          ],
                        ),
                      ),
                    ),
                    Expanded(
                      child: Text(
                        chapter.title ?? context.l10n.commonUntitled,
                        style: tt.bodyLarge?.copyWith(
                          color: foreground,
                          fontWeight: current ? .w700 : .w500,
                        ),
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
