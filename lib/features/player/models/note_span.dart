class NoteSpan {
  const NoteSpan({
    required this.text,
    this.bold = false,
    this.italic = false,
    this.url,
  });

  final String text;
  final bool bold;
  final bool italic;
  final String? url;

  bool sameStyle(NoteSpan other) {
    return bold == other.bold && italic == other.italic && url == other.url;
  }
}
