import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreRegionTile extends StatelessWidget {
  const ExploreRegionTile({
    super.key,
    required this.region,
    required this.selected,
    required this.borderRadius,
    required this.onTap,
  });

  final Region region;
  final bool selected;
  final BorderRadius borderRadius;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final Color foreground = selected ? cs.onPrimary : cs.onSurface;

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
              ExcludeSemantics(
                child: Text(
                  region.flag,
                  style: const TextStyle(fontSize: 24),
                ),
              ),
              16.gap,
              Expanded(
                child: Text(
                  region.label(context.l10n),
                  style: tt.bodyLarge?.copyWith(
                    color: foreground,
                    fontWeight: selected ? .w700 : .w500,
                  ),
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
