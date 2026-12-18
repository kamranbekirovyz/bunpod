import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ExploreCategoryTile extends StatelessWidget {
  const ExploreCategoryTile({
    super.key,
    required this.category,
  });

  final Category category;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = category.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return Semantics(
      button: true,
      child: ExploreMorphCard(
        color: cs.primaryContainer,
        radius: .circular(28),
        pressedRadius: .circular(48),
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute<void>(
              builder: (_) {
                return ExploreCategoryPage(category: category);
              },
            ),
          );
        },
        child: Padding(
          padding: const .all(16),
          child: Column(
            crossAxisAlignment: .stretch,
            children: [
              FittedBox(
                fit: .scaleDown,
                alignment: .centerLeft,
                child: Text(
                  category.label(context.l10n),
                  style: GoogleFonts.unbounded(
                    textStyle: tt.labelLarge,
                    fontWeight: .w600,
                    letterSpacing: -0.3,
                    color: cs.onPrimaryContainer,
                  ),
                ),
              ),
              12.gap,
              Expanded(
                child: ExploreCoverFan(
                  category: category,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
