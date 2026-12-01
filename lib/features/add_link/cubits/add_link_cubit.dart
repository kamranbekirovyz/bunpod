import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AddLinkCubit extends Cubit<ViewState<Channel>> {
  AddLinkCubit() : super(const ViewIdle());

  Future<void> add(String text) async {
    if (state.isBusy) return;

    emit(const ViewBusy());

    final ViewState<Channel> result = await _add(text);

    // page may be closed
    if (!isClosed) emit(result);
  }

  void fail(String message) {
    emit(ViewFailed(message));
  }

  void reset() {
    if (state.isFailed) emit(const ViewIdle());
  }

  Future<ViewState<Channel>> _add(String text) async {
    try {
      return ViewReady(await locator<FeedLinkFetcher>().fetch(text));
    } on FeedLinkException catch (error) {
      return ViewFailed(error.message);
    } catch (error) {
      // link may be secret, so only type is logged
      logarte.log('add link failed: ${error.runtimeType}');

      return const ViewFailed('Something went wrong. Try again in a bit.');
    }
  }
}
