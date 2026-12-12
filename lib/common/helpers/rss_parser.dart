import 'dart:isolate';

import 'package:bunpod/bunpod.dart';
import 'package:xml/xml.dart';

class ParsedFeed {
  const ParsedFeed({
    this.title,
    this.author,
    this.description,
    this.image,
    this.language,
    this.blocked = false,
    this.episodes = const [],
  });

  final String? title;
  final String? author;
  final String? description;
  final String? image;
  final String? language;

  // asks apps not to list it, private ones do this
  final bool blocked;
  final List<Episode> episodes;
}

class RssParser {
  const RssParser._();

  // big feeds freeze the screen otherwise
  static Future<ParsedFeed> parseInBackground(String xml) {
    return Isolate.run(() {
      return parse(xml);
    });
  }

  static ParsedFeed parse(String xml) {
    final XmlElement root = XmlDocument.parse(xml.trim()).rootElement;

    return root.name.local == 'feed' ? _atom(root) : _rss(root);
  }

  static ParsedFeed _rss(XmlElement root) {
    final XmlElement? channel = _child(root, 'channel');
    if (channel == null) return const ParsedFeed();

    final String? image =
        _url(_child(channel, 'itunes:image')?.getAttribute('href')) ??
        _url(_text(_child(channel, 'image'), 'url'));

    // people set on the show count for every episode without its own
    final List<Person>? hosts = _people(channel);

    final List<Episode> episodes = [];
    DateTime? newest;

    for (final XmlElement item in _children(channel, 'item')) {
      final XmlElement? enclosure = _child(item, 'enclosure');
      final String? audioUrl = _url(enclosure?.getAttribute('url'));
      final String? guid = _text(item, 'guid') ?? audioUrl;
      if (guid == null) continue;

      // An undated item sits with the one before it.
      final DateTime publishedAt =
          _date(_text(item, 'pubDate')) ?? newest ?? DateTime.now();
      newest = publishedAt;

      episodes.add(
        Episode(
          id: guid,
          title: _text(item, 'title') ?? _text(item, 'itunes:title'),
          description:
              _text(item, 'content:encoded') ??
              _text(item, 'description') ??
              _text(item, 'itunes:summary'),
          image:
              _url(_child(item, 'itunes:image')?.getAttribute('href')) ?? image,
          audioUrl: audioUrl,
          audioBytes: int.tryParse(enclosure?.getAttribute('length') ?? ''),
          duration: _duration(_text(item, 'itunes:duration')),
          publishedAt: publishedAt,
          number: int.tryParse(
            _text(item, 'itunes:episode') ??
                _text(item, 'podcast:episode') ??
                '',
          ),
          chapters: _chapters(item),
          chaptersUrl: _url(
            _child(item, 'podcast:chapters')?.getAttribute('url'),
          ),
          people: _people(item) ?? hosts,
          transcripts: _transcripts(item),
        ),
      );
    }

    return ParsedFeed(
      title: _text(channel, 'title'),
      author: _text(channel, 'itunes:author'),
      description:
          _text(channel, 'description') ?? _text(channel, 'itunes:summary'),
      image: image,
      language: _text(channel, 'language'),
      blocked: _text(channel, 'itunes:block')?.toLowerCase() == 'yes',
      episodes: episodes,
    );
  }

  static ParsedFeed _atom(XmlElement root) {
    final String? image =
        _url(_text(root, 'logo')) ?? _url(_text(root, 'icon'));

    final List<Episode> episodes = [];
    DateTime? newest;

    for (final XmlElement entry in _children(root, 'entry')) {
      final XmlElement? enclosure = _children(
        entry,
        'link',
      ).where((link) => link.getAttribute('rel') == 'enclosure').firstOrNull;
      final String? audioUrl = _url(enclosure?.getAttribute('href'));
      final String? guid = _text(entry, 'id') ?? audioUrl;
      if (guid == null) continue;

      final DateTime publishedAt =
          _date(_text(entry, 'published') ?? _text(entry, 'updated')) ??
          newest ??
          DateTime.now();
      newest = publishedAt;

      episodes.add(
        Episode(
          id: guid,
          title: _text(entry, 'title'),
          description: _text(entry, 'content') ?? _text(entry, 'summary'),
          image: image,
          audioUrl: audioUrl,
          audioBytes: int.tryParse(enclosure?.getAttribute('length') ?? ''),
          duration: _duration(_text(entry, 'itunes:duration')),
          publishedAt: publishedAt,
        ),
      );
    }

    return ParsedFeed(
      title: _text(root, 'title'),
      author: _text(_child(root, 'author'), 'name'),
      description: _text(root, 'subtitle'),
      image: image,
      language: root.getAttribute('xml:lang'),
      episodes: episodes,
    );
  }

