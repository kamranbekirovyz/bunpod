import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerTitle extends StatelessWidget {
  const PlayerTitle({
    super.key,
    required this.episode,
    required this.scheme,
  });

  final Episode episode;
  final ColorScheme scheme;

  static const double _minSize = 18;
  static const double _minCoverSize = 36;
  static const double _coverScale = 1.25;
  static const int _wordsBefore = 2;

  double _coverSizeOf(double fontSize) {
    return math.max(_minCoverSize, fontSize * _coverScale);
  }

  TextSpan _spanOf(TextStyle style) {
    final List<String> words = (episode.title ?? '').trim().split(' ');
    final int before = math.min(_wordsBefore, words.length);

    return TextSpan(
      style: style,
      children: [
        TextSpan(text: '${words.take(before).join(' ')} '),
        WidgetSpan(
          alignment: .middle,
          child: PlayerInlineCover(
            episode: episode,
            scheme: scheme,
            size: _coverSizeOf(style.fontSize!),
          ),
        ),
        if (words.length > before)
          TextSpan(text: ' ${words.skip(before).join(' ')}'),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final TextScaler scaler = MediaQuery.textScalerOf(context);
    final TextStyle style = Theme.of(context).textTheme.headlineLarge!.copyWith(
      color: scheme.primary,
      fontWeight: .w800,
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
          // covers grow with text size too
          final double cover = _coverSizeOf(size) * scaler.scale(size) / size;

          painter
            ..text = _spanOf(style.copyWith(fontSize: size))
            ..setPlaceholderDimensions([
              PlaceholderDimensions(
                size: Size(cover + PlayerInlineCover.space * 2, cover),
                alignment: .middle,
              ),
            ])
            ..layout(maxWidth: constraints.maxWidth);

          if (painter.height <= constraints.maxHeight || size <= _minSize) {
            break;
          }

          size--;
        }

        final int lines = constraints.maxHeight ~/ painter.preferredLineHeight;
        painter.dispose();

        return Text.rich(
          _spanOf(style.copyWith(fontSize: size)),
          // too long even at smallest
          maxLines: math.max(1, lines),
          overflow: .ellipsis,
        );
      },
    );
  }
}
