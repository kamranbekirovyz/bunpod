import 'dart:math' as math;

import 'package:bunpod/bunpod.dart';
import 'package:expressive_loading_indicator/expressive_loading_indicator.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class OpmlCoverCluster extends StatelessWidget {
  const OpmlCoverCluster({super.key, required this.channels});

  final List<Channel> channels;

  static const int _max = 60;
  static const double _spread = 58;

  // spiral, like seeds in a sunflower
  static const double _turn = 2.399963;

  Offset _spotOf(int index) {
    return Offset.fromDirection(index * _turn, _spread * math.sqrt(index));
  }

  @override
  Widget build(BuildContext context) {
    final List<Channel> shown = channels.take(_max).toList();

    if (shown.isEmpty) {
      return Center(
        child: SizedBox.square(
          dimension: 120,
          child: LoadingIndicator.contained(),
        ),
      );
    }

    return ExcludeSemantics(
      child: LayoutBuilder(
        builder: (context, constraints) {
          final double radius =
              _spread * math.sqrt(shown.length - 1) + OpmlFlyingCover.size / 2;
          final double room = constraints.biggest.shortestSide / 2;

          return SingleMotionBuilder(
            motion: const MaterialSpringMotion.standardSpatialSlow(),
            value: math.min(1.4, room / radius),
            active: !MediaQuery.disableAnimationsOf(context),
            builder: (context, scale, child) {
              return Transform.scale(scale: scale, child: child);
            },
            child: Stack(
              alignment: .center,
              clipBehavior: .none,
              children: [
                for (final (int i, Channel channel) in shown.indexed)
                  OpmlFlyingCover(
                    key: ValueKey<int?>(channel.id),
                    channel: channel,
                    index: i,
                    spot: _spotOf(i),
                  ),
              ],
            ),
          );
        },
      ),
    );
  }
}
