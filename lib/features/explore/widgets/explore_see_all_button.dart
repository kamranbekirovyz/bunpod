import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreSeeAllButton extends StatelessWidget {
  const ExploreSeeAllButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = exploreTopCharts.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      child: ExploreMorphCard(
        color: cs.onPrimaryContainer.withValues(alpha: 0.12),
        radius: .circular(28),
        pressedRadius: .circular(16),
        onTap: onTap,
        child: SizedBox(
          height: 56,
          child: Row(
            mainAxisAlignment: .center,
            children: [
              Text(
                context.l10n.exploreSeeAll,
                style: tt.titleMedium?.copyWith(
                  color: cs.onPrimaryContainer,
                  fontWeight: .w700,
                ),
              ),
              8.gap,
              Icon(
                Icons.arrow_forward_rounded,
                size: 20,
                color: cs.onPrimaryContainer,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
