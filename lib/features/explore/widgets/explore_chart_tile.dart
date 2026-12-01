import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class ExploreChartTile extends StatelessWidget {
  const ExploreChartTile({
    super.key,
    required this.show,
    required this.borderRadius,
    this.rank,
    this.picked,
    this.onTap,
  });

  final ChannelPreview show;
  final BorderRadius borderRadius;
  final int? rank;
  final bool? picked;
  final VoidCallback? onTap;

  static const double height = 96;

  void _openChannel(BuildContext context) {
    // or keyboard comes back
    FocusManager.instance.primaryFocus?.unfocus();

    Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) {
          return ChannelPage(
            appleId: show.appleId,
            preview: show,
          );
        },
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final ColorScheme cs = Theme.of(context).colorScheme;
    final TextTheme tt = Theme.of(context).textTheme;
    final String author = show.author ?? '';
    final int? rank = this.rank;
    final bool highlighted = picked ?? false;

    return Semantics(
      button: true,
      selected: picked,
      child: ExploreMorphCard(
        color: highlighted ? cs.secondaryContainer : cs.surfaceContainer,
        radius: highlighted ? .circular(MenuSection.outerRadius) : borderRadius,
        pressedRadius: .circular(MenuSection.outerRadius),
        onTap:
            onTap ??
            () {
              _openChannel(context);
            },
        child: Padding(
          padding: .fromLTRB(rank == null ? 12 : 8, 0, 16, 0),
          child: Row(
            children: [
              if (rank != null) ...[
                ExploreRank(rank: rank),
                8.gap,
              ],
              SizedBox.square(
                dimension: ExploreCover.size,
                child: ExploreCover(show: show, picked: picked),
              ),
              14.gap,
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  mainAxisSize: .min,
                  children: [
                    Text(
                      show.title ?? '',
                      maxLines: 2,
                      overflow: .ellipsis,
                      style: tt.titleMedium?.copyWith(
                        color: cs.onSurface,
                        fontWeight: .w700,
                        height: 1.2,
                      ),
                    ),
                    if (author.isNotEmpty) ...[
                      4.gap,
                      Text(
                        author,
                        maxLines: 1,
                        overflow: .ellipsis,
                        style: tt.bodySmall?.copyWith(
                          color: cs.onSurfaceVariant,
                        ),
                      ),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
