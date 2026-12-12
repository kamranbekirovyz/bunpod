class TranscriptLine {
  const TranscriptLine({
    required this.start,
    required this.text,
    this.speaker,
  });

  final Duration start;
  final String text;
  final String? speaker;
}
