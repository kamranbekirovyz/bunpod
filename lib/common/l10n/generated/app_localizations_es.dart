// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get commonDone => 'Listo';

  @override
  String get commonTryAgain => 'Reintentar';

  @override
  String get commonSomethingWentWrong => 'Algo salió mal.';

  @override
  String get commonThatDidntWork => 'Eso no funcionó';

  @override
  String get opmlExportIdleTitle => 'Tus programas son tuyos';

  @override
  String get opmlExportIdleMessage =>
      'Encajarán en cualquier app de podcasts. Sin rencores.';

  @override
  String get opmlExportIdlePrivateNote =>
      'Tus programas privados se quedan aquí.';

  @override
  String get opmlExportSaveButton => 'Guardar archivo OPML';

  @override
  String get opmlExportFailedMessage =>
      'No se pudo guardar el archivo. Puedes intentarlo otra vez sin problema.';

  @override
  String get opmlExportReadyTitle => 'Todo empacado';

  @override
  String opmlExportReadyMessage(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          'Tus $count programas están guardados. La puerta siempre está abierta.',
      one: 'Tu programa está guardado. La puerta siempre está abierta.',
    );
    return '$_temp0';
  }

  @override
  String get opmlExportEmptyTitle => 'Aún no hay nada que llevar';

  @override
  String get opmlExportEmptyMessage =>
      'Tu maleta está vacía. Sigue algunos programas y estarán listos para ir contigo a donde vayas.';

  @override
  String get opmlExportFindShowsButton => 'Buscar programas';

  @override
  String opmlImportShowsAdded(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count programas añadidos',
      one: '$count programa añadido',
    );
    return '$_temp0';
  }

  @override
  String opmlImportSummaryTitle(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Se mudaron $count programas',
      one: 'Se mudó $count programa',
      zero: 'Mmm, no llegó ninguno',
    );
    return '$_temp0';
  }

  @override
  String get opmlImportSummaryEmptyMessage =>
      'Ninguno de estos programas respondió. Revisa tu conexión e inténtalo de nuevo.';

  @override
  String get opmlImportSummaryMessage => 'Ya están en tu feed.';

  @override
  String opmlImportProgress(int done, int total) {
    return '$done de $total';
  }

  @override
  String get opmlImportMovingLine1 => 'Empacando tus programas…';

  @override
  String get opmlImportMovingLine2 => 'Cargando los más pesados…';

  @override
  String get opmlImportMovingLine3 => 'Quitando el polvo a episodios viejos…';

  @override
  String get opmlImportMovingLine4 => 'Buscando un buen sitio para cada uno…';

  @override
  String get opmlImportMovingLine5 => 'Conectando los altavoces…';

  @override
  String get opmlImportMovingLine6 => 'Poniendo el café…';

  @override
  String get opmlImportMovingLine7 => 'Ya casi se siente como en casa…';

  @override
  String get opmlImportMovingSemantics => 'Mudando programas';

  @override
  String get opmlImportUntitledShow => 'Programa sin título';

  @override
  String get opmlImportFailedMessage =>
      'Comprueba que sea el archivo que te dio tu app anterior al tocar «Exportar» y que tengas conexión. Puedes intentarlo otra vez sin problema.';

  @override
  String get opmlImportChooseFileButton => 'Elegir archivo';

  @override
  String get opmlImportIdleTitle => 'Múdate a BunPod';

  @override
  String get opmlImportIdleMessage =>
      'Exporta tus suscripciones desde tu antigua app de podcasts, esa que te gusta menos, importa el archivo aquí y relájate. Nosotros nos encargamos.';

  @override
  String get opmlImportHelpTitle => 'Espera, ¿qué archivo?';

  @override
  String get opmlImportHelpMessage =>
      'Busca «Exportar» en los ajustes de tu app anterior. Te dará un archivo pequeño (suele terminar en .opml) con todos tus programas. Ese es.';

  @override
  String get opmlImportChooseOpmlButton => 'Elegir archivo OPML';

  @override
  String get opmlImportTryAnotherFileButton => 'Probar con otro archivo';

  @override
  String opmlImportMissingTitle(int count) {
    return '$count no llegaron';
  }

  @override
  String get commonPlayed => 'Reproducido';

  @override
  String get commonClear => 'Borrar';

  @override
  String get commonUpdate => 'Actualizar';

  @override
  String durationHoursMinutes(int hours, int minutes) {
    return '$hours h $minutes min';
  }

  @override
  String durationHours(int hours) {
    return '$hours h';
  }

  @override
  String durationMinutes(int minutes) {
    return '$minutes min';
  }

  @override
  String durationSeconds(int seconds) {
    return '$seconds s';
  }

  @override
  String durationLeft(String time) {
    return 'Quedan $time';
  }

  @override
  String get favoritesTitle => 'Favoritos';

  @override
  String get favoritesEmpty =>
      'Toca el corazón de un episodio para guardarlo aquí.';

  @override
  String get changelogTitle => '¡¿Qué hay de nuevo?!';

  @override
  String get changelogDismissButton => 'Genial, entendido';

  @override
  String get launchFailedTitle => 'BunPod no pudo iniciarse.';

  @override
  String get launchFailedMessage =>
      'Ciérrala desde el selector de apps y ábrela de nuevo. Ya nos avisaron y lo estamos arreglando.';

  @override
  String get forceUpdateTitle => 'Te espera un BunPod más nuevo';

  @override
  String get forceUpdateMessage =>
      'Todo lo que guardaste ya está del otro lado.';

  @override
  String get forceUpdateButton => 'Actualizar ahora';

  @override
  String forceUpdateVersion(String version) {
    return 'Versión $version';
  }

  @override
  String get appUnavailableTitle => 'BunPod se está tomando un descanso';

  @override
  String get appUnavailableMessage =>
      'Volvemos antes de que termine tu próximo episodio.';

  @override
  String get appUnavailableChecking => 'Comprobando';

  @override
  String get appUnavailableChip => 'Mantenimiento';

  @override
  String get updateAvailableTitle => 'BunPod acaba de mejorar';

  @override
  String get exploreTopCharts => 'Lo más escuchado';

  @override
  String get exploreTopChartsIn => 'Lo más escuchado en';

  @override
  String get exploreCategoryTechnology => 'Tecnología';

  @override
  String get exploreCategoryNews => 'Noticias';

  @override
  String get exploreCategoryComedy => 'Comedia';

  @override
  String get exploreCategorySocietyCulture => 'Cultura y sociedad';

  @override
  String get exploreCategoryTrueCrime => 'Crímenes reales';

  @override
  String get exploreCategoryHistory => 'Historia';

  @override
  String get exploreCategorySports => 'Deportes';

  @override
  String get exploreCategoryBusiness => 'Negocios';

  @override
  String get exploreCategoryEducation => 'Educación';

  @override
  String get exploreCategoryHealthFitness => 'Salud y forma física';

  @override
  String get exploreCategoryReligionSpirituality => 'Religión y espiritualidad';

  @override
  String get exploreCategoryFiction => 'Ficción';

  @override
  String get exploreCategoryScience => 'Ciencia';

  @override
  String get exploreCategoryArts => 'Arte';

  @override
  String get exploreCategoryMusic => 'Música';

  @override
  String get exploreCategoryTvFilm => 'Cine y TV';

  @override
  String get exploreCategoryLeisure => 'Ocio';

  @override
  String get exploreCategoryKidsFamily => 'Niños y familia';

  @override
  String get exploreCategoryGovernment => 'Gobierno';

  @override
  String get exploreRegionTitle => 'Región';

  @override
  String get exploreRegionSearchHint => 'Buscar países';

  @override
  String get exploreRegionEmpty => 'Ningún país coincide.';

  @override
  String get exploreRegionChange => 'Cambiar región';

  @override
  String get exploreLinkCardTitle => 'Añadir este enlace';

  @override
  String get exploreSearchHint => 'Buscar programas y presentadores';

  @override
  String get exploreSearchEmpty => 'Ningún programa coincide.';

  @override
  String get exploreSearchIdle => 'Encuentra tu próximo programa.';

  @override
  String get exploreSeeAll => 'Ver todo';

  @override
  String get exploreAddByLink => 'Añadir por enlace';

  @override
  String get exploreChartFailed => 'No se pudieron cargar estos programas.';

  @override
  String get exploreChartEmpty => 'Aún no hay programas aquí en esta región.';

  @override
  String get onboardingHeader => 'Elige de lo más escuchado en';

  @override
  String get welcomeTitle => 'Podcasts, les presento la expresión.';

  @override
  String get welcomeMessage => 'Elige algunos programas y dale al play.';

  @override
  String welcomeLegal(String terms, String privacy) {
    return 'Al continuar aceptas los <link>$terms</link> y la <link>$privacy</link>.';
  }

  @override
  String get welcomeLegalTerms => 'Términos';

  @override
  String get welcomeLegalPrivacy => 'Política de privacidad';

  @override
  String get welcomeButton => 'Empezar a escuchar';

  @override
  String get subscriptionsTitle => 'Siguiendo';

  @override
  String get subscriptionsEmpty => 'Aún no sigues ningún programa';

  @override
  String get subscriptionsSubscribe => 'Seguir';

  @override
  String get subscriptionsSubscribed => 'Siguiendo';

  @override
  String get subscriptionsUnsubscribe => 'Dejar de seguir';

  @override
  String subscriptionsResubscribedTo(String show) {
    return 'Vuelves a seguir $show';
  }

  @override
  String subscriptionsUnsubscribedFrom(String show) {
    return 'Dejaste de seguir $show';
  }

  @override
  String get feedAllTab => 'Todo';

  @override
  String get feedToday => 'Hoy';

  @override
  String get feedYesterday => 'Ayer';

  @override
  String get feedPickShows => 'Elegir programas';

  @override
  String get feedExploreTooltip => 'Explorar';

  @override
  String get feedMenuTooltip => 'Menú';

  @override
  String get feedSyncLine1 => 'Googleando…';

  @override
  String get feedSyncLine2 => 'Aleteando…';

  @override
  String get feedSyncLine3 => 'Horneando…';

  @override
  String get feedSyncLine4 => 'Transformando…';

  @override
  String get feedSyncLine5 => 'Rebotando…';

  @override
  String get feedSyncLine6 => 'Estrujando…';

  @override
  String get feedSyncLine7 => 'Meneando…';

  @override
  String get feedSyncLine8 => 'Floreciendo…';

  @override
  String get feedSyncLine9 => 'Sintonizando…';

  @override
  String get feedSyncLine10 => 'Probando micro…';

  @override
  String get feedSyncLine11 => 'Rebobinando…';

  @override
  String get feedSyncLine12 => 'Cargando…';

  @override
  String get feedSyncLine13 => 'Grabando…';

  @override
  String get feedSyncLine14 => 'Escuchando…';

  @override
  String get commonPaste => 'Pegar';

  @override
  String get commonSomethingWentWrongTryLater =>
      'Algo salió mal. Inténtalo de nuevo en un rato.';

  @override
  String get menuLibrarySection => 'Biblioteca';

  @override
  String get menuSwitchingSection => '¿Cambias de app?';

  @override
  String get menuPreferencesSection => 'Preferencias';

  @override
  String get menuSupportSection => 'Ayuda';

  @override
  String get menuLegalSection => 'Legal';

  @override
  String get menuTheme => 'Tema';

  @override
  String get menuThemeSystem => 'Sistema';

  @override
  String get menuThemeLight => 'Claro';

  @override
  String get menuThemeDark => 'Oscuro';

  @override
  String get menuSuggestFeature => 'Sugerir una función';

  @override
  String get menuReportIssue => 'Informar de un problema';

  @override
  String get menuTerms => 'Términos del servicio';

  @override
  String get menuPrivacy => 'Política de privacidad';

  @override
  String get menuMoveInTitle => 'Mudarme aquí';

  @override
  String get menuMoveInSubtitle => 'Desde otra app';

  @override
  String get menuMoveOutTitle => 'Mudarme';

  @override
  String get menuMoveOutSubtitle => 'A otra app';

  @override
  String get menuCraftedBy => 'Hecho por';

  @override
  String get developerPitch =>
      '¿Quieres que tu app se haga con este cuidado? Trabajemos juntos.';

  @override
  String get developerFollowOnX => 'Seguir en X';

  @override
  String get developerPortfolio => 'Ver mis trabajos';

  @override
  String get developerCopyEmail => 'Copiar mi correo';

  @override
  String developerEmailCopied(String email) {
    return '$email copiado';
  }

  @override
  String get addLinkTitle => 'Añadir por enlace';

  @override
  String get addLinkMessage =>
      '¿Tienes un enlace RSS? Pégalo aquí.\nTambién sirve para programas privados.';

  @override
  String get addLinkButton => 'Añadir programa';

  @override
  String get addLinkNothingToPaste =>
      'No hay nada que pegar. Copia primero el enlace RSS.';

  @override
  String get addLinkHelpTitle => '¿Dónde lo encuentro?';

  @override
  String get addLinkHelpPaidTitle => 'Programa de pago o para miembros';

  @override
  String get addLinkHelpPaidText =>
      'Busca «enlace RSS» donde lo pagas, como Patreon.';

  @override
  String get addLinkHelpWebsiteTitle => 'La web del programa';

  @override
  String get addLinkHelpWebsiteText =>
      'Busca un botón «RSS». El enlace de la web también suele servir.';

  @override
  String get addLinkHelpPrivateTitle => 'No compartas los enlaces privados';

  @override
  String get addLinkHelpPrivateText =>
      'Se quedan en este teléfono y no se incluyen al exportar.';

  @override
  String get addLinkErrorNotLink => 'Eso no parece un enlace.';

  @override
  String get addLinkErrorSingleEpisode =>
      'Ese es un solo episodio. Pega el enlace del programa completo.';

  @override
  String addLinkErrorOtherApp(String app) {
    return 'Los enlaces de $app no funcionan aquí. Prueba a buscar el programa por su nombre.';
  }

  @override
  String get addLinkErrorNoPodcast =>
      'No hay ningún podcast en este enlace. Comprueba que sea el enlace RSS.';

  @override
  String get addLinkErrorNothingToPlay =>
      'El enlace funciona, pero aún no tiene nada que reproducir.';

  @override
  String get addLinkErrorTimeout =>
      'Esto tardó demasiado. Inténtalo de nuevo en un rato.';

  @override
  String get addLinkErrorNotSecure =>
      'Este enlace no es seguro, así que no lo abrimos.';

  @override
  String get addLinkErrorTooBig =>
      'Es demasiado grande para ser el feed de un podcast.';

  @override
  String get addLinkErrorLocked =>
      'Este enlace está bloqueado. Puede que haya caducado, así que copia uno nuevo.';

  @override
  String get addLinkErrorGone => 'Ya no hay nada en este enlace.';

  @override
  String get addLinkErrorWebsite =>
      'La web tuvo un problema. Inténtalo de nuevo en un rato.';

  @override
  String get addLinkErrorUnreachable =>
      'No se pudo abrir este enlace. Revísalo y comprueba tu conexión.';

  @override
  String get onboardingImport => 'Importar';

  @override
  String onboardingFollowButton(int count) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Seguir $count programas',
      one: 'Seguir $count programa',
      zero: 'Elige un programa para continuar',
    );
    return '$_temp0';
  }

  @override
  String get commonLoading => 'Cargando';

  @override
  String get commonUntitled => 'Sin título';

  @override
  String get commonComingSoon => 'Muy pronto, ¡atento!';

  @override
  String get commonReadMore => 'Leer más';

  @override
  String get commonShowCover => 'Ver portada';

  @override
  String get commonCloseCover => 'Cerrar portada';

  @override
  String get errorViewTitle => 'Algo salió mal';

  @override
  String get errorViewMessage => 'Reiniciar la app debería arreglarlo.';

  @override
  String get supportEmailSubject => 'Algo no va bien en BunPod';

  @override
  String supportNoMailApp(String email) {
    return 'No hay app de correo. Escribe a $email';
  }

  @override
  String get playerSectionNotes => 'Notas';

  @override
  String get playerSectionChapters => 'Capítulos';

  @override
  String get playerSectionPeople => 'Personas';

  @override
  String get playerSectionTranscript => 'Transcripción';

  @override
  String get playerNotificationChannel => 'Reproducción';

  @override
  String get playerEpisodeDetails => 'Detalles del episodio';

  @override
  String get playerPlay => 'Reproducir';

  @override
  String get playerPause => 'Pausar';

  @override
  String get playerBackToNow => 'Volver al momento';

  @override
  String get playerNotesEmpty => 'Este episodio no tiene notas';

  @override
  String playerEpisodeNumber(String number) {
    return 'Episodio $number';
  }

  @override
  String get playerPeopleEmpty => 'Este episodio no menciona a nadie';

  @override
  String get playerChaptersFailed => 'No se pudieron cargar los capítulos';

  @override
  String get playerChaptersLoading => 'Cargando capítulos';

  @override
  String get playerChaptersEmpty => 'Este episodio no tiene capítulos';

  @override
  String get playerTranscriptFailed => 'No se pudo cargar la transcripción';

  @override
  String get playerTranscriptLoading => 'Cargando transcripción';

  @override
  String get playerTranscriptEmpty => 'Este episodio no tiene transcripción';

  @override
  String get menuLanguage => 'Idioma';

  @override
  String languageName(String code) {
    String _temp0 = intl.Intl.selectLogic(
      code,
      {
        'en': 'Inglés',
        'es': 'Español',
        'tr': 'Turco',
        'other': '$code',
      },
    );
    return '$_temp0';
  }
}
