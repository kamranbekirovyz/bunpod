import 'package:material_ui/material_ui.dart';

class ExploreSubscribedBadge extends StatelessWidget {
  const ExploreSubscribedBadge({super.key});

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;

    return Container(
      padding: const .all(4),
      decoration: BoxDecoration(
        color: cs.primary,
        shape: .circle,
        border: .all(color: cs.surface, width: 2),
      ),
      child: Icon(
        Icons.check_rounded,
        size: 16,
        color: cs.onPrimary,
      ),
    );
  }
}
