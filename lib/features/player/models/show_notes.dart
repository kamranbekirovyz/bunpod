import 'package:bunpod/bunpod.dart';

class ShowNotes {
  const ShowNotes({
    this.spans = const [],
  });

  final List<NoteSpan> spans;

  bool get isEmpty {
    return spans.isEmpty;
  }
}
