import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

class PlayerSheetTab extends StatelessWidget {
  const PlayerSheetTab({
    super.key,
    required this.section,
    required this.selected,
    required this.progress,
    required this.photos,
    required this.open,
    required this.scheme,
    required this.onTap,
  });

  final PlayerSection section;
  final bool selected;

  // 0 when narrow, 1 when it is the selected one, the spring may overshoot
  final double progress;

  // people's photos, shown in place of the people icon when there are any
  final List<String> photos;
  final ValueListenable<bool> open;
  final ColorScheme scheme;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final double t = progress.clamp(0.0, 1.0);
    final Color foreground = Color.lerp(
      scheme.onSurface,
      scheme.onPrimary,
      t,
    )!;

    final Color background = Color.lerp(scheme.surface, scheme.primary, t)!;

    return Tooltip(
      message: section.label(context.l10n),
      child: Material(
        color: background,
        clipBehavior: .antiAlias,
        shape: RoundedRectangleBorder(
          borderRadius: .circular(lerpDouble(10, 22, t)!),
        ),
        child: InkWell(
          onTap: onTap,
          child: Row(
            mainAxisAlignment: .center,
            children: [
              if (section == .people && photos.isNotEmpty)
                // shrinks instead of overflowing while the tab bounces
                Flexible(
                  child: FittedBox(
                    fit: .scaleDown,
                    child: PlayerPeopleStack(
                      images: photos,
                      open: open,
                      wide: selected,
                      ring: background,
                      scheme: scheme,
                    ),
                  ),
                )
              else
                Icon(
                  switch (section) {
                    .chapters => Icons.format_list_bulleted_rounded,
                    .notes => Icons.notes_rounded,
                    .people => Icons.group_outlined,
                    .transcript => Icons.chat_bubble_outline_rounded,
                  },
                  size: 20,
                  color: foreground,
                ),
              if (selected)
                Flexible(
                  child: Padding(
                    padding: const .only(left: 8),
                    child: Text(
                      section.label(context.l10n),
                      maxLines: 1,
                      softWrap: false,
                      overflow: .fade,
                      style: Theme.of(context).textTheme.labelLarge?.copyWith(
                        color: foreground,
                        fontWeight: .w700,
                      ),
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
