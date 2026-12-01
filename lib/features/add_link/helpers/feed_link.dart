import 'dart:convert';

import 'package:bunpod/bunpod.dart';
import 'package:crypto/crypto.dart';

abstract final class FeedLink {
  static final RegExp _schemed = RegExp(
    r'(?:https?|feed|itpc|pcast|podcast):\S+',
    caseSensitive: false,
  );
  static final RegExp _bare = RegExp(r'\S+\.\S+');
  static final RegExp _edges = RegExp(
    r'''^[<(\["'“‘]+|[>)\]"'”’,.;]+$''',
  );
  static final RegExp _audio = RegExp(
    r'\.(mp3|m4a|aac|ogg|opus|wav|mp4)$',
    caseSensitive: false,
  );

  static const Map<String, String> _otherApps = {
    'spotify.com': 'Spotify',
    'spotify.link': 'Spotify',
    'podcasts.apple.com': 'Apple Podcasts',
    'youtube.com': 'YouTube',
    'youtu.be': 'YouTube',
    'music.amazon.com': 'Amazon Music',
    'pca.st': 'Pocket Casts',
    'overcast.fm': 'Overcast',
  };

  static const Set<String> _secrets = {
    'auth',
    'token',
    'access_token',
    'key',
    'secret',
    'sig',
    'signature',
    'uid',
    'user',
    'password',
  };

  // not always right, some hide the secret in the path
  static bool looksPrivate(Uri uri) {
    if (uri.userInfo.isNotEmpty) return true;

    return uri.queryParametersAll.keys.any((key) {
      return _secrets.contains(key.toLowerCase());
    });
  }

  static bool isLink(String text) {
    return _schemed.matchAsPrefix(text.trim()) != null;
  }

  static Uri parse(String text) {
    // people also paste text around the link
    final String? found =
        _schemed.firstMatch(text)?.group(0) ?? _bare.firstMatch(text)?.group(0);

    final Uri? uri = found == null ? null : Uri.tryParse(_https(found));

    if (uri == null || !uri.host.contains('.')) {
      throw const FeedLinkException("That doesn't look like a link.");
    }

    if (_audio.hasMatch(uri.path)) {
      throw const FeedLinkException(
        "That's a single episode. Paste the link of the whole show.",
      );
    }

    final String? app = _appOf(uri.host);
    if (app != null) {
      throw FeedLinkException(
        "$app links don't work here. Try searching the show by its name.",
      );
    }

    return uri;
  }

  // negative, real ids are always positive
  static int idOf(String url) {
    final String hash = sha1.convert(utf8.encode(url)).toString();

    return -int.parse(hash.substring(0, 12), radix: 16) - 1;
  }

  static String _https(String found) {
    final String link = found
        .replaceAll(_edges, '')
        // feed:https://…
        .replaceFirst(RegExp(r'^feed:(?=https?:)', caseSensitive: false), '')
        .replaceFirst(
          RegExp(r'^(feed|itpc|pcast|podcast):(//)?', caseSensitive: false),
          'https://',
        );

    final bool ready = RegExp(
      r'^https?://',
      caseSensitive: false,
    ).hasMatch(link);

    return ready ? link : 'https://$link';
  }

  static String? _appOf(String host) {
    for (final MapEntry(:key, :value) in _otherApps.entries) {
      if (host == key || host.endsWith('.$key')) return value;
    }

    return null;
  }
}
