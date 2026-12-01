import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class ExploreFlyingCover extends StatelessWidget {
  const ExploreFlyingCover({
    super.key,
    required this.tag,
    required this.slot,
    required this.angle,
    required this.child,
  });

  final String tag;
  final CoverSlot slot;
  final double angle;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return SizedBox.square(
      dimension: slot.size,
      child: Hero(
        tag: tag,
        transitionOnUserGestures: true,
        curve: SpringHeroCurve(
          navigator: Navigator.of(context),
          duration: ModalRoute.of(context)?.transitionDuration ?? .zero,
          motion: const MaterialSpringMotion.standardSpatialSlow().copyWith(
            stiffness: slot.stiffness,
          ),
        ),
        // or cover does not resize while flying
        child: FittedBox(
          child: Transform.rotate(
            angle: angle,
            child: child,
          ),
        ),
      ),
    );
  }
}
