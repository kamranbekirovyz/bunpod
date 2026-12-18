import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlImportIdleView extends StatelessWidget {
  const OpmlImportIdleView({
    super.key,
    required this.onPick,
  });

  final VoidCallback onPick;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: .end,
        crossAxisAlignment: .stretch,
        children: [
          const OpmlShapeStack(),
          32.gap,
          OpmlImportHero(
            title: context.l10n.opmlImportIdleTitle,
            message: context.l10n.opmlImportIdleMessage,
          ),
          32.gap,
          Material(
            color: cs.surfaceContainer,
            shape: RoundedRectangleBorder(
              borderRadius: .circular(28),
            ),
            child: Padding(
              padding: const .all(20),
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  Text(
                    context.l10n.opmlImportHelpTitle,
                    style: tt.titleMedium?.copyWith(
                      fontWeight: .w600,
                    ),
                  ),
                  8.gap,
                  Text(
                    context.l10n.opmlImportHelpMessage,
                    style: tt.bodyMedium?.copyWith(
                      color: cs.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
          ),
          64.gap,
          ExpressiveActionButton(
            label: context.l10n.opmlImportChooseOpmlButton,
            icon: Icons.upload_file_rounded,
            onTap: onPick,
            background: cs.primary,
            foreground: cs.onPrimary,
          ),
          8.gap,
          const BottomPadding(),
        ],
      ),
    );
  }
}
