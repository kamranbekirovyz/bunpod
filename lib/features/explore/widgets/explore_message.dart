import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreMessage extends StatelessWidget {
  const ExploreMessage({
    super.key,
    required this.icon,
    required this.message,
    this.onRetry,
  });

  final IconData icon;
  final String message;
  final VoidCallback? onRetry;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Padding(
      padding: const .symmetric(horizontal: 24, vertical: 64),
      child: Column(
        mainAxisSize: .min,
        children: [
          Icon(icon, size: 40, color: cs.outline),
          12.gap,
          Text(
            message,
            textAlign: .center,
            style: tt.bodyLarge?.copyWith(
              color: cs.onSurfaceVariant,
            ),
          ),
          if (onRetry != null) ...[
            20.gap,
            FilledButton.tonal(
              onPressed: onRetry,
              child: Text(context.l10n.commonTryAgain),
            ),
          ],
        ],
      ),
    );
  }
}
