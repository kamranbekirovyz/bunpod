import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart'
    hide MaterialShapes, MaterialShapeBorder, RoundedPolygon, CornerRounding;
import 'package:expressive_shapes/expressive_shapes.dart';
import 'package:motor/motor.dart';

class ExploreCover extends StatelessWidget {
  const ExploreCover({super.key, required this.show, this.picked});

  final ChannelPreview show;
  final bool? picked;

  static const double size = 72;

  static final MaterialShapeBorder _square = MaterialShapeBorder(
    shape: MaterialShapes.square,
  );
  static final MaterialShapeBorder _clover = MaterialShapeBorder(
    shape: ShapeValues.cover,
  );

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return BlocBuilder<SubscriptionsCubit, List<Channel>?>(
      bloc: locator<SubscriptionsCubit>(),
      builder: (context, subscriptions) {
        final bool subscribed = (subscriptions ?? []).any(
          (channel) {
            return channel.appleId == show.appleId;
          },
        );

        return SingleMotionBuilder(
          motion: const MaterialSpringMotion.expressiveSpatialFast(),
          value: picked ?? subscribed ? 1.0 : 0.0,
          active: !MediaQuery.disableAnimationsOf(context),
          builder: (context, t, image) {
            final double tc = t.clamp(0.0, 1.0);

            return Stack(
              fit: .expand,
              children: [
                ClipPath(
                  clipper: ShapeBorderClipper(
                    shape: _square.lerpTo(_clover, tc) ?? _square,
                  ),
                  child: image,
                ),
                Positioned(
                  top: 2,
                  right: 2,
                  child: Transform.scale(
                    scale: tc,
                    child: const ExploreSubscribedBadge(),
                  ),
                ),
              ],
            );
          },
          child: SmoothImage(
            url: show.image ?? '',
            width: size,
            placeholderColor: cs.surfaceContainerHigh,
          ),
        );
      },
    );
  }
}
