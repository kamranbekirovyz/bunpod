import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class LanguageTile extends StatelessWidget {
  const LanguageTile({
    super.key,
    required this.locale,
    required this.selected,
    required this.borderRadius,
    required this.onTap,
  });

  final Locale locale;
  final bool selected;
  final BorderRadius borderRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final Color foreground = selected ? cs.onPrimary : cs.onSurface;

    final String name = AppLocales.nameOf(locale);
    final String translated = context.l10n.languageName(locale.languageCode);

    return Semantics(
      button: true,
      selected: selected,
      child: ExploreMorphCard(
        color: selected ? cs.primary : cs.surfaceContainer,
        radius: selected ? .circular(MenuSection.outerRadius) : borderRadius,
        pressedRadius: .circular(MenuSection.outerRadius),
        onTap: onTap,
        child: Padding(
          padding: const .symmetric(horizontal: 20, vertical: 14),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      name,
                      style: tt.bodyLarge?.copyWith(
                        color: foreground,
                        fontWeight: selected ? .w700 : .w500,
                      ),
                    ),
                    // same word twice says nothing
                    if (translated != name)
                      Text(
                        translated,
                        style: tt.bodyMedium?.copyWith(
                          color: foreground.withValues(alpha: 0.75),
                        ),
                      ),
                  ],
                ),
              ),
              if (selected) ...[
                12.gap,
                Icon(Icons.check_rounded, color: foreground),
              ],
            ],
          ),
        ),
      ),
    );
  }
}
