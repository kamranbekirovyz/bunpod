import 'dart:math';

import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';

// Short horizontal ticks down the side, like a ruler. Every stretch of one
// person talking is a bulge, bigger the longer they go on, so monologues
// stand out from quick back and forth. The ticks swell under the finger.
class PlayerTranscriptRailPainter extends CustomPainter {
  PlayerTranscriptRailPainter({
    required this.lines,
    required this.voices,
    required this.current,
    required this.end,
    required this.drag,
    required this.held,
    required this.scheme,
  }) : super(repaint: current);

  final List<TranscriptLine> lines;
  final List<int> voices;
  final ValueListenable<int> current;
  final Duration end;
  final double? drag;

  // 0 at rest, 1 while a finger is on the rail
  final double held;
  final ColorScheme scheme;

  static const double _gap = 7;
  static const double _reach = 36;

  @override
  void paint(Canvas canvas, Size size) {
    if (lines.isEmpty || end <= Duration.zero) return;

    // a fixed number of ticks, however often the talker changes
    final int count = max(2, (size.height / _gap).floor());
    final double step = size.height / (count - 1);
    final double right = size.width - 6;
    final int now = current.value;
    final double spoken = now < 0
        ? -1
        : lines[now].start.inMilliseconds / end.inMilliseconds * size.height;
    final double? finger = drag == null ? null : drag! * size.height;
    final Paint paint = Paint()..strokeCap = StrokeCap.round;

    // where the turn each line belongs to starts and ends
    final int total = end.inMilliseconds;
    final List<int> opens = List.filled(lines.length, 0);
    final List<int> closes = List.filled(lines.length, total);
    int longest = 1;

    for (int i = 0; i < lines.length; i++) {
      opens[i] = i > 0 && voices[i] == voices[i - 1]
          ? opens[i - 1]
          : lines[i].start.inMilliseconds;
    }
    for (int i = lines.length - 1; i >= 0; i--) {
      closes[i] = i + 1 == lines.length
          ? total
          : voices[i] == voices[i + 1]
          ? closes[i + 1]
          : lines[i + 1].start.inMilliseconds;
      longest = max(longest, closes[i] - opens[i]);
    }

    int index = 0;

    for (int tick = 0; tick < count; tick++) {
      final double y = tick * step;
      final Duration time = end * (tick / (count - 1));

      while (index + 1 < lines.length && lines[index + 1].start <= time) {
        index++;
      }

      final bool started = lines[index].start <= time;
      final int voice = started ? voices[index] : -1;
      final Color colour = switch (voice < 0 ? -1 : voice % 3) {
        0 => scheme.primary,
        1 => scheme.tertiary,
        2 => scheme.secondary,
        _ => scheme.onSurfaceVariant,
      };
      final int span = max(1, closes[index] - opens[index]);
      final double along = ((time.inMilliseconds - opens[index]) / span).clamp(
        0.0,
        1.0,
      );
      final double length = !started
          ? 3
          : 4 + 12 * sqrt(span / longest) * (0.3 + 0.7 * sin(pi * along));

      // ticks near the finger grow, the closest most
      final double near = finger == null
          ? 0
          : exp(-pow((y - finger) / _reach, 2).toDouble()) * held;
      final bool here = spoken >= 0 && (y - spoken).abs() <= step / 2;

      paint
        ..strokeWidth = here ? 3 : 2 + near
        ..color = here
            ? scheme.onSurface
            : colour.withValues(
                alpha: (y <= spoken ? 0.85 : 0.4) + 0.15 * near,
              );

      canvas.drawLine(
        Offset(right - (here ? 18 : length) - 10 * near, y),
        Offset(right, y),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(PlayerTranscriptRailPainter oldDelegate) {
    return oldDelegate.drag != drag ||
        oldDelegate.held != held ||
        oldDelegate.end != end ||
        oldDelegate.scheme != scheme ||
        !identical(oldDelegate.lines, lines);
  }
}
