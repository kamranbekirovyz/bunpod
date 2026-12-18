import 'dart:ui';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

abstract final class AppLocales {
  static const Locale fallback = Locale('en');

  static const List<Locale> supported = AppLocalizations.supportedLocales;

  // material_ui has its own global delegates, the generated list points at
  // the flutter_localizations ones, which it doesn't read
  static const List<LocalizationsDelegate<dynamic>> delegates = [
    AppLocalizations.delegate,
    ...GlobalMaterialLocalizations.delegates,
  ];

  // the closest language to what the phone speaks, by its own priority list
  static Locale get device {
    return basicLocaleListResolution(
      PlatformDispatcher.instance.locales,
      // an unmatched phone gets the first one in this list
      [
        fallback,
        for (final Locale locale in supported)
          if (locale != fallback) locale,
      ],
    );
  }

  // each in its own language, so anyone finds theirs
  static const Map<String, String> names = {
    'en': 'English',
    'es': 'Español',
    'tr': 'Türkçe',
    'ru': 'Русский',
  };

  static String nameOf(Locale locale) {
    return names[locale.languageCode] ?? locale.languageCode;
  }

  static Locale? of(String? languageCode) {
    for (final Locale locale in supported) {
      if (locale.languageCode == languageCode) return locale;
    }

    return null;
  }
}
