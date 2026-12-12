import 'package:bunpod/bunpod.dart';
import 'package:flutter/gestures.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class PlayerNotesText extends StatefulWidget {
  const PlayerNotesText({
    super.key,
    required this.spans,
    required this.scheme,
  });

  final List<NoteSpan> spans;
  final ColorScheme scheme;

  @override
  State<PlayerNotesText> createState() => _PlayerNotesTextState();
}

class _PlayerNotesTextState extends State<PlayerNotesText> {
  // one per span, null where there is no link
  List<TapGestureRecognizer?> _taps = [];

  @override
  void initState() {
    super.initState();
    _listen();
  }

  @override
  void didUpdateWidget(PlayerNotesText oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (!identical(oldWidget.spans, widget.spans)) {
      _forget();
      _listen();
    }
  }

  @override
  void dispose() {
    _forget();
    super.dispose();
  }

  void _listen() {
    _taps = widget.spans.map((span) {
      final String? url = span.url;
      if (url == null) return null;

      return TapGestureRecognizer()
        ..onTap = () {
          HapticsHelper.light();

          launchUrl(
            Uri.parse(url),
            mode: .externalApplication,
          );
        };
    }).toList();
  }

  void _forget() {
    for (final TapGestureRecognizer? tap in _taps) {
      tap?.dispose();
    }

    _taps = [];
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;

    return Text.rich(
      TextSpan(
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
          color: cs.onSurface,
          height: 1.5,
        ),
        children: [
          for (int index = 0; index < widget.spans.length; index++) ...[
            // once per link, not per styled piece of it
            if (widget.spans[index].url != null &&
                (index == 0 ||
                    widget.spans[index - 1].url != widget.spans[index].url))
              WidgetSpan(
                alignment: .middle,
                child: PlayerLinkIcon(
                  url: widget.spans[index].url!,
                  scheme: cs,
                ),
              ),
            TextSpan(
              text: widget.spans[index].text,
              recognizer: _taps[index],
              style: TextStyle(
                color: widget.spans[index].url == null ? null : cs.primary,
                fontWeight: widget.spans[index].bold ? .w700 : null,
                fontStyle: widget.spans[index].italic ? .italic : null,
                decoration: widget.spans[index].url == null ? null : .underline,
                decorationColor: cs.primary.withValues(alpha: 0.4),
              ),
            ),
          ],
        ],
      ),
    );
  }
}
