import 'package:bunpod/bunpod.dart';

extension DurationX on Duration {
  /// Compact remaining-time label, e.g. `2h 25m`, `34m`, `12s`.
  String remainingLabel(AppLocalizations l10n) {
    final int h = inHours;
    final int m = inMinutes.remainder(60);

    if (h > 0 && m > 0) return l10n.durationHoursMinutes(h, m);
    if (h > 0) return l10n.durationHours(h);
    if (m > 0) return l10n.durationMinutes(m);

    return l10n.durationSeconds(inSeconds);
  }

  // 13:43, or 1:02:03 from an hour on
  String get clockLabel {
    final int h = inHours;
    final String m = inMinutes.remainder(60).toString();
    final String s = inSeconds.remainder(60).toString().padLeft(2, '0');

    if (h > 0) return '$h:${m.padLeft(2, '0')}:$s';

    return '$m:$s';
  }
}
