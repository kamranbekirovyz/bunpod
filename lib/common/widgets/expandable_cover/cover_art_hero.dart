import 'package:bunpod/bunpod.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_motion.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_view.dart';
import 'package:material_ui/material_ui.dart';

class CoverArtHero extends StatelessWidget {
  const CoverArtHero({
    super.key,
    required this.art,
    required this.open,
  });

  final CoverArt art;
  final bool open;

  @override
  Widget build(BuildContext context) {
    return Hero(
      tag: art.tag,
      curve: CoverArtMotion.open(context),
      reverseCurve: CoverArtMotion.close(context),
      // shape and tilt change while it flies
      flightShuttleBuilder: (_, animation, _, _, _) {
        return AnimatedBuilder(
          animation: animation,
          builder: (context, _) {
            return CoverArtView(art: art, open: animation.value);
          },
        );
      },
      child: CoverArtView(art: art, open: open ? 1 : 0),
    );
  }
}
