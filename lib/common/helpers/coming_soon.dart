import 'package:bunpod/bunpod.dart';
import 'package:expressive_snack/expressive_snack.dart';
import 'package:material_ui/material_ui.dart';

/// Standard "not built yet" feedback for stubbed actions.
abstract final class ComingSoon {
  static void show(BuildContext context) {
    showExpressiveSnack(
      context: context,
      message: context.l10n.commonComingSoon,
      icon: Icons.rocket_launch_rounded,
    );
  }
}
