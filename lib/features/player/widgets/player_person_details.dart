import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

// Name, role and where the card leads, under or beside the photo.
class PlayerPersonDetails extends StatelessWidget {
  const PlayerPersonDetails({
    super.key,
    required this.person,
    required this.index,
    required this.centered,
    required this.host,
    required this.scheme,
  });

  final Person person;
  final int index;
  final bool centered;
  final String? host;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final String role = (person.role ?? '').trim();
    final String? site = host?.replaceFirst(RegExp(r'^www\.'), '');
    final Color accent = switch (index % 3) {
      0 => scheme.primary,
      1 => scheme.tertiary,
      _ => scheme.secondary,
    };

    return Column(
      crossAxisAlignment: centered ? .center : .start,
      mainAxisSize: .min,
      children: [
        Text(
          person.name ?? '',
          maxLines: 2,
          overflow: .ellipsis,
          textAlign: centered ? .center : .start,
          style: (centered ? tt.titleMedium : tt.titleLarge)?.copyWith(
            color: scheme.onSurface,
            fontWeight: .w700,
          ),
        ),
        if (role.isNotEmpty)
          Padding(
            padding: const .only(top: 8),
            child: DecoratedBox(
              decoration: ShapeDecoration(
                color: accent.withValues(alpha: 0.14),
                shape: const StadiumBorder(),
              ),
              child: Padding(
                padding: const .symmetric(horizontal: 10, vertical: 4),
                child: Text(
                  '${role[0].toUpperCase()}${role.substring(1)}',
                  maxLines: 1,
                  overflow: .ellipsis,
                  style: tt.labelMedium?.copyWith(
                    color: accent,
                    fontWeight: .w700,
                  ),
                ),
              ),
            ),
          ),
        if (site != null)
          Padding(
            padding: const .only(top: 10),
            child: Row(
              mainAxisSize: .min,
              spacing: 2,
              children: [
                Flexible(
                  child: Text(
                    site,
                    maxLines: 1,
                    overflow: .ellipsis,
                    style: tt.labelMedium?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ),
                Icon(
                  Icons.arrow_outward_rounded,
                  size: 14,
                  color: scheme.onSurfaceVariant,
                ),
              ],
            ),
          ),
      ],
    );
  }
}
