import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlExportFailedView extends StatelessWidget {
  const OpmlExportFailedView({
    super.key,
    required this.onSave,
  });

  final VoidCallback onSave;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        mainAxisAlignment: .end,
        crossAxisAlignment: .stretch,
        children: [
          OpmlImportHero(
            title: context.l10n.commonThatDidntWork,
            message: context.l10n.opmlExportFailedMessage,
          ),
          64.gap,
          ExpressiveActionButton(
            label: context.l10n.opmlExportSaveButton,
            icon: Icons.download_rounded,
            onTap: onSave,
            background: cs.primary,
            foreground: cs.onPrimary,
          ),
          const BottomPadding(),
        ],
      ),
    );
  }
}