  static List<Chapter>? _chapters(XmlElement item) {
    final XmlElement? list = _child(item, 'psc:chapters');
    if (list == null) return null;

    final List<Chapter> chapters = [];

    for (final XmlElement chapter in _children(list, 'psc:chapter')) {
      final int? start = _duration(chapter.getAttribute('start'));
      if (start == null) continue;

      chapters.add(
        Chapter(
          start: start,
          title: _attribute(chapter, 'title'),
          url: _url(chapter.getAttribute('href')),
          image: _url(chapter.getAttribute('image')),
        ),
      );
    }

    return chapters.isEmpty ? null : chapters;
  }

  static List<Person>? _people(XmlElement parent) {
    final List<Person> people = [];

    for (final XmlElement person in _children(parent, 'podcast:person')) {
      final String name = person.innerText.trim();
      if (name.isEmpty) continue;

      people.add(
        Person(
          name: name,
          role: _attribute(person, 'role')?.toLowerCase(),
          url: _url(person.getAttribute('href')),
          image: _url(person.getAttribute('img')),
        ),
      );
    }

    return people.isEmpty ? null : people;
  }

  static List<Transcript>? _transcripts(XmlElement item) {
    final List<Transcript> transcripts = [];

    for (final XmlElement transcript in _children(
      item,
      'podcast:transcript',
    )) {
      final String? url = _url(transcript.getAttribute('url'));
      if (url == null) continue;

      transcripts.add(
        Transcript(
          url: url,
          type: _attribute(transcript, 'type')?.toLowerCase(),
          language: _attribute(transcript, 'language'),
        ),
      );
    }

    return transcripts.isEmpty ? null : transcripts;
  }

  static String? _attribute(XmlElement element, String name) {
    final String? value = element.getAttribute(name)?.trim();

    return value == null || value.isEmpty ? null : value;
  }

  static Iterable<XmlElement> _children(XmlElement parent, String name) {
    return parent.childElements.where((child) => child.name.qualified == name);
  }

  static XmlElement? _child(XmlElement parent, String name) {
    return _children(parent, name).firstOrNull;
  }

  static String? _text(XmlElement? parent, String name) {
    if (parent == null) return null;

    final String? text = _child(parent, name)?.innerText.trim();

    return text == null || text.isEmpty ? null : text;
  }

  static String? _url(String? value) {
    final String? url = value?.trim();
    if (url == null) return null;

    return url.startsWith('https://') || url.startsWith('http://') ? url : null;
  }

  // HH:MM:SS, MM:SS or plain seconds.
  static int? _duration(String? value) {
    if (value == null) return null;

    int seconds = 0;
    for (final String part in value.split(':')) {
      final double? number = double.tryParse(part.trim());
      // "NaN" and "Infinity" parse as numbers but cannot be rounded
      if (number == null || !number.isFinite || number < 0) return null;

      seconds = seconds * 60 + number.round();
    }

    return seconds;
  }

  // RFC 822 as feeds really write it, falling back to ISO 8601.
  static DateTime? _date(String? value) {
    if (value == null) return null;

    final RegExpMatch? match = _rfc822.firstMatch(value);
    if (match == null) return DateTime.tryParse(value)?.toLocal();

    final int? month = _monthIndex[match[2]!.substring(0, 3).toLowerCase()];
    if (month == null) return null;

    int year = int.parse(match[3]!);
    if (year < 100) year += 2000;

    final DateTime utc = DateTime.utc(
      year,
      month,
      int.parse(match[1]!),
      int.parse(match[4]!),
      int.parse(match[5]!),
      int.parse(match[6] ?? '0'),
    );

    return utc.subtract(_offset(match[7])).toLocal();
  }

  static Duration _offset(String? zone) {
    if (zone == null) return Duration.zero;

    if (zone.startsWith('+') || zone.startsWith('-')) {
      final int sign = zone.startsWith('-') ? -1 : 1;
      final int hours = int.parse(zone.substring(1, 3));
      final int minutes = int.parse(zone.substring(3, 5));

      return Duration(minutes: sign * (hours * 60 + minutes));
    }

    return Duration(hours: _zones[zone.toUpperCase()] ?? 0);
  }

  static final RegExp _rfc822 = RegExp(
    r'(\d{1,2})\s+([A-Za-z]{3,})\.?\s+(\d{2,4})\s+'
    r'(\d{1,2}):(\d{2})(?::(\d{2}))?\s*([+-]\d{4}|[A-Za-z]{1,4})?',
  );

  static const Map<String, int> _monthIndex = {
    'jan': 1,
    'feb': 2,
    'mar': 3,
    'apr': 4,
    'may': 5,
    'jun': 6,
    'jul': 7,
    'aug': 8,
    'sep': 9,
    'oct': 10,
    'nov': 11,
    'dec': 12,
  };

  static const Map<String, int> _zones = {
    'EST': -5,
    'EDT': -4,
    'CST': -6,
    'CDT': -5,
    'MST': -7,
    'MDT': -6,
    'PST': -8,
    'PDT': -7,
  };
}
