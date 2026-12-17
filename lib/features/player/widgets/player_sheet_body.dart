import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

class PlayerSheetBody extends StatelessWidget {
  const PlayerSheetBody({
    super.key,
    required this.section,
    required this.episode,
    required this.chapters,
    required this.transcript,
    required this.scheme,
  });

  final ValueNotifier<PlayerSection> section;
  final Episode episode;
  final ChaptersCubit chapters;
  final TranscriptCubit transcript;
  final ColorScheme scheme;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<PlayerSection>(
      valueListenable: section,
      builder: (context, selected, _) {
        return AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          // fill the sheet, so a short tab is not centred while it fades in
          layoutBuilder: (current, previous) {
            return Stack(
              fit: .expand,
              children: [...previous, ?current],
            );
          },
          child: KeyedSubtree(
            key: ValueKey(selected),
            child: switch (selected) {
              .chapters => PlayerChapters(
                episode: episode,
                cubit: chapters,
                scheme: scheme,
              ),
              .notes => PlayerNotes(
                episode: episode,
                scheme: scheme,
              ),
              .people => PlayerPeople(
                episode: episode,
                scheme: scheme,
              ),
              .transcript => PlayerTranscript(
                episode: episode,
                cubit: transcript,
                scheme: scheme,
              ),
            },
          ),
        );
      },
    );
  }
}
