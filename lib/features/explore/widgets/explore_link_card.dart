import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreLinkCard extends StatelessWidget {
  const ExploreLinkCard({super.key, required this.link});

  final String link;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      child: ExploreMorphCard(
        color: cs.tertiaryContainer,
        radius: .circular(28),
        pressedRadius: .circular(16),
        onTap: () {
          // or keyboard comes back
          FocusManager.instance.primaryFocus?.unfocus();

          Navigator.of(context).push(
            AddLinkPage(link: link).asAdaptiveSheetRoute<void>(),
          );
        },
        child: Padding(
          padding: const .all(20),
          child: Row(
            children: [
              Icon(
                Icons.add_link_rounded,
                color: cs.onTertiaryContainer,
              ),
              16.gap,
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      context.l10n.exploreLinkCardTitle,
                      style: tt.titleMedium?.copyWith(
                        color: cs.onTertiaryContainer,
                        fontWeight: .w700,
                      ),
                    ),
                    2.gap,
                    Text(
                      link,
                      maxLines: 1,
                      overflow: .ellipsis,
                      style: tt.bodySmall?.copyWith(
                        color: cs.onTertiaryContainer,
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
