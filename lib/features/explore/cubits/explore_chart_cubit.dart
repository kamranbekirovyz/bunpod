import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ExploreChartCubit extends Cubit<ViewState<List<ChannelPreview>>> {
  ExploreChartCubit() : super(const ViewIdle());

  static const int _limit = 50;

  String? _region;

  Future<void> load({
    required String region,
    int? categoryId,
  }) async {
    _region = region;

    emit(const ViewBusy());

    final ViewState<List<ChannelPreview>> result = await ViewState.guard(() {
      return locator<ApplePodcastsRemoteData>().topShows(
        country: region,
        genre: categoryId,
        limit: _limit,
      );
    });

    // page may be closed, or region changed
    if (!isClosed && region == _region) emit(result);
  }
}
