import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_backdrop.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_draggable.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_hero.dart';
import 'package:bunpod/common/widgets/expandable_cover/cover_art_motion.dart';
import 'package:material_ui/material_ui.dart';

class CoverArtPage extends StatelessWidget {
  const CoverArtPage({
    super.key,
    required this.art,
    required this.animation,
  });

  final CoverArt art;
  final Animation<double> animation;

  static const double _maxSize = 480;

  static Route<void> route(BuildContext context, {required CoverArt art}) {
    final Duration duration = MediaQuery.disableAnimationsOf(context)
        ? Duration.zero
        : CoverArtMotion.duration;

    return PageRouteBuilder<void>(
      opaque: false,
      transitionDuration: duration,
      reverseTransitionDuration: duration,
      pageBuilder: (_, animation, _) {
        return CoverArtPage(art: art, animation: animation);
      },
    );
  }

  void _close(BuildContext context) {
    // already closing
    if (ModalRoute.of(context)?.isCurrent != true) return;

    HapticsHelper.light();
    Navigator.of(context).pop();
  }

  @override
  Widget build(BuildContext context) {
    final double size = math.min(
      _maxSize,
      MediaQuery.sizeOf(context).shortestSide - 48,
    );

    return Semantics(
      button: true,
      label: context.l10n.commonCloseCover,
      child: CoverArtDraggable(
        onClose: () {
          _close(context);
        },
        builder: (context, away, cover) {
          return Stack(
            fit: .expand,
            children: [
              CoverArtBackdrop(
                animation: animation,
                color: art.scheme.surface,
                fade: away,
              ),
              cover,
            ],
          );
        },
        child: Center(
          child: SizedBox.square(
            dimension: size,
            child: CoverArtHero(art: art, open: true),
          ),
        ),
      ),
    );
  }
}
