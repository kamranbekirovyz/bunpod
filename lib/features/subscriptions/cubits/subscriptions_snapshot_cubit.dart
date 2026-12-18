import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// list as it was when the page opened, so an unfollowed show stays and can
// be followed back
class SubscriptionsSnapshotCubit extends Cubit<List<Channel>?> {
  SubscriptionsSnapshotCubit(super.initialState);

  Future<void> load() async {
    emit(await locator<SubscriptionsLocalData>().subscriptions());
  }
}
