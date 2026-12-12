import 'package:bunpod/bunpod.dart';

class ShowNotes {
  const ShowNotes({
    this.spans = const [],
    this.links = const [],
  });

  final List<NoteSpan> spans;
  final List<NoteLink> links;

  String get text {
    return spans.map((span) {
      return span.text;
    }).join();
  }

  bool get isEmpty {
    return spans.isEmpty && links.isEmpty;
  }
}
