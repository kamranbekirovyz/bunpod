// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Russian (`ru`).
class AppLocalizationsRu extends AppLocalizations {
  AppLocalizationsRu([String locale = 'ru']) : super(locale);

  @override
  String get commonDone => 'Готово';

  @override
  String get commonTryAgain => 'Попробовать снова';

  @override
  String get commonSomethingWentWrong => 'Что-то пошло не так.';

  @override
  String get commonThatDidntWork => 'Не получилось';

  @override
  String get opmlExportIdleTitle => 'Твои подкасты принадлежат тебе';

  @override
  String get opmlExportIdleMessage =>
      'Они подойдут к любому приложению для подкастов. Без обид.';

  @override
  String get opmlExportIdlePrivateNote => 'Приватные подкасты останутся здесь.';

  @override
  String get opmlExportSaveButton => 'Сохранить файл OPML';

  @override
  String get opmlExportFailedMessage =>
      'Не удалось сохранить файл. Можно спокойно попробовать ещё раз.';

  @override
  String get opmlExportReadyTitle => 'Собрано и готово';

  @override
  String opmlExportReadyMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count подкастов сохранены. Дверь всегда открыта.',
      many: '$count подкастов сохранены. Дверь всегда открыта.',
      few: '$count подкаста сохранены. Дверь всегда открыта.',
      one: 'Твой подкаст сохранён. Дверь всегда открыта.',
    );
    return '$_temp0';
  }

  @override
  String get opmlExportEmptyTitle => 'Пока нечего забирать';

  @override
  String get opmlExportEmptyMessage =>
      'Сумка пуста. Подпишись на пару подкастов, и они будут готовы отправиться с тобой куда угодно.';

  @override
  String get opmlExportFindShowsButton => 'Найти подкасты';

  @override
  String opmlImportShowsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Добавлено $count подкастов',
      many: 'Добавлено $count подкастов',
      few: 'Добавлено $count подкаста',
      one: 'Добавлен $count подкаст',
    );
    return '$_temp0';
  }

  @override
  String opmlImportSummaryTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Переехало $count подкастов',
      many: 'Переехало $count подкастов',
      few: 'Переехало $count подкаста',
      one: 'Переехал $count подкаст',
      zero: 'Хм, никто не приехал',
    );
    return '$_temp0';
  }

  @override
  String get opmlImportSummaryEmptyMessage =>
      'Ни один из этих подкастов не ответил. Проверь интернет и попробуй снова.';

  @override
  String get opmlImportSummaryMessage => 'Теперь они в твоей ленте.';

  @override
  String opmlImportProgress(int done, int total) {
    return '$done из $total';
  }

  @override
  String get opmlImportMovingLine1 => 'Упаковываем твои подкасты…';

  @override
  String get opmlImportMovingLine2 => 'Несём самые тяжёлые…';

  @override
  String get opmlImportMovingLine3 => 'Сдуваем пыль со старых выпусков…';

  @override
  String get opmlImportMovingLine4 => 'Ищем каждому хорошее место…';

  @override
  String get opmlImportMovingLine5 => 'Подключаем колонки…';

  @override
  String get opmlImportMovingLine6 => 'Ставим чайник…';

  @override
  String get opmlImportMovingLine7 => 'Уже почти как дома…';

  @override
  String get opmlImportMovingSemantics => 'Переносим подкасты';

  @override
  String get opmlImportUntitledShow => 'Подкаст без названия';

  @override
  String get opmlImportFailedMessage =>
      'Убедись, что это файл, который старое приложение выдало по кнопке «Экспорт», и что интернет работает. Можно спокойно попробовать ещё раз.';

  @override
  String get opmlImportChooseFileButton => 'Выбрать файл';

  @override
  String get opmlImportIdleTitle => 'Переезжай в BunPod';

  @override
  String get opmlImportIdleMessage =>
      'Экспортируй подписки из старого, не самого любимого приложения для подкастов, импортируй файл сюда и расслабься. Дальше мы сами.';

  @override
  String get opmlImportHelpTitle => 'Стоп, какой файл?';

  @override
  String get opmlImportHelpMessage =>
      'Поищи «Экспорт» в настройках старого приложения. Оно выдаст небольшой файл (обычно с окончанием .opml) со всеми твоими подкастами. Он и нужен.';

  @override
  String get opmlImportChooseOpmlButton => 'Выбрать файл OPML';

  @override
  String get opmlImportTryAnotherFileButton => 'Попробовать другой файл';

  @override
  String opmlImportMissingTitle(int count) {
    return 'Не доехали: $count';
  }

  @override
  String get commonPlayed => 'Прослушано';

  @override
  String get commonClear => 'Очистить';

  @override
  String get commonUpdate => 'Обновить';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours ч $minutes мин';
  }

  @override
  String durationHours(int hours) {
    return '$hours ч';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes мин';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds с';
  }

  @override
  String durationLeft(String time) {
    return 'Осталось $time';
  }

  @override
  String get favoritesTitle => 'Избранное';

  @override
  String get favoritesEmpty =>
      'Нажми на сердечко у выпуска, чтобы сохранить его здесь.';

  @override
  String get changelogTitle => 'Что нового?!';

  @override
  String get changelogDismissButton => 'Отлично, понятно';

  @override
  String get launchFailedTitle => 'BunPod не смог запуститься.';

  @override
  String get launchFailedMessage =>
      'Закрой его в переключателе приложений и открой снова. Мы уже в курсе и чиним.';

  @override
  String get forceUpdateTitle => 'Тебя ждёт новый BunPod';

  @override
  String get forceUpdateMessage => 'Всё, что ты сохранил, уже на той стороне.';

  @override
  String get forceUpdateButton => 'Обновить сейчас';

  @override
  String forceUpdateVersion(String version) {
    return 'Версия $version';
  }

  @override
  String get appUnavailableTitle => 'BunPod взял небольшой перерыв';

  @override
  String get appUnavailableMessage =>
      'Вернёмся раньше, чем закончится твой следующий выпуск.';

  @override
  String get appUnavailableChecking => 'Проверяем';

  @override
  String get appUnavailableChip => 'Техработы';

  @override
  String get updateAvailableTitle => 'BunPod стал ещё лучше';

  @override
  String get exploreTopCharts => 'Топ-чарты';

  @override
  String get exploreTopChartsIn => 'Топ-чарты';

  @override
  String get exploreCategoryTechnology => 'Технологии';

  @override
  String get exploreCategoryNews => 'Новости';

  @override
  String get exploreCategoryComedy => 'Комедия';

  @override
  String get exploreCategorySocietyCulture => 'Общество и культура';

  @override
  String get exploreCategoryTrueCrime => 'Тру-крайм';

  @override
  String get exploreCategoryHistory => 'История';

  @override
  String get exploreCategorySports => 'Спорт';

  @override
  String get exploreCategoryBusiness => 'Бизнес';

  @override
  String get exploreCategoryEducation => 'Образование';

  @override
  String get exploreCategoryHealthFitness => 'Здоровье и фитнес';

  @override
  String get exploreCategoryReligionSpirituality => 'Религия и духовность';

  @override
  String get exploreCategoryFiction => 'Художественные';

  @override
  String get exploreCategoryScience => 'Наука';

  @override
  String get exploreCategoryArts => 'Искусство';

  @override
  String get exploreCategoryMusic => 'Музыка';

  @override
  String get exploreCategoryTvFilm => 'ТВ и кино';

  @override
  String get exploreCategoryLeisure => 'Досуг';

  @override
  String get exploreCategoryKidsFamily => 'Дети и семья';

  @override
  String get exploreCategoryGovernment => 'Государство';

  @override
  String get exploreRegionTitle => 'Регион';

  @override
  String get exploreRegionSearchHint => 'Поиск стран';

  @override
  String get exploreRegionEmpty => 'Такой страны не нашлось.';

  @override
  String get exploreRegionChange => 'Сменить регион';

  @override
  String get exploreLinkCardTitle => 'Добавить эту ссылку';

  @override
  String get exploreSearchHint => 'Поиск подкастов и ведущих';

  @override
  String get exploreSearchEmpty => 'Таких подкастов не нашлось.';

  @override
  String get exploreSearchIdle => 'Найди свой следующий подкаст.';

  @override
  String get exploreSeeAll => 'Смотреть все';

  @override
  String get exploreAddByLink => 'Добавить по ссылке';

  @override
  String get exploreChartFailed => 'Не удалось загрузить эти подкасты.';

  @override
  String get exploreChartEmpty => 'В этом регионе пока нет подкастов.';

  @override
  String get onboardingHeader => 'Выбери из топ-чартов';

  @override
  String get subscriptionsTitle => 'Подписки';

  @override
  String get subscriptionsEmpty => 'Подписок пока нет';

  @override
  String get subscriptionsSubscribe => 'Подписаться';

  @override
  String get subscriptionsSubscribed => 'В подписках';

  @override
  String get subscriptionsUnsubscribe => 'Отписаться';

  @override
  String subscriptionsResubscribedTo(String show) {
    return 'Подписка возвращена: $show';
  }

  @override
  String subscriptionsUnsubscribedFrom(String show) {
    return 'Подписка отменена: $show';
  }

  @override
  String get feedAllTab => 'Все';

  @override
  String get feedToday => 'Сегодня';

  @override
  String get feedYesterday => 'Вчера';

  @override
  String get feedPickShows => 'Выбрать подкасты';

  @override
  String get feedExploreTooltip => 'Обзор';

  @override
  String get feedMenuTooltip => 'Меню';

  @override
  String get feedRefreshing => 'Обновляем…';

  @override
  String get commonPaste => 'Вставить';

  @override
  String get commonSomethingWentWrongTryLater =>
      'Что-то пошло не так. Попробуй чуть позже.';

  @override
  String get menuLibrarySection => 'Медиатека';

  @override
  String get menuSwitchingSection => 'Меняешь приложение?';

  @override
  String get menuPreferencesSection => 'Настройки';

  @override
  String get menuSupportSection => 'Поддержка';

  @override
  String get menuLegalSection => 'Правовая информация';

  @override
  String get menuTheme => 'Тема';

  @override
  String get menuThemeSystem => 'Системная';

  @override
  String get menuThemeLight => 'Светлая';

  @override
  String get menuThemeDark => 'Тёмная';

  @override
  String get menuSuggestFeature => 'Предложить идею';

  @override
  String get menuReportIssue => 'Сообщить о проблеме';

  @override
  String get menuTerms => 'Условия использования';

  @override
  String get menuPrivacy => 'Политика конфиденциальности';

  @override
  String get menuMoveInTitle => 'Переехать сюда';

  @override
  String get menuMoveOutTitle => 'Переехать отсюда';

  @override
  String get menuCraftedBy => 'Автор';

  @override
  String get developerPitch =>
      'Хочешь, чтобы твоё приложение сделали так же тщательно? Давай поработаем вместе.';

  @override
  String get developerFollowOnX => 'Подписаться в X';

  @override
  String get developerPortfolio => 'Посмотреть мои работы';

  @override
  String get developerCopyEmail => 'Скопировать мою почту';

  @override
  String developerEmailCopied(String email) {
    return '$email скопирован';
  }

  @override
  String get addLinkTitle => 'Добавить по ссылке';

  @override
  String get addLinkMessage =>
      'Есть RSS-ссылка? Вставь её сюда.\nПриватные подкасты тоже подойдут.';

  @override
  String get addLinkButton => 'Добавить подкаст';

  @override
  String get addLinkNothingToPaste =>
      'Вставлять нечего. Сначала скопируй RSS-ссылку.';

  @override
  String get addLinkHelpTitle => 'Где её найти?';

  @override
  String get addLinkHelpPaidTitle =>
      'Платный подкаст или только для участников';

  @override
  String get addLinkHelpPaidText =>
      'Поищи «RSS-ссылку» там, где ты за него платишь, например на Patreon.';

  @override
  String get addLinkHelpWebsiteTitle => 'Сайт самого подкаста';

  @override
  String get addLinkHelpWebsiteText =>
      'Поищи кнопку «RSS». Ссылка на сайт тоже часто подходит.';

  @override
  String get addLinkHelpPrivateTitle => 'Не делись приватными ссылками';

  @override
  String get addLinkHelpPrivateText =>
      'Они остаются на этом телефоне и не попадают в экспорт.';

  @override
  String get addLinkErrorNotLink => 'Это не похоже на ссылку.';

  @override
  String get addLinkErrorSingleEpisode =>
      'Это один выпуск. Вставь ссылку на весь подкаст.';

  @override
  String addLinkErrorOtherApp(String app) {
    return 'Ссылки $app здесь не работают. Попробуй найти подкаст по названию.';
  }

  @override
  String get addLinkErrorNoPodcast =>
      'По этой ссылке нет подкаста. Убедись, что это RSS-ссылка.';

  @override
  String get addLinkErrorNothingToPlay =>
      'Ссылка работает, но слушать по ней пока нечего.';

  @override
  String get addLinkErrorTimeout =>
      'Это заняло слишком много времени. Попробуй чуть позже.';

  @override
  String get addLinkErrorNotSecure =>
      'Эта ссылка небезопасна, поэтому мы её не открыли.';

  @override
  String get addLinkErrorTooBig =>
      'Это слишком большой файл для ленты подкаста.';

  @override
  String get addLinkErrorLocked =>
      'Эта ссылка закрыта. Возможно, она устарела, скопируй новую.';

  @override
  String get addLinkErrorGone => 'По этой ссылке больше ничего нет.';

  @override
  String get addLinkErrorWebsite =>
      'На сайте возникла проблема. Попробуй чуть позже.';

  @override
  String get addLinkErrorUnreachable =>
      'Не удалось открыть ссылку. Проверь её и интернет.';

  @override
  String get onboardingImport => 'Импорт';

  @override
  String onboardingFollowButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Подписаться на $count подкастов',
      many: 'Подписаться на $count подкастов',
      few: 'Подписаться на $count подкаста',
      one: 'Подписаться на $count подкаст',
      zero: 'Выбери подкаст, чтобы продолжить',
    );
    return '$_temp0';
  }

  @override
  String get commonLoading => 'Загрузка';

  @override
  String get commonUntitled => 'Без названия';

  @override
  String get commonComingSoon => 'Скоро будет, оставайся на связи!';

  @override
  String get commonReadMore => 'Читать дальше';

  @override
  String get commonShowCover => 'Показать обложку';

  @override
  String get commonCloseCover => 'Закрыть обложку';

  @override
  String get errorViewTitle => 'Что-то пошло не так';

  @override
  String get errorViewMessage => 'Перезапуск приложения должен помочь.';

  @override
  String get supportEmailSubject => 'В BunPod что-то не так';

  @override
  String supportNoMailApp(String email) {
    return 'Нет почтового приложения. Напиши на $email';
  }

  @override
  String get playerSectionNotes => 'Заметки';

  @override
  String get playerSectionChapters => 'Главы';

  @override
  String get playerSectionPeople => 'Участники';

  @override
  String get playerSectionTranscript => 'Расшифровка';

  @override
  String get playerNotificationChannel => 'Воспроизведение';

  @override
  String get playerEpisodeDetails => 'Сведения о выпуске';

  @override
  String get playerPlay => 'Слушать';

  @override
  String get playerPause => 'Пауза';

  @override
  String get playerBackToNow => 'К текущему моменту';

  @override
  String get playerNotesEmpty => 'У этого выпуска нет заметок';

  @override
  String playerEpisodeNumber(String number) {
    return 'Выпуск $number';
  }

  @override
  String get playerPeopleEmpty => 'В этом выпуске участники не указаны';

  @override
  String get playerChaptersFailed => 'Не удалось загрузить главы';

  @override
  String get playerChaptersLoading => 'Загружаем главы';

  @override
  String get playerChaptersEmpty => 'Этот выпуск не разбит на главы';

  @override
  String get playerTranscriptFailed => 'Не удалось загрузить расшифровку';

  @override
  String get playerTranscriptLoading => 'Загружаем расшифровку';

  @override
  String get playerTranscriptEmpty => 'У этого выпуска нет расшифровки';

  @override
  String get menuLanguage => 'Язык';

  @override
  String languageName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'en': 'Английский',
        'es': 'Испанский',
        'tr': 'Турецкий',
        'ru': 'Русский',
        'other': '$code',
      },
    );
    return '$_temp0';
  }
}
