import 'package:bunpod/bunpod.dart';
import 'package:flutter/foundation.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

// The whole episode as a strip down the side, coloured by who is talking.
// Dragging along it moves through the transcript, with a tick each time the
// talker changes.
class PlayerTranscriptRail extends StatefulWidget {
  const PlayerTranscriptRail({
    super.key,
    required this.lines,
    required this.voices,
    required this.photos,
    required this.current,
    required this.end,
    required this.scheme,
    required this.onScrub,
  });

  final List<TranscriptLine> lines;

  // which speaker each line belongs to, -1 for none
  final List<int> voices;
  final Map<String, String?> photos;
  final ValueListenable<int> current;
  final Duration end;
  final ColorScheme scheme;
  final ValueChanged<int> onScrub;

  static const double width = 28;

  @override
  State<PlayerTranscriptRail> createState() => _PlayerTranscriptRailState();
}

class _PlayerTranscriptRailState extends State<PlayerTranscriptRail> {
  static const Duration _rest = Duration(milliseconds: 80);

  // how far down the finger is, null when it is off the rail
  final ValueNotifier<double?> _drag = ValueNotifier(null);

  int _index = -1;
  int _mark = -1;
  DateTime _ticked = DateTime.fromMillisecondsSinceEpoch(0);

  @override
  void dispose() {
    _drag.dispose();
    super.dispose();
  }

  void _move(double y, double height) {
    if (widget.lines.isEmpty || height <= 0) return;

    final double fraction = (y / height).clamp(0.0, 1.0);
    final Duration time = widget.end * fraction;
    final int found = widget.lines.lastIndexWhere((line) {
      return line.start <= time;
    });
    final int index = found < 0 ? 0 : found;

    _drag.value = fraction;

    if (index == _index) return;

    final bool turned =
        _index < 0 || widget.voices[index] != widget.voices[_index];
    final bool voiced = widget.voices.any((voice) {
      return voice >= 0;
    });

    _index = index;
    widget.onScrub(index);

    // without names there are no turns, so every minute ticks
    final int mark = voiced ? (turned ? _mark + 1 : _mark) : time.inMinutes;
    if (mark == _mark) return;

    _mark = mark;

    // a fast drag over a lively chat would buzz without a pause
    final DateTime now = DateTime.now();
    if (now.difference(_ticked) < _rest) return;

    _ticked = now;
    HapticsHelper.selection();
  }

  void _lift() {
    _drag.value = null;
    _index = -1;
  }

  @override
  Widget build(BuildContext context) {
    final bool still = MediaQuery.disableAnimationsOf(context);

    return LayoutBuilder(
      builder: (context, constraints) {
        final double height = constraints.maxHeight;

        return GestureDetector(
          behavior: .opaque,
          onVerticalDragStart: (details) {
            _move(details.localPosition.dy, height);
          },
          onVerticalDragUpdate: (details) {
            _move(details.localPosition.dy, height);
          },
          onVerticalDragEnd: (details) {
            _lift();
          },
          onVerticalDragCancel: _lift,
          onTapUp: (details) {
            _move(details.localPosition.dy, height);
            _lift();
          },
          child: ValueListenableBuilder<double?>(
            valueListenable: _drag,
            builder: (context, drag, _) {
              final int index = _index.clamp(0, widget.lines.length - 1);

              return Stack(
                clipBehavior: .none,
                children: [
                  Positioned.fill(
                    child: SingleMotionBuilder(
                      motion:
                          const MaterialSpringMotion.expressiveSpatialFast(),
                      value: drag == null ? 0.0 : 1.0,
                      active: !still,
                      builder: (context, held, _) {
                        return CustomPaint(
                          painter: PlayerTranscriptRailPainter(
                            lines: widget.lines,
                            voices: widget.voices,
                            current: widget.current,
                            end: widget.end,
                            drag: drag,
                            held: held,
                            scheme: widget.scheme,
                          ),
                        );
                      },
                    ),
                  ),
                  if (drag != null)
                    Positioned(
                      right: PlayerTranscriptRail.width + 4,
                      top: drag * height - PlayerTranscriptBubble.height / 2,
                      child: PlayerTranscriptBubble(
                        line: widget.lines[index],
                        image: widget.photos[widget.lines[index].speaker],
                        voice: widget.voices[index],
                        scheme: widget.scheme,
                      ),
                    ),
                ],
              );
            },
          ),
        );
      },
    );
  }
}
