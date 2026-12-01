import 'dart:convert';

import 'package:charset/charset.dart';

abstract final class FeedDecoder {
  static final RegExp _declared = RegExp(
    r'''<\?xml[^>]*encoding\s*=\s*["']([^"']+)["']''',
    caseSensitive: false,
  );
  static final RegExp _header = RegExp(
    r'''charset\s*=\s*["']?([\w:.-]+)''',
    caseSensitive: false,
  );

  static const Set<String> _latin = {
    'iso-8859-1',
    'iso8859-1',
    'latin1',
    'us-ascii',
    'ascii',
    'windows-1252',
    'cp1252',
  };

  static String decode(List<int> bytes, {String? contentType}) {
    if (_isUtf16(bytes)) return utf16.decode(bytes);

    // valid utf-8 is never something else by luck
    try {
      return utf8.decode(bytes);
    } on FormatException {
      return _decodeOther(bytes, contentType);
    }
  }

  static String _decodeOther(List<int> bytes, String? contentType) {
    final Encoding? encoding =
        _encodingOf(_header.firstMatch(contentType ?? '')?.group(1)) ??
        _encodingOf(_declared.firstMatch(_start(bytes))?.group(1));

    try {
      if (encoding != null) return encoding.decode(bytes);
    } catch (_) {
      // does not match what it says
    }

    return utf8.decode(bytes, allowMalformed: true);
  }

  static Encoding? _encodingOf(String? name) {
    final String? lower = name?.trim().toLowerCase();
    if (lower == null || lower == 'utf-8' || lower == 'utf8') return null;

    // browsers also read latin1 like this
    if (_latin.contains(lower)) return windows1252;

    return Charset.getByName(lower);
  }

  static String _start(List<int> bytes) {
    return latin1.decode(bytes.take(200).toList());
  }

  static bool _isUtf16(List<int> bytes) {
    if (bytes.length < 2) return false;

    return bytes[0] == 0xFF && bytes[1] == 0xFE ||
        bytes[0] == 0xFE && bytes[1] == 0xFF;
  }
}
