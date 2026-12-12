import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChaptersCubit extends Cubit<ViewState<List<Chapter>>> {
  ChaptersCubit() : super(const ViewIdle());

  Future<void> load(Episode episode) async {
    final List<Chapter>? known = episode.chapters;
    if (known != null && known.isNotEmpty) {
      return _show(ViewReady(known));
    }

    final String? url = episode.chaptersUrl;
    if (url == null) return _show(const ViewReady([]));

    _show(const ViewBusy());

    _show(
      await ViewState.guard(() {
        return locator<ChaptersRemoteData>().fetch(url);
      }),
    );
  }

  void _show(ViewState<List<Chapter>> state) {
    // page may be closed
    if (!isClosed) emit(state);
  }
}
