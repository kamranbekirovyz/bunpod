import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerNotes extends StatelessWidget {
  const PlayerNotes({
    super.key,
    required this.episode,
    required this.scheme,
  });

  final Episode episode;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    final TextTheme tt = Theme.of(context).textTheme;
    final ShowNotes notes = ShowNotesParser.parse(episode.description);
    final int? number = episode.number;

    if (notes.isEmpty) {
      return PlayerSheetMessage(
        text: context.l10n.playerNotesEmpty,
        scheme: scheme,
      );
    }

    final String about = [
      if (number != null) context.l10n.playerEpisodeNumber('$number'),
      if (episode.publishedAt != null) episode.dateLabel(context.l10n),
      if (episode.total > Duration.zero)
        episode.total.remainingLabel(context.l10n),
    ].join(' · ');

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: SingleChildScrollView(
        padding: .fromLTRB(
          24,
          8,
          24,
          BottomPadding.of(context) + PlayerMiniBar.reserved + 16,
        ),
        child: Column(
          crossAxisAlignment: .stretch,
          children: [
            if (about.isNotEmpty)
              Padding(
                padding: const .only(bottom: 16),
                child: Text(
                  about,
                  style: tt.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: .w700,
                  ),
                ),
              ),
            if (notes.spans.isNotEmpty)
              PlayerNotesText(
                spans: notes.spans,
                scheme: scheme,
              ),
          ],
        ),
      ),
    );
  }
}
