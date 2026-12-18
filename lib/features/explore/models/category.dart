import 'package:bunpod/bunpod.dart';
import 'package:material_color_utilities/material_color_utilities.dart';
import 'package:material_ui/material_ui.dart';

class Category {
  const Category({
    this.id,
    this.seed,
  });

  final int? id;
  final Color? seed;

  String label(AppLocalizations l10n) {
    return switch (id) {
      null => l10n.exploreTopCharts,
      1318 => l10n.exploreCategoryTechnology,
      1489 => l10n.exploreCategoryNews,
      1303 => l10n.exploreCategoryComedy,
      1324 => l10n.exploreCategorySocietyCulture,
      1488 => l10n.exploreCategoryTrueCrime,
      1487 => l10n.exploreCategoryHistory,
      1545 => l10n.exploreCategorySports,
      1321 => l10n.exploreCategoryBusiness,
      1304 => l10n.exploreCategoryEducation,
      1512 => l10n.exploreCategoryHealthFitness,
      1314 => l10n.exploreCategoryReligionSpirituality,
      1483 => l10n.exploreCategoryFiction,
      1533 => l10n.exploreCategoryScience,
      1301 => l10n.exploreCategoryArts,
      1310 => l10n.exploreCategoryMusic,
      1309 => l10n.exploreCategoryTvFilm,
      1502 => l10n.exploreCategoryLeisure,
      1305 => l10n.exploreCategoryKidsFamily,
      1511 => l10n.exploreCategoryGovernment,
      _ => '',
    };
  }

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
