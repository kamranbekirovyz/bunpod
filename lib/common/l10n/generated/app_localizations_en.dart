// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get commonDone => 'Done';

  @override
  String get commonTryAgain => 'Try again';

  @override
  String get commonSomethingWentWrong => 'Something went wrong.';

  @override
  String get commonThatDidntWork => 'That didn’t work';

  @override
  String get opmlExportIdleTitle => 'Your shows are yours';

  @override
  String get opmlExportIdleMessage =>
      'They’ll fit right into any podcast app. No hard feelings.';

  @override
  String get opmlExportIdlePrivateNote => 'Your private shows stay here.';

  @override
  String get opmlExportSaveButton => 'Save OPML file';

  @override
  String get opmlExportFailedMessage =>
      'The file couldn’t be saved. Trying again is totally fine.';

  @override
  String get opmlExportReadyTitle => 'Packed and ready';

  @override
  String opmlExportReadyMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Your $count shows are saved. The door’s always open.',
      one: 'Your show is saved. The door’s always open.',
    );
    return '$_temp0';
  }

  @override
  String get opmlExportEmptyTitle => 'Nothing to take yet';

  @override
  String get opmlExportEmptyMessage =>
      'Your bag is empty. Follow a few shows and they’ll be ready to go wherever you do.';

  @override
  String get opmlExportFindShowsButton => 'Find shows';

  @override
  String opmlImportShowsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows added',
      one: '$count show added',
    );
    return '$_temp0';
  }

  @override
  String opmlImportSummaryTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count shows moved in',
      one: '$count show moved in',
      zero: 'Hmm, nothing came along',
    );
    return '$_temp0';
  }

  @override
  String get opmlImportSummaryEmptyMessage =>
      'None of these shows answered. Check your internet and try again.';

  @override
  String get opmlImportSummaryMessage => 'They’re in your feed now.';

  @override
  String opmlImportProgress(int done, int total) {
    return '$done of $total';
  }

  @override
  String get opmlImportMovingLine1 => 'Packing your shows…';

  @override
  String get opmlImportMovingLine2 => 'Carrying the heavy ones…';

  @override
  String get opmlImportMovingLine3 => 'Dusting off old episodes…';

  @override
  String get opmlImportMovingLine4 => 'Finding each one a good spot…';

  @override
  String get opmlImportMovingLine5 => 'Plugging in the speakers…';

  @override
  String get opmlImportMovingLine6 => 'Putting the kettle on…';

  @override
  String get opmlImportMovingLine7 => 'Almost feels like home…';

  @override
  String get opmlImportMovingSemantics => 'Moving shows';

  @override
  String get opmlImportUntitledShow => 'Untitled show';

  @override
  String get opmlImportFailedMessage =>
      'Make sure it’s the file your old app gave you when you hit “Export”, and that you’re online. Trying again is totally fine.';

  @override
  String get opmlImportChooseFileButton => 'Choose file';

  @override
  String get opmlImportIdleTitle => 'Move to BunPod';

  @override
  String get opmlImportIdleMessage =>
      'Export your subscriptions from your old, less favorite podcast app, import the file here, and relax. We’ll take it from there.';

  @override
  String get opmlImportHelpTitle => 'Wait, what file?';

  @override
  String get opmlImportHelpMessage =>
      'Poke around your old app’s settings for “Export”. It gives you a small file (often ending in .opml) with all your shows in it. That’s the one.';

  @override
  String get opmlImportChooseOpmlButton => 'Choose OPML file';

  @override
  String get opmlImportTryAnotherFileButton => 'Try another file';

  @override
  String opmlImportMissingTitle(int count) {
    return '$count didn’t make it';
  }

  @override
  String get commonPlayed => 'Played';

  @override
  String get commonClear => 'Clear';

  @override
  String get commonUpdate => 'Update';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '${hours}h ${minutes}m';
  }

  @override
  String durationHours(int hours) {
    return '${hours}h';
  }

  @override
  String durationMinutes(int minutes) {
    return '${minutes}m';
  }

  @override
  String durationSeconds(int seconds) {
    return '${seconds}s';
  }

  @override
  String durationLeft(String time) {
    return '$time left';
  }

  @override
  String get favoritesTitle => 'Favorites';

  @override
  String get favoritesEmpty => 'Tap the heart on an episode to keep it here.';

  @override
  String get changelogTitle => 'What\'s new?!';

  @override
  String get changelogDismissButton => 'Nice, got it';

  @override
  String get launchFailedTitle => 'BunPod couldn\'t start.';

  @override
  String get launchFailedMessage =>
      'Close it from the app switcher and open it again. We\'ve been alerted and are fixing it.';

  @override
  String get forceUpdateTitle => 'A newer BunPod is waiting';

  @override
  String get forceUpdateMessage =>
      'Everything you saved is already on the other side.';

  @override
  String get forceUpdateButton => 'Update now';

  @override
  String forceUpdateVersion(String version) {
    return 'Version $version';
  }

  @override
  String get appUnavailableTitle => 'BunPod is taking a short break';

  @override
  String get appUnavailableMessage => 'Back before your next episode ends.';

  @override
  String get appUnavailableChecking => 'Checking';

  @override
  String get appUnavailableChip => 'Maintenance';

  @override
  String get updateAvailableTitle => 'BunPod just got better';

  @override
  String get exploreTopCharts => 'Top Charts';

  @override
  String get exploreTopChartsIn => 'Top Charts in';

  @override
  String get exploreCategoryTechnology => 'Technology';

  @override
  String get exploreCategoryNews => 'News';

  @override
  String get exploreCategoryComedy => 'Comedy';

  @override
  String get exploreCategorySocietyCulture => 'Society & Culture';

  @override
  String get exploreCategoryTrueCrime => 'True Crime';

  @override
  String get exploreCategoryHistory => 'History';

  @override
  String get exploreCategorySports => 'Sports';

  @override
  String get exploreCategoryBusiness => 'Business';

  @override
  String get exploreCategoryEducation => 'Education';

  @override
  String get exploreCategoryHealthFitness => 'Health & Fitness';

  @override
  String get exploreCategoryReligionSpirituality => 'Religion & Spirituality';

  @override
  String get exploreCategoryFiction => 'Fiction';

  @override
  String get exploreCategoryScience => 'Science';

  @override
  String get exploreCategoryArts => 'Arts';

  @override
  String get exploreCategoryMusic => 'Music';

  @override
  String get exploreCategoryTvFilm => 'TV & Film';

  @override
  String get exploreCategoryLeisure => 'Leisure';

  @override
  String get exploreCategoryKidsFamily => 'Kids & Family';

  @override
  String get exploreCategoryGovernment => 'Government';

  @override
  String get exploreRegionTitle => 'Region';

  @override
  String get exploreRegionSearchHint => 'Search countries';

  @override
  String get exploreRegionEmpty => 'No country matches that.';

  @override
  String get exploreRegionChange => 'Change region';

  @override
  String get exploreLinkCardTitle => 'Add this link';

  @override
  String get exploreSearchHint => 'Search shows and hosts';

  @override
  String get exploreSearchEmpty => 'No shows match that.';

  @override
  String get exploreSearchIdle => 'Find your next show.';

  @override
  String get exploreSeeAll => 'See all';

  @override
  String get exploreAddByLink => 'Add by link';

  @override
  String get exploreChartFailed => 'Couldn\'t load these shows.';

  @override
  String get exploreChartEmpty => 'No shows here in this region yet.';

  @override
  String get onboardingHeader => 'Pick from top charts in';

  @override
  String get welcomeTitle => 'Podcasts, meet expression.';

  @override
  String get welcomeMessage => 'Pick a few shows and press play.';

  @override
  String welcomeLegal(String terms, String privacy) {
    return 'By continuing you agree to the <link>$terms</link> and <link>$privacy</link>.';
  }

  @override
  String get welcomeLegalTerms => 'Terms';

  @override
  String get welcomeLegalPrivacy => 'Privacy Policy';

  @override
  String get welcomeButton => 'Start listening';

  @override
  String get subscriptionsTitle => 'Subscriptions';

  @override
  String get subscriptionsEmpty => 'No subscriptions yet';

  @override
  String get subscriptionsSubscribe => 'Subscribe';

  @override
  String get subscriptionsSubscribed => 'Subscribed';

  @override
  String get subscriptionsUnsubscribe => 'Unsubscribe';

  @override
  String subscriptionsResubscribedTo(String show) {
    return 'Resubscribed to $show';
  }

  @override
  String subscriptionsUnsubscribedFrom(String show) {
    return 'Unsubscribed from $show';
  }

  @override
  String get feedAllTab => 'All';

  @override
  String get feedToday => 'Today';

  @override
  String get feedYesterday => 'Yesterday';

  @override
  String get feedPickShows => 'Pick some shows';

  @override
  String get feedExploreTooltip => 'Explore';

  @override
  String get feedMenuTooltip => 'Menu';

  @override
  String get feedSyncLine1 => 'Googling…';

  @override
  String get feedSyncLine2 => 'Fluttering…';

  @override
  String get feedSyncLine3 => 'Bunning…';

  @override
  String get feedSyncLine4 => 'Morphing…';

  @override
  String get feedSyncLine5 => 'Springing…';

  @override
  String get feedSyncLine6 => 'Squishing…';

  @override
  String get feedSyncLine7 => 'Wiggling…';

  @override
  String get feedSyncLine8 => 'Blooming…';

  @override
  String get feedSyncLine9 => 'Tuning in…';

  @override
  String get feedSyncLine10 => 'Mic check…';

  @override
  String get feedSyncLine11 => 'Rewinding…';

  @override
  String get feedSyncLine12 => 'Buffering…';

  @override
  String get feedSyncLine13 => 'Recording…';

  @override
  String get feedSyncLine14 => 'Listening…';

  @override
  String get commonPaste => 'Paste';

  @override
  String get commonSomethingWentWrongTryLater =>
      'Something went wrong. Try again in a bit.';

  @override
  String get menuLibrarySection => 'Library';

  @override
  String get menuSwitchingSection => 'Switching apps?';

  @override
  String get menuPreferencesSection => 'Preferences';

  @override
  String get menuSupportSection => 'Support';

  @override
  String get menuLegalSection => 'Legal';

  @override
  String get menuTheme => 'Theme';

  @override
  String get menuThemeSystem => 'System';

  @override
  String get menuThemeLight => 'Light';

  @override
  String get menuThemeDark => 'Dark';

  @override
  String get menuSuggestFeature => 'Suggest a feature';

  @override
  String get menuReportIssue => 'Report an issue';

  @override
  String get menuTerms => 'Terms of Service';

  @override
  String get menuPrivacy => 'Privacy Policy';

  @override
  String get menuMoveInTitle => 'Move in';

  @override
  String get menuMoveInSubtitle => 'From another app';

  @override
  String get menuMoveOutTitle => 'Move out';

  @override
  String get menuMoveOutSubtitle => 'To another app';

  @override
  String get menuCraftedBy => 'Crafted by';

  @override
  String get developerPitch =>
      'Want your app built with this much care? Let\'s work together.';

  @override
  String get developerFollowOnX => 'Follow on X';

  @override
  String get developerPortfolio => 'Check my works';

  @override
  String get developerCopyEmail => 'Copy my email';

  @override
  String developerEmailCopied(String email) {
    return '$email copied';
  }

  @override
  String get addLinkTitle => 'Add by link';

  @override
  String get addLinkMessage =>
      'Got an RSS link? Paste it here.\nWorks for private shows too.';

  @override
  String get addLinkButton => 'Add show';

  @override
  String get addLinkNothingToPaste =>
      'Nothing to paste. Copy the RSS link first.';

  @override
  String get addLinkHelpTitle => 'Where do I find it?';

  @override
  String get addLinkHelpPaidTitle => 'Paid or members only show';

  @override
  String get addLinkHelpPaidText =>
      'Look for “RSS link” where you pay for it, like Patreon.';

  @override
  String get addLinkHelpWebsiteTitle => 'Show’s own website';

  @override
  String get addLinkHelpWebsiteText =>
      'Look for an “RSS” button. Website link often works too.';

  @override
  String get addLinkHelpPrivateTitle => 'Keep private links to yourself';

  @override
  String get addLinkHelpPrivateText =>
      'They stay on this phone and are left out of exports.';

  @override
  String get addLinkErrorNotLink => 'That doesn\'t look like a link.';

  @override
  String get addLinkErrorSingleEpisode =>
      'That\'s a single episode. Paste the link of the whole show.';

  @override
  String addLinkErrorOtherApp(String app) {
    return '$app links don\'t work here. Try searching the show by its name.';
  }

  @override
  String get addLinkErrorNoPodcast =>
      'There\'s no podcast at this link. Make sure it\'s the RSS link.';

  @override
  String get addLinkErrorNothingToPlay =>
      'This link works, but there\'s nothing to play in it yet.';

  @override
  String get addLinkErrorTimeout => 'This took too long. Try again in a bit.';

  @override
  String get addLinkErrorNotSecure =>
      'This link isn\'t secure, so we didn\'t open it.';

  @override
  String get addLinkErrorTooBig => 'This is too big to be a podcast feed.';

  @override
  String get addLinkErrorLocked =>
      'This link is locked. It may have expired, so copy a fresh one.';

  @override
  String get addLinkErrorGone => 'There\'s nothing at this link anymore.';

  @override
  String get addLinkErrorWebsite =>
      'The website had a problem. Try again in a bit.';

  @override
  String get addLinkErrorUnreachable =>
      'Couldn\'t open this link. Check it and your internet.';

  @override
  String get onboardingImport => 'Import';

  @override
  String onboardingFollowButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Follow $count shows',
      one: 'Follow $count show',
      zero: 'Pick a show to continue',
    );
    return '$_temp0';
  }

  @override
  String get commonLoading => 'Loading';

  @override
  String get commonUntitled => 'Untitled';

  @override
  String get commonComingSoon => 'Coming soon — stay tuned!';

  @override
  String get commonReadMore => 'Read more';

  @override
  String get commonShowCover => 'Show cover';

  @override
  String get commonCloseCover => 'Close cover';

  @override
  String get errorViewTitle => 'Something went wrong';

  @override
  String get errorViewMessage => 'Restarting the app should fix it.';

  @override
  String get supportEmailSubject => 'Something feels off in BunPod';

  @override
  String supportNoMailApp(String email) {
    return 'No mail app. Write to $email';
  }

  @override
  String get playerSectionNotes => 'Notes';

  @override
  String get playerSectionChapters => 'Chapters';

  @override
  String get playerSectionPeople => 'People';

  @override
  String get playerSectionTranscript => 'Transcript';

  @override
  String get playerNotificationChannel => 'Playback';

  @override
  String get playerEpisodeDetails => 'Episode details';

  @override
  String get playerPlay => 'Play';

  @override
  String get playerPause => 'Pause';

  @override
  String get playerBackToNow => 'Back to now';

  @override
  String get playerNotesEmpty => 'This episode has no notes';

  @override
  String playerEpisodeNumber(String number) {
    return 'Episode $number';
  }

  @override
  String get playerPeopleEmpty => 'This episode lists no people';

  @override
  String get playerChaptersFailed => 'Could not load the chapters';

  @override
  String get playerChaptersLoading => 'Loading chapters';

  @override
  String get playerChaptersEmpty => 'This episode has no chapters';

  @override
  String get playerTranscriptFailed => 'Could not load the transcript';

  @override
  String get playerTranscriptLoading => 'Loading transcript';

  @override
  String get playerTranscriptEmpty => 'This episode has no transcript';

  @override
  String get menuLanguage => 'Language';

  @override
  String languageName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'en': 'English',
        'es': 'Spanish',
        'tr': 'Turkish',
        'other': '$code',
      },
    );
    return '$_temp0';
  }
}
