import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

// Beside the finger on the rail: who is talking there, and when.
class PlayerTranscriptBubble extends StatelessWidget {
  const PlayerTranscriptBubble({
    super.key,
    required this.line,
    required this.image,
    required this.voice,
    required this.scheme,
  });

  final TranscriptLine line;
  final String? image;
  final int voice;
  final ColorScheme scheme;

  static const double height = 44;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String? speaker = line.speaker;

    return Material(
      color: scheme.primary,
      elevation: 3,
      shape: const StadiumBorder(),
      child: SizedBox(
        height: height,
        child: Padding(
          padding: .fromLTRB(speaker == null ? 16 : 6, 0, 16, 0),
          child: Row(
            mainAxisSize: .min,
            spacing: 8,
            children: [
              if (speaker != null)
                PlayerSpeakerAvatar(
                  name: speaker,
                  image: image,
                  talking: false,
                  size: 32,
                  accent: scheme.onPrimary,
                  scheme: scheme,
                ),
              if (speaker != null)
                Text(
                  speaker,
                  style: tt.labelLarge?.copyWith(
                    color: scheme.onPrimary,
                    fontWeight: .w700,
                  ),
                ),
              Text(
                line.start.clockLabel,
                style: tt.labelLarge?.copyWith(
                  color: scheme.onPrimary.withValues(alpha: 0.8),
                  fontFeatures: const [FontFeature.tabularFigures()],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
