import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';

extension L10nX on BuildContext {
  AppLocalizations get l10n {
    return AppLocalizations.of(this);
  }

  // for widgets that can land outside the app, like the error view
  AppLocalizations get l10nOrDevice {
    return Localizations.of<AppLocalizations>(this, AppLocalizations) ??
        lookupAppLocalizations(AppLocales.device);
  }
}

// for places with no context: cubits, helpers, services
AppLocalizations get l10n {
  return lookupAppLocalizations(locator<LocaleCubit>().state);
}
