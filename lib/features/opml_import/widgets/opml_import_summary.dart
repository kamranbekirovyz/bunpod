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
    final int added = result.arrived.length;

    final String title = switch (added) {
      0 => 'Hmm, nothing came along',
      1 => '1 show moved in',
      _ => '$added shows moved in',
    };
    final String message = added == 0
        ? 'None of these shows answered. Check your internet and try again.'
        : 'They’re in your feed now.';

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
          title: title,
          message: message,
        ),
      ],
    );
  }
}
