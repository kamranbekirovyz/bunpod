import 'package:material_ui/material_ui.dart';

// Site icon of a link, kept in memory only.
class PlayerLinkIcon extends StatelessWidget {
  const PlayerLinkIcon({
    super.key,
    required this.url,
    required this.scheme,
  });

  final String url;
  final ColorScheme scheme;

  static const double size = 16;

  @override
  Widget build(BuildContext context) {
    final String host = Uri.tryParse(url)?.host ?? '';

    final Widget fallback = Icon(
      Icons.link_rounded,
      size: size,
      color: scheme.primary,
    );

    return Padding(
      padding: const .only(right: 4),
      child: SizedBox.square(
        dimension: size,
        child: host.isEmpty
            ? fallback
            : ClipRRect(
                borderRadius: .circular(4),
                child: Image.network(
                  // same site, same address, so it is fetched once
                  'https://www.google.com/s2/favicons?sz=64&domain=$host',
                  width: size,
                  height: size,
                  fit: .cover,
                  errorBuilder: (context, error, stack) {
                    return fallback;
                  },
                ),
              ),
      ),
    );
  }
}
