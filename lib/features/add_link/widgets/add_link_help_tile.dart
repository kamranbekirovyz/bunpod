import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class AddLinkHelpTile extends StatelessWidget {
  const AddLinkHelpTile({
    super.key,
    required this.icon,
    required this.title,
    required this.text,
  });

  final IconData icon;
  final String title;
  final String text;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return Container(
      padding: const .all(20),
      decoration: BoxDecoration(
        color: cs.surfaceContainer,
        borderRadius: MenuSection.radiusOf(context),
      ),
      child: Row(
        crossAxisAlignment: .start,
        children: [
          Icon(icon, color: cs.onSurfaceVariant),
          20.gap,
          Expanded(
            child: Column(
              crossAxisAlignment: .start,
              children: [
                Text(
                  title,
                  style: tt.titleSmall?.copyWith(
                    color: cs.onSurface,
                    fontWeight: .w700,
                  ),
                ),
                8.gap,
                Text(
                  text,
                  style: tt.bodyMedium?.copyWith(
                    color: cs.onSurfaceVariant,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
