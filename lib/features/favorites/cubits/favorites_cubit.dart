import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FavoritesCubit extends Cubit<List<Episode>?> {
  FavoritesCubit() : super(null);

  FavoritesLocalData get _local {
    return locator<FavoritesLocalData>();
  }

  Future<void> load() async {
    emit(await _local.favorites());
  }

  bool contains(Episode episode) {
    return (state ?? []).any((favorite) {
      return _same(favorite, episode);
    });
  }

  Future<void> toggle(Episode episode) async {
    final List<Episode>? favorites = state;
    final String? feedUrl = episode.feedUrl;
    final String? guid = episode.id;
    if (favorites == null || feedUrl == null || guid == null) return;

    final bool removing = contains(episode);

    // shown before saved, so heart does not wait
    emit([
      if (!removing) episode,
      for (final Episode favorite in favorites)
        if (!_same(favorite, episode)) favorite,
    ]);

    try {
      removing
          ? await _local.remove(
              feedUrl: feedUrl,
              guid: guid,
            )
          : await _local.add(
              feedUrl: feedUrl,
              guid: guid,
              episode: episode,
            );
    } catch (error) {
      logarte.log('favorite failed: $error');
      await load();
    }
  }

  bool _same(Episode a, Episode b) {
    return a.id == b.id && a.feedUrl == b.feedUrl;
  }
}
