import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:url_launcher/url_launcher.dart';

class PlayerPersonTile extends StatelessWidget {
  const PlayerPersonTile({
    super.key,
    required this.person,
    required this.scheme,
  });

  final Person person;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String role = (person.role ?? '').trim();
    final Uri? link = Uri.tryParse(person.url ?? '');
    final bool linked = link != null && link.hasScheme && link.host.isNotEmpty;

    return Material(
      color: scheme.surface,
      clipBehavior: .antiAlias,
      shape: RoundedRectangleBorder(
        borderRadius: .circular(18),
      ),
      child: InkWell(
        onTap: !linked
            ? null
            : () {
                launchUrl(
                  link,
                  mode: .externalApplication,
                );

                HapticsHelper.light();
              },
        child: Padding(
          padding: const .symmetric(horizontal: 12, vertical: 10),
          child: Row(
            spacing: 12,
            children: [
              PlayerPersonAvatar(
                person: person,
                scheme: scheme,
              ),
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      person.name ?? '',
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: tt.titleMedium?.copyWith(
                        color: scheme.onSurface,
                        fontWeight: .w700,
                      ),
                    ),
                    if (role.isNotEmpty)
                      Text(
                        '${role[0].toUpperCase()}${role.substring(1)}',
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: tt.bodyMedium?.copyWith(
                          color: scheme.onSurfaceVariant,
                        ),
                      ),
                  ],
                ),
              ),
              if (linked)
                Padding(
                  padding: const .only(right: 4),
                  child: Icon(
                    Icons.arrow_outward_rounded,
                    size: 20,
                    color: scheme.primary,
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}
