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
        text: 'This episode has no notes',
        scheme: scheme,
      );
    }

    final String about = [
      if (number != null) 'Episode $number',
      if (episode.publishedAt != null) episode.date,
      if (episode.total > Duration.zero) episode.total.remainingLabel,
    ].join(' · ');

    return MediaQuery.removePadding(
      context: context,
      removeTop: true,
      child: SingleChildScrollView(
        padding: .fromLTRB(
          24,
          8,
          24,
          BottomPadding.of(context) + 16,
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
            if (notes.links.isNotEmpty)
              Padding(
                padding: const .only(top: 32, bottom: 12),
                child: Text(
                  'Links',
                  style: tt.labelLarge?.copyWith(
                    color: scheme.onSurfaceVariant,
                    fontWeight: .w700,
                  ),
                ),
              ),
            for (final NoteLink link in notes.links)
              Padding(
                padding: const .only(bottom: 8),
                child: PlayerLinkTile(
                  link: link,
                  scheme: scheme,
                ),
              ),
          ],
        ),
      ),
    );
  }
}
