import 'package:bunpod/bunpod.dart';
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
      padding: .fromLTRB(
        32,
        0,
        32,
        BottomPadding.of(context) + PlayerMiniBar.reserved,
      ),
      child: Column(
        mainAxisAlignment: .center,
        crossAxisAlignment: .stretch,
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
              child: Center(
                child: TextButton(
                  onPressed: onAction,
                  style: TextButton.styleFrom(
                    foregroundColor: scheme.primary,
                  ),
                  child: Text(action),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
