import 'package:bunpod/bunpod.dart';

const Map<String, ChangelogRelease> changelogEntries = {
  '1.2.0': ChangelogRelease(
    changes: [
      'You can save episodes to favorites now, just tap the heart',
      'You can add a show with its RSS link, private ones too',
      'Moving your shows from another app works better and looks nicer',
      'Tap a cover to see it big, then drag it away to close',
      'Show pages now have each episode’s own cover',
      'On Android, you can control playback from the lock screen and '
          'notifications',
      'You can play finished episodes again',
      'Fixed long titles and broken letters in some shows',
    ],
  ),
  '1.1.0': ChangelogRelease(
    changes: [
      'Redesigned the explore page, it’s more expressive now',
      'Removed the huge card on the home page that showed what’s playing. '
          'It’s smaller now, so it doesn’t take too much attention',
      'Improved onboarding',
    ],
  ),
};
