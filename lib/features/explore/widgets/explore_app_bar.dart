import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreAppBar extends StatelessWidget implements PreferredSizeWidget {
  const ExploreAppBar({
    super.key,
    required this.controller,
    required this.focusNode,
    required this.onChanged,
    required this.onClear,
  });

  final TextEditingController controller;
  final FocusNode focusNode;
  final ValueChanged<String> onChanged;
  final VoidCallback onClear;

  static const double _height = 72;
  static const double _bottomSpace = 8;

  @override
  Size get preferredSize {
    return const Size.fromHeight(_height + _bottomSpace);
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = exploreTopCharts.scheme(context);

    return AppBar(
      automaticallyImplyLeading: false,
      toolbarHeight: _height,
      titleSpacing: 16,
      bottom: const PreferredSize(
        preferredSize: .fromHeight(_bottomSpace),
        child: SizedBox.shrink(),
      ),
      backgroundColor: cs.primaryContainer,
      surfaceTintColor: Colors.transparent,
      scrolledUnderElevation: 0,
      shape: const RoundedRectangleBorder(
        borderRadius: .vertical(
          bottom: .circular(44),
        ),
      ),
      title: ExploreSearchField(
        controller: controller,
        focusNode: focusNode,
        hint: context.l10n.exploreSearchHint,
        leading: const StyledBackButton(),
        trailing: const ExploreLinkButton(),
        onChanged: onChanged,
        onClear: onClear,
      ),
    );
  }
}
