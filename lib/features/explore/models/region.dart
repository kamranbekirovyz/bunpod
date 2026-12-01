import 'dart:ui';

import 'package:bunpod/bunpod.dart';

class Region {
  const Region({
    required this.code,
    required this.name,
    required this.color,
  });

  final String code;
  final String name;
  final Color color;

  // turns "us" into a flag
  String get flag {
    const int shift = 0x1F1E6 - 0x61;

    return String.fromCharCodes(
      code.codeUnits.map((unit) {
        return unit + shift;
      }),
    );
  }

  static const Region fallback = Region(
    code: 'us',
    name: 'United States',
    color: Color(0xFF3C3B6E),
  );

  static Region get device {
    return of(PlatformDispatcher.instance.locale.countryCode) ?? fallback;
  }

  static Region? of(String? code) {
    final String? lower = code?.toLowerCase();

    for (final Region region in exploreRegions) {
      if (region.code == lower) return region;
    }

    return null;
  }
}
