import 'package:material_ui/material_ui.dart';

class CoverArt {
  const CoverArt({
    required this.tag,
    required this.image,
    required this.scheme,
    this.tilt = 0,
  });

  final Object tag;
  final String image;
  final ColorScheme scheme;
  final double tilt;
}
