import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkButton extends StatelessWidget {
  const AddLinkButton({
    super.key,
    required this.controller,
    required this.busy,
    required this.onTap,
  });

  final TextEditingController controller;
  final bool busy;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Align(
      alignment: .bottomCenter,
      child: Padding(
        padding: .fromLTRB(24, 40, 24, BottomPadding.of(context)),
        child: ValueListenableBuilder<TextEditingValue>(
          valueListenable: controller,
          builder: (context, value, _) {
            final bool ready = value.text.trim().isNotEmpty;

            return ExpressiveActionButton(
              label: context.l10n.addLinkButton,
              busy: busy,
              onTap: ready ? onTap : null,
              background: ready ? cs.primary : cs.surfaceContainerHighest,
              foreground: ready ? cs.onPrimary : cs.onSurfaceVariant,
            );
          },
        ),
      ),
    );
  }
}
