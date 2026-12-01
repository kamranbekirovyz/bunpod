import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerInlineCover extends StatelessWidget {
  const PlayerInlineCover({
    super.key,
    required this.episode,
    required this.scheme,
    required this.size,
  });

  final Episode episode;
  final ColorScheme scheme;
  final double size;

  static const double space = 4;
  static const double _tilt = -0.14;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const .symmetric(horizontal: space),
      child: SizedBox.square(
        dimension: size,
        child: ExpandableCover(
          art: CoverArt(
            tag: 'player-cover-${episode.id}',
            image: episode.image ?? episode.cover,
            scheme: scheme,
            tilt: _tilt,
          ),
        ),
      ),
    );
  }
}
