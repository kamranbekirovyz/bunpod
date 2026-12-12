import 'dart:convert';

import 'package:bunpod/bunpod.dart';

// Reads a transcript file, json, vtt or srt, into paragraphs.
abstract final class TranscriptParser {
  static final RegExp _blank = RegExp(r'\n[ \t]*\n');
  static final RegExp _timing = RegExp(
    r'(?:(\d+):)?(\d{1,2}):(\d{2})(?:[.,](\d{1,3}))?\s*-->',
  );
  static final RegExp _voice = RegExp(r'<v(?:\.[^\s>]*)?\s+([^>]+)>');
  static final RegExp _tag = RegExp(r'<[^>]*>');
  static final RegExp _named = RegExp(
    r"^([A-Z][\w.'-]*(?: [A-Z][\w.'-]*){0,2}):\s+(.+)$",
    dotAll: true,
  );
  static final RegExp _spaces = RegExp(r'\s+');
  static final RegExp _sentenceEnd = RegExp(r'''[.?!…]["'”’)]?$''');
  static final RegExp _joins = RegExp(r'''^[.,;:?!…)”’]''');

  // a paragraph closes at the first sentence end past this many letters
  static const int _enough = 220;
  static const int _tooLong = 700;

  static List<TranscriptLine> parse(String? file) {
    final String content = (file ?? '')
        .replaceAll('﻿', '')
        .replaceAll('\r\n', '\n')
        .replaceAll('\r', '\n')
        .trim();
    if (content.isEmpty) return const [];

    if (content.startsWith('{')) return _group(_json(content));
    if (content.contains('-->')) return _group(_cues(content));

    return const [];
  }

  static List<TranscriptLine> _json(String content) {
    final Object? body = jsonDecode(content);
    final Object? segments = body is Map<String, dynamic>
        ? body['segments']
        : null;
    if (segments is! List) return const [];

    final List<TranscriptLine> cues = [];

    for (final Object? segment in segments) {
      if (segment is! Map<String, dynamic>) continue;

      final Object? start = segment['startTime'];
      final Object? text = segment['body'];
      final Object? speaker = segment['speaker'];

      if (start is! num || !start.isFinite || start < 0) continue;
      if (text is! String || text.trim().isEmpty) continue;

      cues.add(
        TranscriptLine(
          start: Duration(milliseconds: (start * 1000).round()),
          text: text.trim(),
          speaker: speaker is String && speaker.trim().isNotEmpty
              ? speaker.trim()
              : null,
        ),
      );
    }

    return cues;
  }

  // vtt and srt, close enough to share
  static List<TranscriptLine> _cues(String content) {
    final List<TranscriptLine> cues = [];
    String? last;

    for (final String block in content.split(_blank)) {
      final List<String> rows = block.split('\n');
      final int at = rows.indexWhere((row) {
        return row.contains('-->');
      });
      if (at < 0) continue;

      final RegExpMatch? timing = _timing.firstMatch(rows[at]);
      if (timing == null) continue;

      final String raw = rows.sublist(at + 1).join(' ');
      String? speaker = _voice.firstMatch(raw)?.group(1)?.trim();
      String text = raw.replaceAll(_tag, '').replaceAll(_spaces, ' ').trim();

      // srt has no voice tag, the name is written in front
      final RegExpMatch? named = speaker == null
          ? _named.firstMatch(text)
          : null;

      if (named != null) {
        speaker = named.group(1);
        text = named.group(2)!.trim();
      }

      if (text.isEmpty) continue;

      // srt names a speaker once, the next captions are still theirs
      speaker = speaker == null || speaker.isEmpty ? last : speaker;
      last = speaker;

      cues.add(
        TranscriptLine(
          start: Duration(
            hours: int.parse(timing.group(1) ?? '0'),
            minutes: int.parse(timing.group(2)!),
            seconds: int.parse(timing.group(3)!),
            milliseconds: int.parse((timing.group(4) ?? '0').padRight(3, '0')),
          ),
          text: text,
          speaker: speaker,
        ),
      );
    }

    return cues;
  }

  // Files come as single words or caption-sized pieces, too small to read.
  static List<TranscriptLine> _group(List<TranscriptLine> cues) {
    final List<TranscriptLine> lines = [];
    final StringBuffer text = StringBuffer();

    Duration start = Duration.zero;
    String? speaker;

    void close() {
      if (text.isEmpty) return;

      lines.add(
        TranscriptLine(
          start: start,
          text: text.toString(),
          speaker: speaker,
        ),
      );
      text.clear();
    }

    for (final TranscriptLine cue in cues) {
      final String written = text.toString();
      final bool full =
          written.length >= _tooLong ||
          written.length >= _enough && _sentenceEnd.hasMatch(written);

      if (cue.speaker != speaker || full) close();

      if (text.isEmpty) {
        start = cue.start;
        speaker = cue.speaker;
      } else if (!_joins.hasMatch(cue.text)) {
        text.write(' ');
      }

      text.write(cue.text);
    }

    close();

    return lines;
  }
}
