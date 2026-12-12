import 'package:bunpod/bunpod.dart';

abstract final class ShowNotesParser {
  static final RegExp _tag = RegExp(r'<[^>]*>');
  static final RegExp _tagName = RegExp(r'^<\s*(/?)\s*([a-zA-Z][a-zA-Z0-9]*)');
  static final RegExp _href = RegExp(
    r'''href\s*=\s*["']([^"']+)["']''',
    caseSensitive: false,
  );
  static final RegExp _bareUrl = RegExp(r'''https?://[^\s<>"']+''');
  static final RegExp _hidden = RegExp(
    r'<(script|style)\b.*?</\1>',
    caseSensitive: false,
    dotAll: true,
  );
  static final RegExp _entity = RegExp(r'&(#x?[0-9a-fA-F]+|[a-zA-Z]+);');
  static final RegExp _spaces = RegExp(r'[ \t ]+');
  static final RegExp _piece = RegExp(r'[ \n]+|[^ \n]+');
  static final RegExp _trailing = RegExp(r'[.,;:!?)\]]+$');

  static const Set<String> _bold = {'b', 'strong', 'h1', 'h2', 'h3', 'h4'};
  static const Set<String> _italic = {'i', 'em'};
  static const Set<String> _line = {'li', 'tr'};
  static const Set<String> _block = {
    'p',
    'div',
    'ul',
    'ol',
    'h1',
    'h2',
    'h3',
    'h4',
    'h5',
    'h6',
    'blockquote',
  };

  static const Map<String, String> _named = {
    'amp': '&',
    'lt': '<',
    'gt': '>',
    'quot': '"',
    'apos': "'",
    'nbsp': ' ',
    'ndash': '–',
    'mdash': '—',
    'hellip': '…',
    'rsquo': '’',
    'lsquo': '‘',
    'rdquo': '”',
    'ldquo': '“',
    'trade': '™',
    'copy': '©',
    'reg': '®',
  };

  static ShowNotes parse(String? description) {
    if (description == null || description.trim().isEmpty) {
      return const ShowNotes();
    }

    final String html = description
        .replaceAll(_hidden, '')
        .replaceAll('\r', '');
    final List<NoteSpan> raw = [];

    int bold = 0;
    int italic = 0;
    String? href;
    int cursor = 0;

    void add(String text) {
      if (text.isEmpty) return;

      final String? url = href;

      if (url != null) {
        raw.add(
          NoteSpan(text: text, bold: bold > 0, italic: italic > 0, url: url),
        );

        return;
      }

      // plain text notes just paste the address
      int from = 0;

      for (final RegExpMatch match in _bareUrl.allMatches(text)) {
        final String address = match.group(0)!.replaceAll(_trailing, '');
        final String? url = _url(address);
        if (url == null) continue;

        raw.add(
          NoteSpan(
            text: text.substring(from, match.start),
            bold: bold > 0,
            italic: italic > 0,
          ),
        );
        raw.add(
          NoteSpan(text: address, bold: bold > 0, italic: italic > 0, url: url),
        );
        from = match.start + address.length;
      }

      raw.add(
        NoteSpan(
          text: text.substring(from),
          bold: bold > 0,
          italic: italic > 0,
        ),
      );
    }

    for (final RegExpMatch match in _tag.allMatches(html)) {
      add(_decode(html.substring(cursor, match.start)));
      cursor = match.end;

      final String tag = match.group(0)!;
      final RegExpMatch? parts = _tagName.firstMatch(tag);
      if (parts == null) continue;

      final bool closing = parts.group(1) == '/';
      final String name = parts.group(2)!.toLowerCase();

      if (_bold.contains(name)) bold = closing ? _down(bold) : bold + 1;
      if (_italic.contains(name)) italic = closing ? _down(italic) : italic + 1;

      if (name == 'a') {
        href = closing
            ? null
            : _url(_decode(_href.firstMatch(tag)?.group(1) ?? ''));
      }

      if (name == 'br') raw.add(const NoteSpan(text: '\n'));
      if (name == 'li' && !closing) raw.add(const NoteSpan(text: '• '));
      if (closing && _line.contains(name)) raw.add(const NoteSpan(text: '\n'));
      if (closing && _block.contains(name)) {
        raw.add(const NoteSpan(text: '\n\n'));
      }
    }

    add(_decode(html.substring(cursor)));

    final List<NoteSpan> spans = _tidy(raw);
    final Map<String, NoteLink> links = {};
    String? previous;

    for (final NoteSpan span in spans) {
      final String? url = span.url;
      final bool continues = url != null && url == previous;
      previous = url;

      if (url == null) continue;

      final NoteLink? known = links[_key(url)];

      // a link styled in pieces is still one link
      if (known != null && continues) {
        links[_key(url)] = NoteLink(
          title: '${known.title}${span.text}',
          url: url,
        );
      }

      links.putIfAbsent(_key(url), () {
        return NoteLink(title: span.text, url: url);
      });
    }

    return ShowNotes(
      spans: spans,
      links: links.values.map((link) {
        return NoteLink(title: link.title.trim(), url: link.url);
      }).toList(),
    );
  }

