import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OpmlMovingView extends StatelessWidget {
  const OpmlMovingView({
    super.key,
    required this.import,
    required this.onSettled,
  });

  final OpmlImport import;
  final VoidCallback onSettled;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: OpmlCoverDeck(
              channels: import.arrived,
              complete: import.done == import.total,
              onSettled: onSettled,
            ),
          ),
          32.gap,
          Text(
            context.l10n.opmlImportProgress(import.done, import.total),
            style: GoogleFonts.unbounded(
              textStyle: tt.headlineMedium,
              fontWeight: .w700,
              color: cs.onSurface,
              fontFeatures: const [.tabularFigures()],
            ),
          ),
          12.gap,
          const OpmlMovingLine(),
          32.gap,
          OpmlMovingProgress(value: import.done / import.total),
          64.gap,
          const BottomPadding(),
        ],
      ),
    );
  }
}
