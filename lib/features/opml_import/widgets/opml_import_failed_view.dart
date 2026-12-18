import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlImportFailedView extends StatelessWidget {
  const OpmlImportFailedView({
    super.key,
    required this.onPick,
  });

  final VoidCallback onPick;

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
            message: context.l10n.opmlImportFailedMessage,
          ),
          64.gap,
          ExpressiveActionButton(
            label: context.l10n.opmlImportChooseFileButton,
            icon: Icons.upload_file_rounded,
            onTap: onPick,
            background: cs.primary,
            foreground: cs.onPrimary,
          ),
          const BottomPadding(),
        ],
      ),
    );
  }
}
