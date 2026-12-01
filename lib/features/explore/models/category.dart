import 'package:bunpod/bunpod.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

class Category {
  const Category({
    this.id,
    this.name,
    this.seed,
  });

  final int? id;
  final String? name;
  final Color? seed;

  ColorScheme scheme(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Color? seed = this.seed;

    if (seed == null) return _ink(context);

    return _schemes[(seed, theme.brightness)] ??= ColorScheme.fromSeed(
      seedColor: seed,
      brightness: theme.brightness,
    );
  }

  static ColorScheme _ink(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final bool dark = cs.brightness == .dark;

    return cs.copyWith(
      primary: _tone(context, dark ? 80 : 40),
      onPrimary: _tone(context, dark ? 20 : 100),
      // dark mode needs lighter one, or card is not visible
      primaryContainer: _tone(context, dark ? 26 : 20),
      onPrimaryContainer: dark ? cs.onSurface : cs.onInverseSurface,
    );
  }

  static Color _tone(BuildContext context, double tone) {
    final Hct ink = Hct.fromInt(RegionInk.of(context).toARGB32());

    return Color(Hct.from(ink.hue, ink.chroma, tone).toInt());
  }

  static final Map<(Color, Brightness), ColorScheme> _schemes = {};
}
