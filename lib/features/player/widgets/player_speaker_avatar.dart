import 'dart:math';

import 'package:bunpod/bunpod.dart';
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:motor/motor.dart';

// A speaker's photo. While they talk it takes a scalloped shape that turns
// slowly around the photo, which itself stays upright.
class PlayerSpeakerAvatar extends StatefulWidget {
  const PlayerSpeakerAvatar({
    super.key,
    required this.name,
    required this.image,
    required this.talking,
    required this.size,
    required this.accent,
    required this.scheme,
  });

  final String name;
  final String? image;
  final bool talking;
  final double size;
  final Color accent;
  final ColorScheme scheme;

  @override
  State<PlayerSpeakerAvatar> createState() => _PlayerSpeakerAvatarState();
}

class _PlayerSpeakerAvatarState extends State<PlayerSpeakerAvatar>
    with SingleTickerProviderStateMixin {
  static final MaterialShapeBorder _quiet = MaterialShapeBorder(
    shape: MaterialShapes.circle,
  );
  static final MaterialShapeBorder _talking = MaterialShapeBorder(
    shape: MaterialShapes.cookie9Sided,
  );

  late final AnimationController _turn;

  @override
  void initState() {
    super.initState();
    _turn = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 9),
    );
    if (widget.talking) _turn.repeat();
  }

  @override
  void didUpdateWidget(PlayerSpeakerAvatar oldWidget) {
    super.didUpdateWidget(oldWidget);

    if (widget.talking == oldWidget.talking) return;

    widget.talking ? _turn.repeat() : _turn.stop();
  }

  @override
  void dispose() {
    _turn.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = widget.scheme;
    final String? image = widget.image;
    final String name = widget.name.trim();
    final bool still = MediaQuery.disableAnimationsOf(context);

    final Widget initial = Center(
      child: Text(
        name.isEmpty ? '?' : name.characters.first.toUpperCase(),
        style: Theme.of(context).textTheme.labelMedium?.copyWith(
          color: cs.surface,
          fontWeight: .w700,
        ),
      ),
    );

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.expressiveSpatialDefault(),
      value: widget.talking ? 1.0 : 0.0,
      active: !still,
      builder: (context, progress, child) {
        final double t = progress.clamp(0.0, 1.0);

        return Transform.scale(
          // a little bigger while talking, without moving the text
          scale: 1 + 0.12 * progress,
          child: AnimatedBuilder(
            animation: _turn,
            builder: (context, child) {
              final double angle = still ? 0 : _turn.value * 2 * pi;

              return Transform.rotate(
                angle: angle,
                child: ClipPath(
                  clipper: ShapeBorderClipper(
                    shape: _quiet.lerpTo(_talking, t)!,
                  ),
                  child: Transform.rotate(
                    angle: -angle,
                    child: child,
                  ),
                ),
              );
            },
            child: child,
          ),
        );
      },
      child: SizedBox.square(
        dimension: widget.size,
        child: image == null || image.isEmpty
            ? ColoredBox(
                color: widget.accent,
                child: initial,
              )
            : SmoothImage(
                url: image,
                width: widget.size,
                height: widget.size,
                placeholderColor: widget.accent,
                errorChild: initial,
              ),
      ),
    );
  }
}
