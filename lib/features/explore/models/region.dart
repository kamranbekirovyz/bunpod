import 'dart:ui';

import 'package:bunpod/bunpod.dart';

class Region {
  const Region({
    required this.code,
    required this.color,
  });

  final String code;
  final Color color;

  String get name {
    return exploreRegionNames['en']?[code] ?? code.toUpperCase();
  }

  // the english name stands in for a language with no names yet
  String label(AppLocalizations l10n) {
    return exploreRegionNames[l10n.localeName]?[code] ?? name;
  }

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
