import 'package:material_ui/material_ui.dart';

class PlayerSheetMessage extends StatelessWidget {
  const PlayerSheetMessage({
    super.key,
    required this.text,
    required this.scheme,
    this.action,
    this.onAction,
  });

  final String text;
  final ColorScheme scheme;
  final String? action;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final String? action = this.action;

    return Padding(
      padding: const .fromLTRB(32, 48, 32, 0),
      child: Column(
        children: [
          Text(
            text,
            textAlign: .center,
            style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              color: scheme.onSurfaceVariant,
            ),
          ),
          if (action != null)
            Padding(
              padding: const .only(top: 8),
              child: TextButton(
                onPressed: onAction,
                style: TextButton.styleFrom(
                  foregroundColor: scheme.primary,
                ),
                child: Text(action),
              ),
            ),
        ],
      ),
    );
  }
}
