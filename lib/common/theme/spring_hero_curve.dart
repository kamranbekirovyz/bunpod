import 'package:flutter/physics.dart';
import 'package:material_ui/material_ui.dart';
import 'package:motor/motor.dart';

class SpringHeroCurve extends Curve {
  SpringHeroCurve({
    required this.navigator,
    required this.duration,
    required SpringMotion motion,
  }) : _simulation = SpringSimulation(motion.description, 0, 1, 0);

  final NavigatorState navigator;
  final Duration duration;
  final SpringSimulation _simulation;

  @override
  double transformInternal(double t) {
    // follow the finger on swipe back
    if (navigator.userGestureInProgress) return t;

    return _simulation.x(
      t * duration.inMicroseconds / Duration.microsecondsPerSecond,
    );
  }
}
