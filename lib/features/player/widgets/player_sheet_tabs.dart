import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class PlayerSheetTabs extends StatelessWidget {
  const PlayerSheetTabs({
    super.key,
    required this.section,
    required this.scheme,
  });

  final ValueNotifier<PlayerSection> section;
  final ColorScheme scheme;

  static const double height = 44;
  static const double _narrow = 48;
  static const double _gap = 4;

  @override
  Widget build(BuildContext context) {
    final int others = PlayerSection.values.length - 1;

    return LayoutBuilder(
      builder: (context, constraints) {
        // the selected tab takes what the narrow ones leave
        final double wide = constraints.maxWidth - (_narrow + _gap) * others;

        return ValueListenableBuilder<PlayerSection>(
          valueListenable: section,
          builder: (context, selected, _) {
            return SizedBox(
              height: height,
              child: Row(
                crossAxisAlignment: .stretch,
                spacing: _gap,
                children: [
                  for (final PlayerSection tab in PlayerSection.values)
                    SingleMotionBuilder(
                      motion:
                          const MaterialSpringMotion.expressiveSpatialFast(),
                      value: tab == selected ? 1.0 : 0.0,
                      builder: (context, progress, _) {
                        final double width =
                            _narrow + (wide - _narrow) * progress;

                        return Expanded(
                          // widths as shares, so a bounce never overflows
                          flex: math.max(1, (width * 10).round()),
                          child: PlayerSheetTab(
                            section: tab,
                            selected: tab == selected,
                            progress: progress,
                            scheme: scheme,
                            onTap: () {
                              if (tab == selected) return;

                              HapticsHelper.selection();
                              section.value = tab;
                            },
                          ),
                        );
                      },
                    ),
                ],
              ),
            );
          },
        );
      },
    );
  }
}
