import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:material_wavy_progress_indicator/material_wavy_progress_indicator.dart';
import 'package:motor/motor.dart';

class OpmlMovingProgress extends StatelessWidget {
  const OpmlMovingProgress({super.key, required this.value});

  final double value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return SingleMotionBuilder(
      motion: const MaterialSpringMotion.standardSpatialDefault(),
      value: value,
      active: !MediaQuery.disableAnimationsOf(context),
      builder: (context, t, _) {
        return WavyLinearProgressIndicator(
          value: t.clamp(0.0, 1.0),
          color: cs.primary,
          trackColor: cs.secondaryContainer,
          stopIndicatorColor: cs.primary,
          strokeWidth: 8,
          semanticsLabel: context.l10n.opmlImportMovingSemantics,
        );
      },
    );
  }
}
