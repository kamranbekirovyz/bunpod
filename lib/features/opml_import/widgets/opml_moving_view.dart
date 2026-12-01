import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class OpmlMovingView extends StatelessWidget {
  const OpmlMovingView({super.key, required this.import});

  final OpmlImport import;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 24),
      child: Column(
        children: [
          Expanded(
            child: OpmlCoverCluster(channels: import.arrived),
          ),
          32.gap,
          Text(
            '${import.done} of ${import.total}',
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
