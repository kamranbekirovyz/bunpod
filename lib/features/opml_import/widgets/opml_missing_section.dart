import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OpmlMissingSection extends StatelessWidget {
  const OpmlMissingSection({
    super.key,
    required this.failures,
    required this.onRetry,
  });

  final List<OpmlFailure> failures;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final int count = failures.length;

    return Column(
      crossAxisAlignment: .stretch,
      children: [
        Padding(
          padding: const .only(left: 8),
          child: Row(
            children: [
              Expanded(
                child: Text(
                  context.l10n.opmlImportMissingTitle(count),
                  style: GoogleFonts.unbounded(
                    textStyle: tt.titleMedium,
                    fontWeight: .w700,
                    letterSpacing: -0.4,
                    color: cs.onSurface,
                  ),
                ),
              ),
              8.gap,
              FilledButton.tonalIcon(
                onPressed: onRetry,
                icon: const Icon(Icons.refresh_rounded),
                label: Text(context.l10n.commonTryAgain),
              ),
            ],
          ),
        ),
        16.gap,
        for (final (int i, OpmlFailure failure) in failures.indexed) ...[
          if (i > 0) MenuSection.tileGap.gap,
          OpmlFailureRow(
            failure: failure,
            borderRadius: MenuSection.radiusFor(i, count),
          ),
        ],
      ],
    );
  }
}
