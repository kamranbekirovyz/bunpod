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

    if (seed == null) return _ink(theme.colorScheme);

    return _schemes[(seed, theme.brightness)] ??= ColorScheme.fromSeed(
      seedColor: seed,
      brightness: theme.brightness,
    );
  }

  static ColorScheme _ink(ColorScheme cs) {
    // black card is not visible in dark mode
    if (cs.brightness == .dark) {
      return cs.copyWith(
        primaryContainer: cs.surfaceContainerHighest,
        onPrimaryContainer: cs.onSurface,
      );
    }

    return cs.copyWith(
      primary: cs.inverseSurface,
      onPrimary: cs.onInverseSurface,
      primaryContainer: cs.inverseSurface,
      onPrimaryContainer: cs.onInverseSurface,
    );
  }

  static final Map<(Color, Brightness), ColorScheme> _schemes = {};
}
