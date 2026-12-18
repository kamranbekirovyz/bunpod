import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class OnboardingImportButton extends StatelessWidget {
  const OnboardingImportButton({super.key, required this.onTap});

  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = exploreTopCharts.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      child: ExploreMorphCard(
        color: cs.onPrimaryContainer.withValues(alpha: 0.12),
        radius: .circular(24),
        pressedRadius: .circular(12),
        onTap: onTap,
        child: Container(
          height: 48,
          padding: const .symmetric(horizontal: 16),
          child: Row(
            mainAxisSize: .min,
            children: [
              Icon(
                Icons.library_add_rounded,
                size: 20,
                color: cs.onPrimaryContainer,
              ),
              8.gap,
              Text(
                context.l10n.onboardingImport,
                style: tt.labelLarge?.copyWith(
                  color: cs.onPrimaryContainer,
                  fontWeight: .w700,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
