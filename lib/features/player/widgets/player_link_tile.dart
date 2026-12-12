import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class PlayerLinkTile extends StatelessWidget {
  const PlayerLinkTile({
    super.key,
    required this.link,
    required this.scheme,
  });

  final NoteLink link;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;

    // a pasted address has nothing better to show than its site
    final bool bare = link.title == link.url;

    return Material(
      color: scheme.surface,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(18),
      ),
      child: InkWell(
        onTap: () {
          launchUrl(
            Uri.parse(link.url),
            mode: .externalApplication,
          );

          HapticsHelper.light();
        },
        child: ConstrainedBox(
          constraints: const BoxConstraints(
            minHeight: 56,
          ),
          child: Padding(
            padding: const .symmetric(horizontal: 16, vertical: 10),
            child: Row(
              spacing: 12,
              children: [
                Expanded(
                  child: Column(
                    crossAxisAlignment: .start,
                    mainAxisSize: .min,
                    children: [
                      Text(
                        bare ? link.host : link.title,
                        maxLines: 2,
                        overflow: .ellipsis,
                        style: tt.titleSmall?.copyWith(
                          color: scheme.onSurface,
                          fontWeight: .w700,
                        ),
                      ),
                      Text(
                        bare ? link.url : link.host,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: tt.bodySmall?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ),
                ),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 20,
                  color: scheme.primary,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
