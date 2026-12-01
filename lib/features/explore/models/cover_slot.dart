import 'package:flutter/painting.dart';

class CoverSlot {
  const CoverSlot({
    required this.size,
    required this.offset,
    required this.angle,
    required this.stiffness,
  });

  final double size;
  final Offset offset;
  final double angle;
  final double stiffness;
}
