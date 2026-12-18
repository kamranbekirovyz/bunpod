import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlImportReadyView extends StatelessWidget {
  const OpmlImportReadyView({
    super.key,
    required this.result,
    required this.onPick,
    required this.onRetry,
  });

  final OpmlImport result;
  final VoidCallback onPick;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final bool nothing = result.arrived.isEmpty;

    return Stack(
      children: [
        ProgressiveFade(
          edge: .bottomCenter,
          inset: 0 + BottomPadding.of(context),
          height: 96,
          child: ListView(
            padding: .fromLTRB(
              16,
              8,
              16,
              120 + BottomPadding.of(context),
            ),
            children: [
              Padding(
                padding: const .symmetric(horizontal: 8),
                child: OpmlImportSummary(
                  result: result,
                ),
              ),
              if (result.failed.isNotEmpty) ...[
                32.gap,
                OpmlMissingSection(
                  failures: result.failed,
                  onRetry: onRetry,
                ),
              ],
            ],
          ),
        ),
        Align(
          alignment: .bottomCenter,
          child: Padding(
            padding: .fromLTRB(
              24,
              40,
              24,
              BottomPadding.of(context),
            ),
            child: ExpressiveActionButton(
              label: nothing
                  ? context.l10n.opmlImportTryAnotherFileButton
                  : context.l10n.commonDone,
              icon: nothing ? Icons.upload_file_rounded : null,
              onTap: nothing ? onPick : Navigator.of(context).pop,
              background: cs.tertiary,
              foreground: cs.onTertiary,
            ),
          ),
        ),
      ],
    );
  }
}
