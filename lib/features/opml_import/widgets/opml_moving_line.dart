import 'dart:async';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OpmlMovingLine extends StatefulWidget {
  const OpmlMovingLine({super.key});

  @override
  State<OpmlMovingLine> createState() => _OpmlMovingLineState();
}

class _OpmlMovingLineState extends State<OpmlMovingLine> {
  static const Duration _every = Duration(seconds: 4);

  static const int _lineCount = 7;

  final ValueNotifier<int> _index = ValueNotifier<int>(0);

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_every, (_) {
      _index.value = (_index.value + 1) % _lineCount;
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    _index.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final AppLocalizations l10n = context.l10n;

    final List<String> lines = [
      l10n.opmlImportMovingLine1,
      l10n.opmlImportMovingLine2,
      l10n.opmlImportMovingLine3,
      l10n.opmlImportMovingLine4,
      l10n.opmlImportMovingLine5,
      l10n.opmlImportMovingLine6,
      l10n.opmlImportMovingLine7,
    ];

    return ValueListenableBuilder<int>(
      valueListenable: _index,
      builder: (context, index, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: Text(
            lines[index],
            key: ValueKey<int>(index),
            textAlign: .center,
            style: tt.bodyLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
        );
      },
    );
  }
}
