// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Turkish (`tr`).
class AppLocalizationsTr extends AppLocalizations {
  AppLocalizationsTr([String locale = 'tr']) : super(locale);

  @override
  String get commonDone => 'Bitti';

  @override
  String get commonTryAgain => 'Tekrar dene';

  @override
  String get commonSomethingWentWrong => 'Bir şeyler ters gitti.';

  @override
  String get commonThatDidntWork => 'Bu olmadı';

  @override
  String get opmlExportIdleTitle => 'Programların senindir';

  @override
  String get opmlExportIdleMessage =>
      'Her podcast uygulamasına uyarlar. Kırgınlık yok.';

  @override
  String get opmlExportIdlePrivateNote => 'Özel programların burada kalır.';

  @override
  String get opmlExportSaveButton => 'OPML dosyasını kaydet';

  @override
  String get opmlExportFailedMessage =>
      'Dosya kaydedilemedi. Tekrar denemende hiçbir sakınca yok.';

  @override
  String get opmlExportReadyTitle => 'Toplandı, hazır';

  @override
  String opmlExportReadyMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programın kaydedildi. Kapımız her zaman açık.',
      one: 'Programın kaydedildi. Kapımız her zaman açık.',
    );
    return '$_temp0';
  }

  @override
  String get opmlExportEmptyTitle => 'Henüz götürecek bir şey yok';

  @override
  String get opmlExportEmptyMessage =>
      'Çantan boş. Birkaç program takip et, gittiğin her yere seninle gelmeye hazır olsunlar.';

  @override
  String get opmlExportFindShowsButton => 'Program bul';

  @override
  String opmlImportShowsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count program eklendi',
      one: '$count program eklendi',
    );
    return '$_temp0';
  }

  @override
  String opmlImportSummaryTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count program taşındı',
      one: '$count program taşındı',
      zero: 'Hmm, hiçbiri gelmedi',
    );
    return '$_temp0';
  }

  @override
  String get opmlImportSummaryEmptyMessage =>
      'Bu programların hiçbiri yanıt vermedi. İnternetini kontrol edip tekrar dene.';

  @override
  String get opmlImportSummaryMessage => 'Artık akışında.';

  @override
  String opmlImportProgress(int done, int total) {
    return '$done / $total';
  }

  @override
  String get opmlImportMovingLine1 => 'Programların paketleniyor…';

  @override
  String get opmlImportMovingLine2 => 'Ağır olanlar taşınıyor…';

  @override
  String get opmlImportMovingLine3 => 'Eski bölümlerin tozu alınıyor…';

  @override
  String get opmlImportMovingLine4 => 'Her birine güzel bir yer bulunuyor…';

  @override
  String get opmlImportMovingLine5 => 'Hoparlörler takılıyor…';

  @override
  String get opmlImportMovingLine6 => 'Çay demleniyor…';

  @override
  String get opmlImportMovingLine7 => 'Neredeyse ev gibi oldu…';

  @override
  String get opmlImportMovingSemantics => 'Programlar taşınıyor';

  @override
  String get opmlImportUntitledShow => 'Adsız program';

  @override
  String get opmlImportFailedMessage =>
      'Bunun, eski uygulamanda “Dışa aktar”a bastığında aldığın dosya olduğundan ve internete bağlı olduğundan emin ol. Tekrar denemende hiçbir sakınca yok.';

  @override
  String get opmlImportChooseFileButton => 'Dosya seç';

  @override
  String get opmlImportIdleTitle => 'BunPod’a taşın';

  @override
  String get opmlImportIdleMessage =>
      'Takip ettiklerini o eski, pek de sevmediğin podcast uygulamasından dışa aktar, dosyayı buraya aktar ve arkana yaslan. Gerisi bizde.';

  @override
  String get opmlImportHelpTitle => 'Dur, hangi dosya?';

  @override
  String get opmlImportHelpMessage =>
      'Eski uygulamanın ayarlarında “Dışa aktar”ı ara. Sana içinde tüm programların olan küçük bir dosya verir (genelde .opml ile biter). İşte o.';

  @override
  String get opmlImportChooseOpmlButton => 'OPML dosyası seç';

  @override
  String get opmlImportTryAnotherFileButton => 'Başka dosya dene';

  @override
  String opmlImportMissingTitle(int count) {
    return '$count program gelemedi';
  }

  @override
  String get commonPlayed => 'Dinlendi';

  @override
  String get commonClear => 'Temizle';

  @override
  String get commonUpdate => 'Güncelle';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours sa $minutes dk';
  }

  @override
  String durationHours(int hours) {
    return '$hours sa';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes dk';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds sn';
  }

  @override
  String durationLeft(String time) {
    return '$time kaldı';
  }

  @override
  String get favoritesTitle => 'Favoriler';

  @override
  String get favoritesEmpty => 'Bir bölümü burada tutmak için kalbe dokun.';

  @override
  String get changelogTitle => 'Neler yeni?!';

  @override
  String get changelogDismissButton => 'Güzel, anladım';

  @override
  String get launchFailedTitle => 'BunPod açılamadı.';

  @override
  String get launchFailedMessage =>
      'Uygulama değiştiriciden kapatıp yeniden aç. Haberimiz oldu, düzeltiyoruz.';

  @override
  String get forceUpdateTitle => 'Daha yeni bir BunPod seni bekliyor';

  @override
  String get forceUpdateMessage => 'Kaydettiğin her şey zaten öbür tarafta.';

  @override
  String get forceUpdateButton => 'Şimdi güncelle';

  @override
  String forceUpdateVersion(String version) {
    return 'Sürüm $version';
  }

  @override
  String get appUnavailableTitle => 'BunPod kısa bir mola veriyor';

  @override
  String get appUnavailableMessage => 'Sıradaki bölümün bitmeden döneriz.';

  @override
  String get appUnavailableChecking => 'Kontrol ediliyor';

  @override
  String get appUnavailableChip => 'Bakım';

  @override
  String get updateAvailableTitle => 'BunPod daha da iyi oldu';

  @override
  String get exploreTopCharts => 'Üst Sıralar';

  @override
  String get exploreTopChartsIn => 'Üst sıralar';

  @override
  String get exploreCategoryTechnology => 'Teknoloji';

  @override
  String get exploreCategoryNews => 'Haberler';

  @override
  String get exploreCategoryComedy => 'Komedi';

  @override
  String get exploreCategorySocietyCulture => 'Toplum ve Kültür';

  @override
  String get exploreCategoryTrueCrime => 'Gerçek Suçlar';

  @override
  String get exploreCategoryHistory => 'Tarih';

  @override
  String get exploreCategorySports => 'Spor';

  @override
  String get exploreCategoryBusiness => 'İş';

  @override
  String get exploreCategoryEducation => 'Eğitim';

  @override
  String get exploreCategoryHealthFitness => 'Sağlık ve Fitness';

  @override
  String get exploreCategoryReligionSpirituality => 'Din ve Maneviyat';

  @override
  String get exploreCategoryFiction => 'Kurgu';

  @override
  String get exploreCategoryScience => 'Bilim';

  @override
  String get exploreCategoryArts => 'Sanat';

  @override
  String get exploreCategoryMusic => 'Müzik';

  @override
  String get exploreCategoryTvFilm => 'TV ve Film';

  @override
  String get exploreCategoryLeisure => 'Hobi';

  @override
  String get exploreCategoryKidsFamily => 'Çocuklar ve Aile';

  @override
  String get exploreCategoryGovernment => 'Devlet';

  @override
  String get exploreRegionTitle => 'Bölge';

  @override
  String get exploreRegionSearchHint => 'Ülke ara';

  @override
  String get exploreRegionEmpty => 'Buna uyan ülke yok.';

  @override
  String get exploreRegionChange => 'Bölgeyi değiştir';

  @override
  String get exploreLinkCardTitle => 'Bu bağlantıyı ekle';

  @override
  String get exploreSearchHint => 'Program ve sunucu ara';

  @override
  String get exploreSearchEmpty => 'Buna uyan program yok.';

  @override
  String get exploreSearchIdle => 'Sıradaki programını bul.';

  @override
  String get exploreSeeAll => 'Tümünü gör';

  @override
  String get exploreAddByLink => 'Bağlantıyla ekle';

  @override
  String get exploreChartFailed => 'Bu programlar yüklenemedi.';

  @override
  String get exploreChartEmpty => 'Bu bölgede henüz program yok.';

  @override
  String get onboardingHeader => 'Üst sıralardan seç';

  @override
  String get welcomeTitle => 'Podcast’ler, ifadeyle tanışın.';

  @override
  String get welcomeMessage => 'Birkaç program seç ve oynata bas.';

  @override
  String welcomeLegal(String terms, String privacy) {
    return 'Devam ederek <link>$terms</link> ile <link>$privacy</link> metinlerini kabul etmiş olursun.';
  }

  @override
  String get welcomeLegalTerms => 'Koşullar';

  @override
  String get welcomeLegalPrivacy => 'Gizlilik Politikası';

  @override
  String get welcomeButton => 'Dinlemeye başla';

  @override
  String get subscriptionsTitle => 'Takip Edilenler';

  @override
  String get subscriptionsEmpty => 'Henüz takip ettiğin program yok';

  @override
  String get subscriptionsSubscribe => 'Takip Et';

  @override
  String get subscriptionsSubscribed => 'Takip Ediliyor';

  @override
  String get subscriptionsUnsubscribe => 'Takibi Bırak';

  @override
  String subscriptionsResubscribedTo(String show) {
    return 'Yeniden takip ediyorsun: $show';
  }

  @override
  String subscriptionsUnsubscribedFrom(String show) {
    return 'Takibi bıraktın: $show';
  }

  @override
  String get feedAllTab => 'Tümü';

  @override
  String get feedToday => 'Bugün';

  @override
  String get feedYesterday => 'Dün';

  @override
  String get feedPickShows => 'Program seç';

  @override
  String get feedExploreTooltip => 'Keşfet';

  @override
  String get feedMenuTooltip => 'Menü';

  @override
  String get feedSyncLine1 => 'Google’lanıyor…';

  @override
  String get feedSyncLine2 => 'Kanat çırpılıyor…';

  @override
  String get feedSyncLine3 => 'Çörekleniyor…';

  @override
  String get feedSyncLine4 => 'Dönüşüyor…';

  @override
  String get feedSyncLine5 => 'Zıplıyor…';

  @override
  String get feedSyncLine6 => 'Sıkışıyor…';

  @override
  String get feedSyncLine7 => 'Kıpırdıyor…';

  @override
  String get feedSyncLine8 => 'Çiçek açıyor…';

  @override
  String get feedSyncLine9 => 'Frekans ayarlanıyor…';

  @override
  String get feedSyncLine10 => 'Mikrofon kontrolü…';

  @override
  String get feedSyncLine11 => 'Geri sarılıyor…';

  @override
  String get feedSyncLine12 => 'Yükleniyor…';

  @override
  String get feedSyncLine13 => 'Kaydediliyor…';

  @override
  String get feedSyncLine14 => 'Dinleniyor…';

  @override
  String get commonPaste => 'Yapıştır';

  @override
  String get commonSomethingWentWrongTryLater =>
      'Bir şeyler ters gitti. Biraz sonra tekrar dene.';

  @override
  String get menuLibrarySection => 'Kitaplık';

  @override
  String get menuSwitchingSection => 'Uygulama mı değiştiriyorsun?';

  @override
  String get menuPreferencesSection => 'Tercihler';

  @override
  String get menuSupportSection => 'Destek';

  @override
  String get menuLegalSection => 'Yasal';

  @override
  String get menuTheme => 'Tema';

  @override
  String get menuThemeSystem => 'Sistem';

  @override
  String get menuThemeLight => 'Açık';

  @override
  String get menuThemeDark => 'Koyu';

  @override
  String get menuSuggestFeature => 'Özellik öner';

  @override
  String get menuReportIssue => 'Sorun bildir';

  @override
  String get menuTerms => 'Hizmet Koşulları';

  @override
  String get menuPrivacy => 'Gizlilik Politikası';

  @override
  String get menuMoveInTitle => 'Buraya taşın';

  @override
  String get menuMoveInSubtitle => 'Başka uygulamadan';

  @override
  String get menuMoveOutTitle => 'Taşın';

  @override
  String get menuMoveOutSubtitle => 'Başka uygulamaya';

  @override
  String get menuCraftedBy => 'Tasarlayan';

  @override
  String get developerPitch =>
      'Uygulaman bu kadar özenle yapılsın ister misin? Birlikte çalışalım.';

  @override
  String get developerFollowOnX => 'X’te takip et';

  @override
  String get developerPortfolio => 'İşlerime göz at';

  @override
  String get developerCopyEmail => 'E-postamı kopyala';

  @override
  String developerEmailCopied(String email) {
    return '$email kopyalandı';
  }

  @override
  String get addLinkTitle => 'Bağlantıyla ekle';

  @override
  String get addLinkMessage =>
      'RSS bağlantın mı var? Buraya yapıştır.\nÖzel programlarda da çalışır.';

  @override
  String get addLinkButton => 'Programı ekle';

  @override
  String get addLinkNothingToPaste =>
      'Yapıştıracak bir şey yok. Önce RSS bağlantısını kopyala.';

  @override
  String get addLinkHelpTitle => 'Nerede bulurum?';

  @override
  String get addLinkHelpPaidTitle => 'Ücretli veya üyelere özel program';

  @override
  String get addLinkHelpPaidText =>
      'Ödeme yaptığın yerde, örneğin Patreon’da “RSS bağlantısı”nı ara.';

  @override
  String get addLinkHelpWebsiteTitle => 'Programın kendi sitesi';

  @override
  String get addLinkHelpWebsiteText =>
      '“RSS” düğmesini ara. Site bağlantısı da çoğu zaman işe yarar.';

  @override
  String get addLinkHelpPrivateTitle => 'Özel bağlantıları kendine sakla';

  @override
  String get addLinkHelpPrivateText =>
      'Bu telefonda kalırlar ve dışa aktarmaya dahil edilmezler.';

  @override
  String get addLinkErrorNotLink => 'Bu bir bağlantıya benzemiyor.';

  @override
  String get addLinkErrorSingleEpisode =>
      'Bu tek bir bölüm. Programın tamamının bağlantısını yapıştır.';

  @override
  String addLinkErrorOtherApp(String app) {
    return '$app bağlantıları burada çalışmaz. Programı adıyla aramayı dene.';
  }

  @override
  String get addLinkErrorNoPodcast =>
      'Bu bağlantıda podcast yok. RSS bağlantısı olduğundan emin ol.';

  @override
  String get addLinkErrorNothingToPlay =>
      'Bağlantı çalışıyor ama içinde henüz dinlenecek bir şey yok.';

  @override
  String get addLinkErrorTimeout =>
      'Bu çok uzun sürdü. Biraz sonra tekrar dene.';

  @override
  String get addLinkErrorNotSecure =>
      'Bu bağlantı güvenli değil, o yüzden açmadık.';

  @override
  String get addLinkErrorTooBig =>
      'Bu, bir podcast akışı olmak için fazla büyük.';

  @override
  String get addLinkErrorLocked =>
      'Bu bağlantı kilitli. Süresi dolmuş olabilir, yenisini kopyala.';

  @override
  String get addLinkErrorGone => 'Bu bağlantıda artık bir şey yok.';

  @override
  String get addLinkErrorWebsite =>
      'Sitede bir sorun çıktı. Biraz sonra tekrar dene.';

  @override
  String get addLinkErrorUnreachable =>
      'Bu bağlantı açılamadı. Bağlantıyı ve internetini kontrol et.';

  @override
  String get onboardingImport => 'İçe aktar';

  @override
  String onboardingFollowButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programı takip et',
      one: '$count programı takip et',
      zero: 'Devam etmek için bir program seç',
    );
    return '$_temp0';
  }

  @override
  String get commonLoading => 'Yükleniyor';

  @override
  String get commonUntitled => 'Adsız';

  @override
  String get commonComingSoon => 'Çok yakında, takipte kal!';

  @override
  String get commonReadMore => 'Devamını oku';

  @override
  String get commonShowCover => 'Kapağı göster';

  @override
  String get commonCloseCover => 'Kapağı kapat';

  @override
  String get errorViewTitle => 'Bir şeyler ters gitti';

  @override
  String get errorViewMessage => 'Uygulamayı yeniden başlatmak sorunu çözer.';

  @override
  String get supportEmailSubject => 'BunPod’da bir şeyler yolunda değil';

  @override
  String supportNoMailApp(String email) {
    return 'E-posta uygulaması yok. Şuraya yaz: $email';
  }

  @override
  String get playerSectionNotes => 'Notlar';

  @override
  String get playerSectionChapters => 'Kısımlar';

  @override
  String get playerSectionPeople => 'Kişiler';

  @override
  String get playerSectionTranscript => 'Döküm';

  @override
  String get playerNotificationChannel => 'Oynatma';

  @override
  String get playerEpisodeDetails => 'Bölüm ayrıntıları';

  @override
  String get playerPlay => 'Oynat';

  @override
  String get playerPause => 'Duraklat';

  @override
  String get playerBackToNow => 'Şu ana dön';

  @override
  String get playerNotesEmpty => 'Bu bölümün notu yok';

  @override
  String playerEpisodeNumber(String number) {
    return '$number. Bölüm';
  }

  @override
  String get playerPeopleEmpty => 'Bu bölümde kişi belirtilmemiş';

  @override
  String get playerChaptersFailed => 'Kısımlar yüklenemedi';

  @override
  String get playerChaptersLoading => 'Kısımlar yükleniyor';

  @override
  String get playerChaptersEmpty => 'Bu bölümün kısımları yok';

  @override
  String get playerTranscriptFailed => 'Döküm yüklenemedi';

  @override
  String get playerTranscriptLoading => 'Döküm yükleniyor';

  @override
  String get playerTranscriptEmpty => 'Bu bölümün dökümü yok';

  @override
  String get menuLanguage => 'Dil';

  @override
  String languageName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'en': 'İngilizce',
        'es': 'İspanyolca',
        'tr': 'Türkçe',
        'other': '$code',
      },
    );
    return '$_temp0';
  }
}
