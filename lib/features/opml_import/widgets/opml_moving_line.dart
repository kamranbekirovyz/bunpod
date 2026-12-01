import 'dart:async';

import 'package:material_ui/material_ui.dart';

class OpmlMovingLine extends StatefulWidget {
  const OpmlMovingLine({super.key});

  @override
  State<OpmlMovingLine> createState() => _OpmlMovingLineState();
}

class _OpmlMovingLineState extends State<OpmlMovingLine> {
  static const Duration _every = Duration(seconds: 4);

  static const List<String> _lines = [
    'Packing your shows…',
    'Carrying the heavy ones…',
    'Dusting off old episodes…',
    'Finding each one a good spot…',
    'Plugging in the speakers…',
    'Putting the kettle on…',
    'Almost feels like home…',
  ];

  final ValueNotifier<int> _index = ValueNotifier<int>(0);

  late final Timer _timer;

  @override
  void initState() {
    super.initState();
    _timer = Timer.periodic(_every, (_) {
      _index.value = (_index.value + 1) % _lines.length;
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

    return ValueListenableBuilder<int>(
      valueListenable: _index,
      builder: (context, index, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 400),
          child: Text(
            _lines[index],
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