  // Collapses spaces, keeps at most one empty line, trims both ends and
  // joins neighbours that look the same.
  static List<NoteSpan> _tidy(List<NoteSpan> raw) {
    final List<NoteSpan> spans = [];
    final StringBuffer buffer = StringBuffer();

    bool started = false;
    bool space = false;
    int breaks = 0;

    for (final NoteSpan span in raw) {
      final String text = span.text.replaceAll(_spaces, ' ');

      for (final RegExpMatch match in _piece.allMatches(text)) {
        final String piece = match.group(0)!;

        if (piece.startsWith(' ') || piece.startsWith('\n')) {
          breaks += '\n'.allMatches(piece).length;
          space = true;

          continue;
        }

        final String gap = !started
            ? ''
            : breaks > 1
            ? '\n\n'
            : breaks == 1
            ? '\n'
            : space
            ? ' '
            : '';

        final bool boundary = buffer.isEmpty && spans.isNotEmpty;
        final bool plain = !span.bold && !span.italic && span.url == null;

        // the gap between a link or bold word and its neighbour belongs to
        // neither, unless both are pieces of one link
        if (!boundary || plain || gap.isEmpty) {
          buffer.write(gap);
        } else if (span.url != null && span.url == spans.last.url) {
          buffer.write(gap);
        } else if (spans.last.sameStyle(const NoteSpan(text: ''))) {
          final NoteSpan last = spans.removeLast();

          spans.add(_styled(last, '${last.text}$gap'));
        } else {
          spans.add(NoteSpan(text: gap));
        }

        buffer.write(piece);
        started = true;
        space = false;
        breaks = 0;
      }

      if (buffer.isEmpty) continue;

      final String written = buffer.toString();
      buffer.clear();

      if (spans.isNotEmpty && spans.last.sameStyle(span)) {
        final NoteSpan last = spans.removeLast();

        spans.add(_styled(span, '${last.text}$written'));
      } else {
        spans.add(_styled(span, written));
      }
    }

    return spans;
  }

  static NoteSpan _styled(NoteSpan span, String text) {
    return NoteSpan(
      text: text,
      bold: span.bold,
      italic: span.italic,
      url: span.url,
    );
  }

  static int _down(int depth) {
    return depth > 0 ? depth - 1 : 0;
  }

  static String _decode(String text) {
    return text.replaceAllMapped(_entity, (match) {
      final String name = match.group(1)!;

      if (!name.startsWith('#')) return _named[name] ?? match.group(0)!;

      final bool hex = name.startsWith('#x') || name.startsWith('#X');
      final int? code = int.tryParse(
        name.substring(hex ? 2 : 1),
        radix: hex ? 16 : 10,
      );

      // not a real character
      if (code == null || code <= 0 || code > 0x10FFFF) return match.group(0)!;
      if (code >= 0xD800 && code <= 0xDFFF) return match.group(0)!;

      return String.fromCharCode(code);
    });
  }

  // the same page with and without the last slash is one link
  static String _key(String url) {
    return url.endsWith('/') ? url.substring(0, url.length - 1) : url;
  }

  static String? _url(String value) {
    final String url = value.trim();
    if (!url.startsWith('https://') && !url.startsWith('http://')) return null;

    final Uri? uri = Uri.tryParse(url);

    return uri == null || uri.host.isEmpty ? null : url;
  }
}
