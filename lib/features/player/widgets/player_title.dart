import 'dart:math' as math;

import 'package:material_ui/material_ui.dart';

class PlayerTitle extends StatelessWidget {
  const PlayerTitle({
    super.key,
    required this.title,
    required this.color,
  });

  final String title;
  final Color color;

  static const double _minSize = 18;

  @override
  Widget build(BuildContext context) {
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    final TextStyle style = Theme.of(context).textTheme.headlineLarge!.copyWith(
      color: color,
      fontWeight: FontWeight.w800,
    );

    return LayoutBuilder(
      builder: (context, constraints) {
        final TextPainter painter = TextPainter(
          textDirection: Directionality.of(context),
          textScaler: scaler,
        );

        double size = style.fontSize!;

        // smaller until it fits
        while (true) {
          painter
            ..text = TextSpan(
              text: title,
              style: style.copyWith(fontSize: size),
            )
            ..layout(maxWidth: constraints.maxWidth);

          if (painter.height <= constraints.maxHeight || size <= _minSize) {
            break;
          }

          size--;
        }

        final int lines = constraints.maxHeight ~/ painter.preferredLineHeight;
        painter.dispose();

        return Text(
          title,
          // too long even at smallest
          maxLines: math.max(1, lines),
          overflow: .ellipsis,
          style: style.copyWith(fontSize: size),
        );
      },
    );
  }
}
