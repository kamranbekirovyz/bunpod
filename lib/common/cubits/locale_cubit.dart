import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:material_ui/material_ui.dart';

class LocaleCubit extends Cubit<Locale> {
  LocaleCubit() : super(_initial()) {
    locator<PreferencesLocalData>().cacheLanguageCode(state.languageCode);
  }

  void set(Locale locale) {
    if (locale == state) return;

    emit(locale);
    locator<PreferencesLocalData>().cacheLanguageCode(locale.languageCode);
  }

  static Locale _initial() {
    final String? saved = locator<PreferencesLocalData>().languageCode;

    return AppLocales.of(saved) ?? AppLocales.device;
  }
}
