import 'package:material_ui/material_ui.dart';

/// App-wide back button. Pops the current route by default and carries a
/// tooltip; pass [onPressed]/[color]/[tooltip] to override.
class StyledBackButton extends StatelessWidget {
  const StyledBackButton({
    super.key,
    this.onPressed,
    this.color,
    this.tooltip,
  });

  final VoidCallback? onPressed;
  final Color? color;
  final String? tooltip;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: IconButton(
        onPressed:
            onPressed ??
            () {
              Navigator.of(context).maybePop();
            },
        icon: const Icon(Icons.arrow_back),
        color: color,
        tooltip: tooltip ?? MaterialLocalizations.of(context).backButtonTooltip,
      ),
    );
  }
}
