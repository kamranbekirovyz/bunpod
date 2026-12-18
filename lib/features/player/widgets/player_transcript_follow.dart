import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerTranscriptFollow extends StatelessWidget {
  const PlayerTranscriptFollow({
    super.key,
    required this.following,
    required this.scheme,
    required this.onTap,
  });

  final ValueListenable<bool> following;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<bool>(
      valueListenable: following,
      builder: (context, following, child) {
        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: following ? 0.0 : 1.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, progress, child) {
            return IgnorePointer(
              ignoring: following,
              child: Opacity(
                opacity: progress.clamp(0.0, 1.0),
                child: Transform.translate(
                  offset: Offset(0, (1 - progress) * 24),
                  child: Transform.scale(
                    scale: 0.8 + 0.2 * progress,
                    child: child,
                  ),
                ),
              ),
            );
          },
          child: child,
        );
      },
      child: Material(
        color: scheme.primary,
        elevation: 3,
        clipBehavior: .antiAlias,
        shape: const StadiumBorder(),
        child: InkWell(
          onTap: onTap,
          child: Padding(
            padding: const .fromLTRB(16, 0, 20, 0),
            child: SizedBox(
              height: 48,
              child: Row(
                mainAxisSize: .min,
                spacing: 8,
                children: [
                  Icon(
                    Icons.graphic_eq_rounded,
                    size: 20,
                    color: scheme.onPrimary,
                  ),
                  Text(
                    context.l10n.playerBackToNow,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: scheme.onPrimary,
                      fontWeight: .w700,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
