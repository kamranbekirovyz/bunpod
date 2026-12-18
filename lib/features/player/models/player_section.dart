import 'package:bunpod/bunpod.dart';

enum PlayerSection {
  notes,
  chapters,
  people,
  transcript;

  String label(AppLocalizations l10n) {
    return switch (this) {
      .notes => l10n.playerSectionNotes,
      .chapters => l10n.playerSectionChapters,
      .people => l10n.playerSectionPeople,
      .transcript => l10n.playerSectionTranscript,
    };
  }
}
