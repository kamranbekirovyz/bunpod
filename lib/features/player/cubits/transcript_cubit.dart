import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TranscriptCubit extends Cubit<ViewState<List<TranscriptLine>>> {
  TranscriptCubit() : super(const ViewIdle());

  // formats we can read, lightest first
  static const List<String> _types = ['vtt', 'srt', 'subrip', 'json'];

  Future<void> load(Episode episode) async {
    final String? url = _pick(episode.transcripts ?? []);
    if (url == null) return _show(const ViewReady([]));

    _show(const ViewBusy());

    _show(
      await ViewState.guard(() {
        return locator<TranscriptRemoteData>().fetch(url);
      }),
    );
  }

  String? _pick(List<Transcript> transcripts) {
    for (final String type in _types) {
      for (final Transcript transcript in transcripts) {
        final String? url = transcript.url;
        if (url == null) continue;

        final String described = '${transcript.type ?? ''} $url'.toLowerCase();
        if (described.contains(type)) return url;
      }
    }

    return null;
  }

  void _show(ViewState<List<TranscriptLine>> state) {
    // page may be closed
    if (!isClosed) emit(state);
  }
}
