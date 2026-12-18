import 'package:bunpod/bunpod.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:material_ui/material_ui.dart';

class ExploreCategoryHeader extends StatelessWidget {
  const ExploreCategoryHeader({
    super.key,
    required this.category,
  });

  final Category category;

  static const double _expandedHeight = 288;
  static const double _titleScale = 1.6;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = category.scheme(context);
    final TextTheme tt = Theme.of(context).textTheme;

    return SliverAppBar(
      pinned: true,
      stretch: true,
      expandedHeight: _expandedHeight,
      backgroundColor: cs.primaryContainer,
      foregroundColor: cs.onPrimaryContainer,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      clipBehavior: .antiAlias,
      shape: const RoundedRectangleBorder(
        borderRadius: .vertical(bottom: .circular(36)),
      ),
      leading: StyledBackButton(color: cs.onPrimaryContainer),
      flexibleSpace: FlexibleSpaceBar(
        centerTitle: true,
        expandedTitleScale: _titleScale,
        titlePadding: const .fromLTRB(56, 0, 56, 16),
        stretchModes: const [.zoomBackground],
        title: FittedBox(
          fit: .scaleDown,
          child: Text(
            category.label(context.l10n),
            style: GoogleFonts.unbounded(
              textStyle: tt.titleMedium,
              fontWeight: .w700,
              letterSpacing: -0.4,
              color: cs.onPrimaryContainer,
            ),
          ),
        ),
        background: SafeArea(
          bottom: false,
          child: Padding(
            padding: const .fromLTRB(24, kToolbarHeight - 8, 24, 72),
            child: ExploreCoverFan(
              category: category,
              animated: false,
            ),
          ),
        ),
      ),
    );
  }
}
