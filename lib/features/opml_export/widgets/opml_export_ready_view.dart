import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlExportReadyView extends StatelessWidget {
  const OpmlExportReadyView({
    super.key,
    required this.channels,
  });

  final List<Channel> channels;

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
            title: context.l10n.opmlExportReadyTitle,
            message: context.l10n.opmlExportReadyMessage(channels.length),
          ),
          64.gap,
          ExpressiveActionButton(
            label: context.l10n.commonDone,
            onTap: Navigator.of(context).pop,
            background: cs.tertiary,
            foreground: cs.onTertiary,
          ),
          8.gap,
          const BottomPadding(),
        ],
      ),
    );
  }
}
