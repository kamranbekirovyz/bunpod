import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlExportIdleView extends StatelessWidget {
  const OpmlExportIdleView({
    super.key,
    required this.channels,
    required this.hasPrivate,
    required this.busy,
    required this.onSave,
  });

  final List<Channel> channels;
  final bool hasPrivate;
  final bool busy;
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
          OpmlCoverStack(
            channels: channels.take(8).toList(),
          ),
          32.gap,
          OpmlImportHero(
            title: context.l10n.opmlExportIdleTitle,
            message: hasPrivate
                ? '${context.l10n.opmlExportIdleMessage} '
                      '${context.l10n.opmlExportIdlePrivateNote}'
                : context.l10n.opmlExportIdleMessage,
          ),
          64.gap,
          ExpressiveActionButton(
            label: context.l10n.opmlExportSaveButton,
            icon: Icons.download_rounded,
            busy: busy,
            onTap: onSave,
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
