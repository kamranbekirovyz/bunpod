import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

typedef ExploreChartKey = ({String region, int? categoryId});

class ExploreCoversCubit
    extends Cubit<Map<ExploreChartKey, List<ChannelPreview>>> {
  ExploreCoversCubit() : super(const {});

  static int countOf(int? categoryId) {
    return categoryId == null ? 5 : 3;
  }

  final Set<ExploreChartKey> _loading = {};

  Future<void> ensure(ExploreChartKey key) async {
    if (state.containsKey(key)) return;
    if (!_loading.add(key)) return;

    try {
      final List<ChannelPreview> shows =
          await locator<ApplePodcastsRemoteData>().topShows(
            country: key.region,
            genre: key.categoryId,
            limit: countOf(key.categoryId),
          );

      emit({...state, key: shows});
    } catch (error) {
      // no covers now, tries again next time
      logarte.log('covers for $key failed: $error');
    } finally {
      _loading.remove(key);
    }
  }
}
