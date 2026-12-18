import 'dart:convert';

import 'package:bunpod/bunpod.dart';
import 'package:material_ui/material_ui.dart';
import 'package:shared_preferences/shared_preferences.dart';

const String _lastEpisode = 'last_episode';
const String _themeMode = 'theme_mode';
const String _channelSeeds = 'channel_seeds';
const String _lastSeenVersion = 'last_seen_version';
const String _welcomed = 'welcomed';
const String _exploreRegion = 'explore_region';
const String _detailsOpened = 'details_opened';
const String _languageCode = 'language_code';

class PreferencesLocalData {
  const PreferencesLocalData({required this.sharedPreferences});

  final SharedPreferences sharedPreferences;

  Episode? get lastEpisode {
    final String? json = sharedPreferences.getString(_lastEpisode);
    if (json == null) return null;

    return Episode.fromJson(jsonDecode(json));
  }

  Future<void> cacheLastEpisode(Episode episode) {
    return sharedPreferences.setString(
      _lastEpisode,
      jsonEncode(episode.toJson()),
    );
  }

  ThemeMode get themeMode {
    final String? name = sharedPreferences.getString(_themeMode);

    return ThemeMode.values.asNameMap()[name] ?? .system;
  }

  Future<void> cacheThemeMode(ThemeMode mode) {
    return sharedPreferences.setString(_themeMode, mode.name);
  }

  Map<int, Color> get channelSeeds {
    final String? json = sharedPreferences.getString(_channelSeeds);
    if (json == null) return {};

    final Map<String, dynamic> seeds = jsonDecode(json);

    return {
      for (final MapEntry(:key, :value) in seeds.entries)
        int.parse(key): Color(value),
    };
  }

  Future<void> cacheChannelSeeds(Map<int, Color> seeds) {
    return sharedPreferences.setString(
      _channelSeeds,
      jsonEncode({
        for (final MapEntry(:key, :value) in seeds.entries)
          '$key': value.toARGB32(),
      }),
    );
  }

  /// The app version whose changelog the user last saw. Kept across sign
  /// outs, since it belongs to the install, not the account.
  String? get lastSeenVersion {
    return sharedPreferences.getString(_lastSeenVersion);
  }

  Future<void> cacheLastSeenVersion(String version) {
    return sharedPreferences.setString(_lastSeenVersion, version);
  }

  bool get welcomed {
    return sharedPreferences.getBool(_welcomed) ?? false;
  }

  Future<void> cacheWelcomed() {
    return sharedPreferences.setBool(_welcomed, true);
  }

  String? get exploreRegion {
    return sharedPreferences.getString(_exploreRegion);
  }

  Future<void> cacheExploreRegion(String code) {
    return sharedPreferences.setString(_exploreRegion, code);
  }

  /// Whether the player's details sheet was ever opened. Until then it peeks.
  bool get detailsOpened {
    return sharedPreferences.getBool(_detailsOpened) ?? false;
  }

  Future<void> cacheDetailsOpened() {
    return sharedPreferences.setBool(_detailsOpened, true);
  }

  String? get languageCode {
    return sharedPreferences.getString(_languageCode);
  }

  Future<void> cacheLanguageCode(String code) {
    return sharedPreferences.setString(_languageCode, code);
  }
}
