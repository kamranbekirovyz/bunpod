import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_tr.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'generated/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations)!;
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('tr'),
  ];

  /// No description provided for @commonDone.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get commonDone;

  /// No description provided for @commonTryAgain.
  ///
  /// In en, this message translates to:
  /// **'Try again'**
  String get commonTryAgain;

  /// No description provided for @commonSomethingWentWrong.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong.'**
  String get commonSomethingWentWrong;

  /// No description provided for @commonThatDidntWork.
  ///
  /// In en, this message translates to:
  /// **'That didn’t work'**
  String get commonThatDidntWork;

  /// No description provided for @opmlExportIdleTitle.
  ///
  /// In en, this message translates to:
  /// **'Your shows are yours'**
  String get opmlExportIdleTitle;

  /// No description provided for @opmlExportIdleMessage.
  ///
  /// In en, this message translates to:
  /// **'They’ll fit right into any podcast app. No hard feelings.'**
  String get opmlExportIdleMessage;

  /// No description provided for @opmlExportIdlePrivateNote.
  ///
  /// In en, this message translates to:
  /// **'Your private shows stay here.'**
  String get opmlExportIdlePrivateNote;

  /// No description provided for @opmlExportSaveButton.
  ///
  /// In en, this message translates to:
  /// **'Save OPML file'**
  String get opmlExportSaveButton;

  /// No description provided for @opmlExportFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'The file couldn’t be saved. Trying again is totally fine.'**
  String get opmlExportFailedMessage;

  /// No description provided for @opmlExportReadyTitle.
  ///
  /// In en, this message translates to:
  /// **'Packed and ready'**
  String get opmlExportReadyTitle;

  /// No description provided for @opmlExportReadyMessage.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{Your show is saved. The door’s always open.} other{Your {count} shows are saved. The door’s always open.}}'**
  String opmlExportReadyMessage(int count);

  /// No description provided for @opmlExportEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Nothing to take yet'**
  String get opmlExportEmptyTitle;

  /// No description provided for @opmlExportEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'Your bag is empty. Follow a few shows and they’ll be ready to go wherever you do.'**
  String get opmlExportEmptyMessage;

  /// No description provided for @opmlExportFindShowsButton.
  ///
  /// In en, this message translates to:
  /// **'Find shows'**
  String get opmlExportFindShowsButton;

  /// No description provided for @opmlImportShowsAdded.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, one{{count} show added} other{{count} shows added}}'**
  String opmlImportShowsAdded(int count);

  /// No description provided for @opmlImportSummaryTitle.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Hmm, nothing came along} one{{count} show moved in} other{{count} shows moved in}}'**
  String opmlImportSummaryTitle(int count);

  /// No description provided for @opmlImportSummaryEmptyMessage.
  ///
  /// In en, this message translates to:
  /// **'None of these shows answered. Check your internet and try again.'**
  String get opmlImportSummaryEmptyMessage;

  /// No description provided for @opmlImportSummaryMessage.
  ///
  /// In en, this message translates to:
  /// **'They’re in your feed now.'**
  String get opmlImportSummaryMessage;

  /// How many shows are moved so far, like "3 of 12"
  ///
  /// In en, this message translates to:
  /// **'{done} of {total}'**
  String opmlImportProgress(int done, int total);

  /// No description provided for @opmlImportMovingLine1.
  ///
  /// In en, this message translates to:
  /// **'Packing your shows…'**
  String get opmlImportMovingLine1;

  /// No description provided for @opmlImportMovingLine2.
  ///
  /// In en, this message translates to:
  /// **'Carrying the heavy ones…'**
  String get opmlImportMovingLine2;

  /// No description provided for @opmlImportMovingLine3.
  ///
  /// In en, this message translates to:
  /// **'Dusting off old episodes…'**
  String get opmlImportMovingLine3;

  /// No description provided for @opmlImportMovingLine4.
  ///
  /// In en, this message translates to:
  /// **'Finding each one a good spot…'**
  String get opmlImportMovingLine4;

  /// No description provided for @opmlImportMovingLine5.
  ///
  /// In en, this message translates to:
  /// **'Plugging in the speakers…'**
  String get opmlImportMovingLine5;

  /// No description provided for @opmlImportMovingLine6.
  ///
  /// In en, this message translates to:
  /// **'Putting the kettle on…'**
  String get opmlImportMovingLine6;

  /// No description provided for @opmlImportMovingLine7.
  ///
  /// In en, this message translates to:
  /// **'Almost feels like home…'**
  String get opmlImportMovingLine7;

  /// No description provided for @opmlImportMovingSemantics.
  ///
  /// In en, this message translates to:
  /// **'Moving shows'**
  String get opmlImportMovingSemantics;

  /// No description provided for @opmlImportUntitledShow.
  ///
  /// In en, this message translates to:
  /// **'Untitled show'**
  String get opmlImportUntitledShow;

  /// No description provided for @opmlImportFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Make sure it’s the file your old app gave you when you hit “Export”, and that you’re online. Trying again is totally fine.'**
  String get opmlImportFailedMessage;

  /// No description provided for @opmlImportChooseFileButton.
  ///
  /// In en, this message translates to:
  /// **'Choose file'**
  String get opmlImportChooseFileButton;

  /// No description provided for @opmlImportIdleTitle.
  ///
  /// In en, this message translates to:
  /// **'Move to BunPod'**
  String get opmlImportIdleTitle;

  /// No description provided for @opmlImportIdleMessage.
  ///
  /// In en, this message translates to:
  /// **'Export your subscriptions from your old, less favorite podcast app, import the file here, and relax. We’ll take it from there.'**
  String get opmlImportIdleMessage;

  /// No description provided for @opmlImportHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Wait, what file?'**
  String get opmlImportHelpTitle;

  /// No description provided for @opmlImportHelpMessage.
  ///
  /// In en, this message translates to:
  /// **'Poke around your old app’s settings for “Export”. It gives you a small file (often ending in .opml) with all your shows in it. That’s the one.'**
  String get opmlImportHelpMessage;

  /// No description provided for @opmlImportChooseOpmlButton.
  ///
  /// In en, this message translates to:
  /// **'Choose OPML file'**
  String get opmlImportChooseOpmlButton;

  /// No description provided for @opmlImportTryAnotherFileButton.
  ///
  /// In en, this message translates to:
  /// **'Try another file'**
  String get opmlImportTryAnotherFileButton;

  /// Heading over the shows that failed to import
  ///
  /// In en, this message translates to:
  /// **'{count} didn’t make it'**
  String opmlImportMissingTitle(int count);

  /// No description provided for @commonPlayed.
  ///
  /// In en, this message translates to:
  /// **'Played'**
  String get commonPlayed;

  /// No description provided for @commonClear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get commonClear;

  /// No description provided for @commonUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get commonUpdate;

  /// Compact time, like "2h 25m"
  ///
  /// In en, this message translates to:
  /// **'{hours}h {minutes}m'**
  String durationHoursMinutes(int hours, int minutes);

  /// No description provided for @durationHours.
  ///
  /// In en, this message translates to:
  /// **'{hours}h'**
  String durationHours(int hours);

  /// No description provided for @durationMinutes.
  ///
  /// In en, this message translates to:
  /// **'{minutes}m'**
  String durationMinutes(int minutes);

  /// No description provided for @durationSeconds.
  ///
  /// In en, this message translates to:
  /// **'{seconds}s'**
  String durationSeconds(int seconds);

  /// Time left in an episode, like "34m left"
  ///
  /// In en, this message translates to:
  /// **'{time} left'**
  String durationLeft(String time);

  /// No description provided for @favoritesTitle.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get favoritesTitle;

  /// No description provided for @favoritesEmpty.
  ///
  /// In en, this message translates to:
  /// **'Tap the heart on an episode to keep it here.'**
  String get favoritesEmpty;

  /// No description provided for @changelogTitle.
  ///
  /// In en, this message translates to:
  /// **'What\'s new?!'**
  String get changelogTitle;

  /// No description provided for @changelogDismissButton.
  ///
  /// In en, this message translates to:
  /// **'Nice, got it'**
  String get changelogDismissButton;

  /// No description provided for @launchFailedTitle.
  ///
  /// In en, this message translates to:
  /// **'BunPod couldn\'t start.'**
  String get launchFailedTitle;

  /// No description provided for @launchFailedMessage.
  ///
  /// In en, this message translates to:
  /// **'Close it from the app switcher and open it again. We\'ve been alerted and are fixing it.'**
  String get launchFailedMessage;

  /// No description provided for @forceUpdateTitle.
  ///
  /// In en, this message translates to:
  /// **'A newer BunPod is waiting'**
  String get forceUpdateTitle;

  /// No description provided for @forceUpdateMessage.
  ///
  /// In en, this message translates to:
  /// **'Everything you saved is already on the other side.'**
  String get forceUpdateMessage;

  /// No description provided for @forceUpdateButton.
  ///
  /// In en, this message translates to:
  /// **'Update now'**
  String get forceUpdateButton;

  /// No description provided for @forceUpdateVersion.
  ///
  /// In en, this message translates to:
  /// **'Version {version}'**
  String forceUpdateVersion(String version);

  /// No description provided for @appUnavailableTitle.
  ///
  /// In en, this message translates to:
  /// **'BunPod is taking a short break'**
  String get appUnavailableTitle;

  /// No description provided for @appUnavailableMessage.
  ///
  /// In en, this message translates to:
  /// **'Back before your next episode ends.'**
  String get appUnavailableMessage;

  /// No description provided for @appUnavailableChecking.
  ///
  /// In en, this message translates to:
  /// **'Checking'**
  String get appUnavailableChecking;

  /// No description provided for @appUnavailableChip.
  ///
  /// In en, this message translates to:
  /// **'Maintenance'**
  String get appUnavailableChip;

  /// No description provided for @updateAvailableTitle.
  ///
  /// In en, this message translates to:
  /// **'BunPod just got better'**
  String get updateAvailableTitle;

  /// No description provided for @exploreTopCharts.
  ///
  /// In en, this message translates to:
  /// **'Top Charts'**
  String get exploreTopCharts;

  /// Sits right above the name of the picked country
  ///
  /// In en, this message translates to:
  /// **'Top Charts in'**
  String get exploreTopChartsIn;

  /// No description provided for @exploreCategoryTechnology.
  ///
  /// In en, this message translates to:
  /// **'Technology'**
  String get exploreCategoryTechnology;

  /// No description provided for @exploreCategoryNews.
  ///
  /// In en, this message translates to:
  /// **'News'**
  String get exploreCategoryNews;

  /// No description provided for @exploreCategoryComedy.
  ///
  /// In en, this message translates to:
  /// **'Comedy'**
  String get exploreCategoryComedy;

  /// No description provided for @exploreCategorySocietyCulture.
  ///
  /// In en, this message translates to:
  /// **'Society & Culture'**
  String get exploreCategorySocietyCulture;

  /// No description provided for @exploreCategoryTrueCrime.
  ///
  /// In en, this message translates to:
  /// **'True Crime'**
  String get exploreCategoryTrueCrime;

  /// No description provided for @exploreCategoryHistory.
  ///
  /// In en, this message translates to:
  /// **'History'**
  String get exploreCategoryHistory;

  /// No description provided for @exploreCategorySports.
  ///
  /// In en, this message translates to:
  /// **'Sports'**
  String get exploreCategorySports;

  /// No description provided for @exploreCategoryBusiness.
  ///
  /// In en, this message translates to:
  /// **'Business'**
  String get exploreCategoryBusiness;

  /// No description provided for @exploreCategoryEducation.
  ///
  /// In en, this message translates to:
  /// **'Education'**
  String get exploreCategoryEducation;

  /// No description provided for @exploreCategoryHealthFitness.
  ///
  /// In en, this message translates to:
  /// **'Health & Fitness'**
  String get exploreCategoryHealthFitness;

  /// No description provided for @exploreCategoryReligionSpirituality.
  ///
  /// In en, this message translates to:
  /// **'Religion & Spirituality'**
  String get exploreCategoryReligionSpirituality;

  /// No description provided for @exploreCategoryFiction.
  ///
  /// In en, this message translates to:
  /// **'Fiction'**
  String get exploreCategoryFiction;

  /// No description provided for @exploreCategoryScience.
  ///
  /// In en, this message translates to:
  /// **'Science'**
  String get exploreCategoryScience;

  /// No description provided for @exploreCategoryArts.
  ///
  /// In en, this message translates to:
  /// **'Arts'**
  String get exploreCategoryArts;

  /// No description provided for @exploreCategoryMusic.
  ///
  /// In en, this message translates to:
  /// **'Music'**
  String get exploreCategoryMusic;

  /// No description provided for @exploreCategoryTvFilm.
  ///
  /// In en, this message translates to:
  /// **'TV & Film'**
  String get exploreCategoryTvFilm;

  /// No description provided for @exploreCategoryLeisure.
  ///
  /// In en, this message translates to:
  /// **'Leisure'**
  String get exploreCategoryLeisure;

  /// No description provided for @exploreCategoryKidsFamily.
  ///
  /// In en, this message translates to:
  /// **'Kids & Family'**
  String get exploreCategoryKidsFamily;

  /// No description provided for @exploreCategoryGovernment.
  ///
  /// In en, this message translates to:
  /// **'Government'**
  String get exploreCategoryGovernment;

  /// No description provided for @exploreRegionTitle.
  ///
  /// In en, this message translates to:
  /// **'Region'**
  String get exploreRegionTitle;

  /// No description provided for @exploreRegionSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search countries'**
  String get exploreRegionSearchHint;

  /// No description provided for @exploreRegionEmpty.
  ///
  /// In en, this message translates to:
  /// **'No country matches that.'**
  String get exploreRegionEmpty;

  /// No description provided for @exploreRegionChange.
  ///
  /// In en, this message translates to:
  /// **'Change region'**
  String get exploreRegionChange;

  /// No description provided for @exploreLinkCardTitle.
  ///
  /// In en, this message translates to:
  /// **'Add this link'**
  String get exploreLinkCardTitle;

  /// No description provided for @exploreSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search shows and hosts'**
  String get exploreSearchHint;

  /// No description provided for @exploreSearchEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shows match that.'**
  String get exploreSearchEmpty;

  /// No description provided for @exploreSearchIdle.
  ///
  /// In en, this message translates to:
  /// **'Find your next show.'**
  String get exploreSearchIdle;

  /// No description provided for @exploreSeeAll.
  ///
  /// In en, this message translates to:
  /// **'See all'**
  String get exploreSeeAll;

  /// No description provided for @exploreAddByLink.
  ///
  /// In en, this message translates to:
  /// **'Add by link'**
  String get exploreAddByLink;

  /// No description provided for @exploreChartFailed.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t load these shows.'**
  String get exploreChartFailed;

  /// No description provided for @exploreChartEmpty.
  ///
  /// In en, this message translates to:
  /// **'No shows here in this region yet.'**
  String get exploreChartEmpty;

  /// Sits right above the name of the picked country
  ///
  /// In en, this message translates to:
  /// **'Pick from top charts in'**
  String get onboardingHeader;

  /// No description provided for @welcomeTitle.
  ///
  /// In en, this message translates to:
  /// **'Podcasts, meet expression.'**
  String get welcomeTitle;

  /// No description provided for @welcomeMessage.
  ///
  /// In en, this message translates to:
  /// **'Pick a few shows and press play.'**
  String get welcomeMessage;

  /// Keep the <link> tags, they make the words inside tappable
  ///
  /// In en, this message translates to:
  /// **'By continuing you agree to the <link>{terms}</link> and <link>{privacy}</link>.'**
  String welcomeLegal(String terms, String privacy);

  /// No description provided for @welcomeLegalTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms'**
  String get welcomeLegalTerms;

  /// No description provided for @welcomeLegalPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get welcomeLegalPrivacy;

  /// No description provided for @welcomeButton.
  ///
  /// In en, this message translates to:
  /// **'Start listening'**
  String get welcomeButton;

  /// No description provided for @subscriptionsTitle.
  ///
  /// In en, this message translates to:
  /// **'Subscriptions'**
  String get subscriptionsTitle;

  /// No description provided for @subscriptionsEmpty.
  ///
  /// In en, this message translates to:
  /// **'No subscriptions yet'**
  String get subscriptionsEmpty;

  /// No description provided for @subscriptionsSubscribe.
  ///
  /// In en, this message translates to:
  /// **'Subscribe'**
  String get subscriptionsSubscribe;

  /// No description provided for @subscriptionsSubscribed.
  ///
  /// In en, this message translates to:
  /// **'Subscribed'**
  String get subscriptionsSubscribed;

  /// No description provided for @subscriptionsUnsubscribe.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribe'**
  String get subscriptionsUnsubscribe;

  /// No description provided for @subscriptionsResubscribedTo.
  ///
  /// In en, this message translates to:
  /// **'Resubscribed to {show}'**
  String subscriptionsResubscribedTo(String show);

  /// No description provided for @subscriptionsUnsubscribedFrom.
  ///
  /// In en, this message translates to:
  /// **'Unsubscribed from {show}'**
  String subscriptionsUnsubscribedFrom(String show);

  /// No description provided for @feedAllTab.
  ///
  /// In en, this message translates to:
  /// **'All'**
  String get feedAllTab;

  /// No description provided for @feedToday.
  ///
  /// In en, this message translates to:
  /// **'Today'**
  String get feedToday;

  /// No description provided for @feedYesterday.
  ///
  /// In en, this message translates to:
  /// **'Yesterday'**
  String get feedYesterday;

  /// No description provided for @feedPickShows.
  ///
  /// In en, this message translates to:
  /// **'Pick some shows'**
  String get feedPickShows;

  /// No description provided for @feedExploreTooltip.
  ///
  /// In en, this message translates to:
  /// **'Explore'**
  String get feedExploreTooltip;

  /// No description provided for @feedMenuTooltip.
  ///
  /// In en, this message translates to:
  /// **'Menu'**
  String get feedMenuTooltip;

  /// No description provided for @feedSyncLine1.
  ///
  /// In en, this message translates to:
  /// **'Googling…'**
  String get feedSyncLine1;

  /// No description provided for @feedSyncLine2.
  ///
  /// In en, this message translates to:
  /// **'Fluttering…'**
  String get feedSyncLine2;

  /// No description provided for @feedSyncLine3.
  ///
  /// In en, this message translates to:
  /// **'Bunning…'**
  String get feedSyncLine3;

  /// No description provided for @feedSyncLine4.
  ///
  /// In en, this message translates to:
  /// **'Morphing…'**
  String get feedSyncLine4;

  /// No description provided for @feedSyncLine5.
  ///
  /// In en, this message translates to:
  /// **'Springing…'**
  String get feedSyncLine5;

  /// No description provided for @feedSyncLine6.
  ///
  /// In en, this message translates to:
  /// **'Squishing…'**
  String get feedSyncLine6;

  /// No description provided for @feedSyncLine7.
  ///
  /// In en, this message translates to:
  /// **'Wiggling…'**
  String get feedSyncLine7;

  /// No description provided for @feedSyncLine8.
  ///
  /// In en, this message translates to:
  /// **'Blooming…'**
  String get feedSyncLine8;

  /// No description provided for @feedSyncLine9.
  ///
  /// In en, this message translates to:
  /// **'Tuning in…'**
  String get feedSyncLine9;

  /// No description provided for @feedSyncLine10.
  ///
  /// In en, this message translates to:
  /// **'Mic check…'**
  String get feedSyncLine10;

  /// No description provided for @feedSyncLine11.
  ///
  /// In en, this message translates to:
  /// **'Rewinding…'**
  String get feedSyncLine11;

  /// No description provided for @feedSyncLine12.
  ///
  /// In en, this message translates to:
  /// **'Buffering…'**
  String get feedSyncLine12;

  /// No description provided for @feedSyncLine13.
  ///
  /// In en, this message translates to:
  /// **'Recording…'**
  String get feedSyncLine13;

  /// No description provided for @feedSyncLine14.
  ///
  /// In en, this message translates to:
  /// **'Listening…'**
  String get feedSyncLine14;

  /// No description provided for @commonPaste.
  ///
  /// In en, this message translates to:
  /// **'Paste'**
  String get commonPaste;

  /// No description provided for @commonSomethingWentWrongTryLater.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong. Try again in a bit.'**
  String get commonSomethingWentWrongTryLater;

  /// No description provided for @menuLibrarySection.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get menuLibrarySection;

  /// No description provided for @menuSwitchingSection.
  ///
  /// In en, this message translates to:
  /// **'Switching apps?'**
  String get menuSwitchingSection;

  /// No description provided for @menuPreferencesSection.
  ///
  /// In en, this message translates to:
  /// **'Preferences'**
  String get menuPreferencesSection;

  /// No description provided for @menuSupportSection.
  ///
  /// In en, this message translates to:
  /// **'Support'**
  String get menuSupportSection;

  /// No description provided for @menuLegalSection.
  ///
  /// In en, this message translates to:
  /// **'Legal'**
  String get menuLegalSection;

  /// No description provided for @menuTheme.
  ///
  /// In en, this message translates to:
  /// **'Theme'**
  String get menuTheme;

  /// No description provided for @menuThemeSystem.
  ///
  /// In en, this message translates to:
  /// **'System'**
  String get menuThemeSystem;

  /// No description provided for @menuThemeLight.
  ///
  /// In en, this message translates to:
  /// **'Light'**
  String get menuThemeLight;

  /// No description provided for @menuThemeDark.
  ///
  /// In en, this message translates to:
  /// **'Dark'**
  String get menuThemeDark;

  /// No description provided for @menuSuggestFeature.
  ///
  /// In en, this message translates to:
  /// **'Suggest a feature'**
  String get menuSuggestFeature;

  /// No description provided for @menuReportIssue.
  ///
  /// In en, this message translates to:
  /// **'Report an issue'**
  String get menuReportIssue;

  /// No description provided for @menuTerms.
  ///
  /// In en, this message translates to:
  /// **'Terms of Service'**
  String get menuTerms;

  /// No description provided for @menuPrivacy.
  ///
  /// In en, this message translates to:
  /// **'Privacy Policy'**
  String get menuPrivacy;

  /// No description provided for @menuMoveInTitle.
  ///
  /// In en, this message translates to:
  /// **'Move in'**
  String get menuMoveInTitle;

  /// No description provided for @menuMoveInSubtitle.
  ///
  /// In en, this message translates to:
  /// **'From another app'**
  String get menuMoveInSubtitle;

  /// No description provided for @menuMoveOutTitle.
  ///
  /// In en, this message translates to:
  /// **'Move out'**
  String get menuMoveOutTitle;

  /// No description provided for @menuMoveOutSubtitle.
  ///
  /// In en, this message translates to:
  /// **'To another app'**
  String get menuMoveOutSubtitle;

  /// The maker's name comes right after it
  ///
  /// In en, this message translates to:
  /// **'Crafted by'**
  String get menuCraftedBy;

  /// No description provided for @developerPitch.
  ///
  /// In en, this message translates to:
  /// **'Want your app built with this much care? Let\'s work together.'**
  String get developerPitch;

  /// No description provided for @developerFollowOnX.
  ///
  /// In en, this message translates to:
  /// **'Follow on X'**
  String get developerFollowOnX;

  /// No description provided for @developerPortfolio.
  ///
  /// In en, this message translates to:
  /// **'Check my works'**
  String get developerPortfolio;

  /// No description provided for @developerCopyEmail.
  ///
  /// In en, this message translates to:
  /// **'Copy my email'**
  String get developerCopyEmail;

  /// No description provided for @developerEmailCopied.
  ///
  /// In en, this message translates to:
  /// **'{email} copied'**
  String developerEmailCopied(String email);

  /// No description provided for @addLinkTitle.
  ///
  /// In en, this message translates to:
  /// **'Add by link'**
  String get addLinkTitle;

  /// No description provided for @addLinkMessage.
  ///
  /// In en, this message translates to:
  /// **'Got an RSS link? Paste it here.\nWorks for private shows too.'**
  String get addLinkMessage;

  /// No description provided for @addLinkButton.
  ///
  /// In en, this message translates to:
  /// **'Add show'**
  String get addLinkButton;

  /// No description provided for @addLinkNothingToPaste.
  ///
  /// In en, this message translates to:
  /// **'Nothing to paste. Copy the RSS link first.'**
  String get addLinkNothingToPaste;

  /// No description provided for @addLinkHelpTitle.
  ///
  /// In en, this message translates to:
  /// **'Where do I find it?'**
  String get addLinkHelpTitle;

  /// No description provided for @addLinkHelpPaidTitle.
  ///
  /// In en, this message translates to:
  /// **'Paid or members only show'**
  String get addLinkHelpPaidTitle;

  /// No description provided for @addLinkHelpPaidText.
  ///
  /// In en, this message translates to:
  /// **'Look for “RSS link” where you pay for it, like Patreon.'**
  String get addLinkHelpPaidText;

  /// No description provided for @addLinkHelpWebsiteTitle.
  ///
  /// In en, this message translates to:
  /// **'Show’s own website'**
  String get addLinkHelpWebsiteTitle;

  /// No description provided for @addLinkHelpWebsiteText.
  ///
  /// In en, this message translates to:
  /// **'Look for an “RSS” button. Website link often works too.'**
  String get addLinkHelpWebsiteText;

  /// No description provided for @addLinkHelpPrivateTitle.
  ///
  /// In en, this message translates to:
  /// **'Keep private links to yourself'**
  String get addLinkHelpPrivateTitle;

  /// No description provided for @addLinkHelpPrivateText.
  ///
  /// In en, this message translates to:
  /// **'They stay on this phone and are left out of exports.'**
  String get addLinkHelpPrivateText;

  /// No description provided for @addLinkErrorNotLink.
  ///
  /// In en, this message translates to:
  /// **'That doesn\'t look like a link.'**
  String get addLinkErrorNotLink;

  /// No description provided for @addLinkErrorSingleEpisode.
  ///
  /// In en, this message translates to:
  /// **'That\'s a single episode. Paste the link of the whole show.'**
  String get addLinkErrorSingleEpisode;

  /// app is a name like Spotify or YouTube
  ///
  /// In en, this message translates to:
  /// **'{app} links don\'t work here. Try searching the show by its name.'**
  String addLinkErrorOtherApp(String app);

  /// No description provided for @addLinkErrorNoPodcast.
  ///
  /// In en, this message translates to:
  /// **'There\'s no podcast at this link. Make sure it\'s the RSS link.'**
  String get addLinkErrorNoPodcast;

  /// No description provided for @addLinkErrorNothingToPlay.
  ///
  /// In en, this message translates to:
  /// **'This link works, but there\'s nothing to play in it yet.'**
  String get addLinkErrorNothingToPlay;

  /// No description provided for @addLinkErrorTimeout.
  ///
  /// In en, this message translates to:
  /// **'This took too long. Try again in a bit.'**
  String get addLinkErrorTimeout;

  /// No description provided for @addLinkErrorNotSecure.
  ///
  /// In en, this message translates to:
  /// **'This link isn\'t secure, so we didn\'t open it.'**
  String get addLinkErrorNotSecure;

  /// No description provided for @addLinkErrorTooBig.
  ///
  /// In en, this message translates to:
  /// **'This is too big to be a podcast feed.'**
  String get addLinkErrorTooBig;

  /// No description provided for @addLinkErrorLocked.
  ///
  /// In en, this message translates to:
  /// **'This link is locked. It may have expired, so copy a fresh one.'**
  String get addLinkErrorLocked;

  /// No description provided for @addLinkErrorGone.
  ///
  /// In en, this message translates to:
  /// **'There\'s nothing at this link anymore.'**
  String get addLinkErrorGone;

  /// No description provided for @addLinkErrorWebsite.
  ///
  /// In en, this message translates to:
  /// **'The website had a problem. Try again in a bit.'**
  String get addLinkErrorWebsite;

  /// No description provided for @addLinkErrorUnreachable.
  ///
  /// In en, this message translates to:
  /// **'Couldn\'t open this link. Check it and your internet.'**
  String get addLinkErrorUnreachable;

  /// No description provided for @onboardingImport.
  ///
  /// In en, this message translates to:
  /// **'Import'**
  String get onboardingImport;

  /// No description provided for @onboardingFollowButton.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =0{Pick a show to continue} one{Follow {count} show} other{Follow {count} shows}}'**
  String onboardingFollowButton(int count);

  /// No description provided for @commonLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading'**
  String get commonLoading;

  /// No description provided for @commonUntitled.
  ///
  /// In en, this message translates to:
  /// **'Untitled'**
  String get commonUntitled;

  /// No description provided for @commonComingSoon.
  ///
  /// In en, this message translates to:
  /// **'Coming soon — stay tuned!'**
  String get commonComingSoon;

  /// No description provided for @commonReadMore.
  ///
  /// In en, this message translates to:
  /// **'Read more'**
  String get commonReadMore;

  /// No description provided for @commonShowCover.
  ///
  /// In en, this message translates to:
  /// **'Show cover'**
  String get commonShowCover;

  /// No description provided for @commonCloseCover.
  ///
  /// In en, this message translates to:
  /// **'Close cover'**
  String get commonCloseCover;

  /// No description provided for @errorViewTitle.
  ///
  /// In en, this message translates to:
  /// **'Something went wrong'**
  String get errorViewTitle;

  /// No description provided for @errorViewMessage.
  ///
  /// In en, this message translates to:
  /// **'Restarting the app should fix it.'**
  String get errorViewMessage;

  /// No description provided for @supportEmailSubject.
  ///
  /// In en, this message translates to:
  /// **'Something feels off in BunPod'**
  String get supportEmailSubject;

  /// No description provided for @supportNoMailApp.
  ///
  /// In en, this message translates to:
  /// **'No mail app. Write to {email}'**
  String supportNoMailApp(String email);

  /// No description provided for @playerSectionNotes.
  ///
  /// In en, this message translates to:
  /// **'Notes'**
  String get playerSectionNotes;

  /// No description provided for @playerSectionChapters.
  ///
  /// In en, this message translates to:
  /// **'Chapters'**
  String get playerSectionChapters;

  /// No description provided for @playerSectionPeople.
  ///
  /// In en, this message translates to:
  /// **'People'**
  String get playerSectionPeople;

  /// No description provided for @playerSectionTranscript.
  ///
  /// In en, this message translates to:
  /// **'Transcript'**
  String get playerSectionTranscript;

  /// Name of the Android notification channel, shown in system settings
  ///
  /// In en, this message translates to:
  /// **'Playback'**
  String get playerNotificationChannel;

  /// No description provided for @playerEpisodeDetails.
  ///
  /// In en, this message translates to:
  /// **'Episode details'**
  String get playerEpisodeDetails;

  /// No description provided for @playerPlay.
  ///
  /// In en, this message translates to:
  /// **'Play'**
  String get playerPlay;

  /// No description provided for @playerPause.
  ///
  /// In en, this message translates to:
  /// **'Pause'**
  String get playerPause;

  /// Button that scrolls the transcript back to the line being spoken
  ///
  /// In en, this message translates to:
  /// **'Back to now'**
  String get playerBackToNow;

  /// No description provided for @playerNotesEmpty.
  ///
  /// In en, this message translates to:
  /// **'This episode has no notes'**
  String get playerNotesEmpty;

  /// No description provided for @playerEpisodeNumber.
  ///
  /// In en, this message translates to:
  /// **'Episode {number}'**
  String playerEpisodeNumber(String number);

  /// No description provided for @playerPeopleEmpty.
  ///
  /// In en, this message translates to:
  /// **'This episode lists no people'**
  String get playerPeopleEmpty;

  /// No description provided for @playerChaptersFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the chapters'**
  String get playerChaptersFailed;

  /// No description provided for @playerChaptersLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading chapters'**
  String get playerChaptersLoading;

  /// No description provided for @playerChaptersEmpty.
  ///
  /// In en, this message translates to:
  /// **'This episode has no chapters'**
  String get playerChaptersEmpty;

  /// No description provided for @playerTranscriptFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not load the transcript'**
  String get playerTranscriptFailed;

  /// No description provided for @playerTranscriptLoading.
  ///
  /// In en, this message translates to:
  /// **'Loading transcript'**
  String get playerTranscriptLoading;

  /// No description provided for @playerTranscriptEmpty.
  ///
  /// In en, this message translates to:
  /// **'This episode has no transcript'**
  String get playerTranscriptEmpty;

  /// No description provided for @menuLanguage.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get menuLanguage;

  /// A language's name in this language. Add a case for each language the app speaks
  ///
  /// In en, this message translates to:
  /// **'{code, select, en{English} es{Spanish} tr{Turkish} other{{code}}}'**
  String languageName(String code);
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'tr'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'tr':
      return AppLocalizationsTr();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
