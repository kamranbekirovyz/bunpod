import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkField extends StatelessWidget {
  const AddLinkField({
    super.key,
    required this.controller,
    required this.enabled,
    required this.onChanged,
    required this.onSubmitted,
    required this.onPaste,
    required this.onClear,
  });

  final TextEditingController controller;
  final bool enabled;
  final ValueChanged<String> onChanged;
  final VoidCallback onSubmitted;
  final VoidCallback onPaste;
  final VoidCallback onClear;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Material(
      color: cs.surfaceContainerHigh,
      shape: const StadiumBorder(),
      clipBehavior: .antiAlias,
      child: SizedBox(
        height: 56,
        child: Row(
          children: [
            24.gap,
            Expanded(
              child: TextField(
                controller: controller,
                enabled: enabled,
                onChanged: onChanged,
                onSubmitted: (_) {
                  onSubmitted();
                },
                keyboardType: .url,
                textInputAction: .go,
                autofillHints: const [AutofillHints.url],
                autocorrect: false,
                cursorColor: cs.primary,
                style: tt.bodyLarge?.copyWith(color: cs.onSurface),
                decoration: InputDecoration(
                  isCollapsed: true,
                  border: .none,
                  hintText: 'https://',
                  hintStyle: tt.bodyLarge?.copyWith(
                    color: cs.onSurfaceVariant,
                  ),
                ),
              ),
            ),
            8.gap,
            ValueListenableBuilder<TextEditingValue>(
              valueListenable: controller,
              builder: (context, value, _) {
                if (value.text.isEmpty) {
                  return FilledButton(
                    onPressed: onPaste,
                    style: FilledButton.styleFrom(
                      minimumSize: const Size(80, 40),
                    ),
                    child: Text(context.l10n.commonPaste),
                  );
                }

                return IconButton(
                  onPressed: enabled ? onClear : null,
                  tooltip: context.l10n.commonClear,
                  icon: const Icon(Icons.close_rounded),
                );
              },
            ),
            8.gap,
          ],
        ),
      ),
    );
  }
}
