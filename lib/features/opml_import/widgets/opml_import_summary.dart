import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlImportSummary extends StatelessWidget {
  const OpmlImportSummary({
    super.key,
    required this.result,
  });

  final OpmlImport result;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = context.l10n;
    final int added = result.arrived.length;

    return Column(
      crossAxisAlignment: .start,
      children: [
        if (added > 0) ...[
          OpmlCoverStack(
            channels: result.arrived,
          ),
          24.gap,
        ],
        OpmlImportHero(
          title: l10n.opmlImportSummaryTitle(added),
          message: added == 0
              ? l10n.opmlImportSummaryEmptyMessage
              : l10n.opmlImportSummaryMessage,
        ),
      ],
    );
  }
}
