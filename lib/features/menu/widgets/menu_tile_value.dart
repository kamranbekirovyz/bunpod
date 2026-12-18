import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class MenuTileValue extends StatelessWidget {
  const MenuTileValue({super.key, this.value});

  final String? value;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final String? value = this.value;

    return Row(
      mainAxisSize: .min,
      children: [
        if (value != null) ...[
          Text(
            value,
            style: tt.bodyMedium?.copyWith(
              color: cs.onSurfaceVariant,
              fontFeatures: const [.tabularFigures()],
            ),
          ),
          4.gap,
        ],
        Icon(
          Icons.chevron_right_rounded,
          color: cs.onSurfaceVariant,
        ),
      ],
    );
  }
}
