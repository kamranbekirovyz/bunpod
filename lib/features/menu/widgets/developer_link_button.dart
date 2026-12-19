import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class DeveloperLinkButton extends StatelessWidget {
  const DeveloperLinkButton({
    super.key,
    required this.label,
    required this.url,
    required this.borderRadius,
    this.prominent = false,
  });

  final String label;
  final String url;
  final BorderRadius borderRadius;
  final bool prominent;

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;

    return FilledButton(
      style: FilledButton.styleFrom(
        backgroundColor: prominent ? cs.primary : cs.secondaryContainer,
        foregroundColor: prominent ? cs.onPrimary : cs.onSecondaryContainer,
        minimumSize: const .fromHeight(64),
        padding: const .symmetric(horizontal: 16),
        textStyle: tt.titleSmall?.copyWith(fontWeight: .w700),
        shape: RoundedRectangleBorder(borderRadius: borderRadius),
      ),
      onPressed: () {
        launchUrl(
          Uri.parse(url),
          mode: .externalApplication,
        );
      },
      child: Row(
        mainAxisAlignment: .center,
        children: [
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: .ellipsis,
            ),
          ),
          const SizedBox(width: 6),
          const Icon(
            Icons.arrow_outward_rounded,
            size: 18,
          ),
        ],
      ),
    );
  }
}
