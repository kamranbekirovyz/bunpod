import 'dart:convert';

import 'package:bunpod/bunpod.dart';
import 'package:drift/drift.dart';

class FavoritesLocalData {
  const FavoritesLocalData();

  AppDatabase get database {
    return locator<AppDatabase>();
  }

  Future<List<Episode>> favorites() async {
    final JoinedSelectStatement query =
        database.select(database.favorites).join([
          leftOuterJoin(
            database.episodeProgress,
            database.episodeProgress.feedUrl.equalsExp(
                  database.favorites.feedUrl,
                ) &
                database.episodeProgress.guid.equalsExp(
                  database.favorites.guid,
                ),
          ),
        ])..orderBy(
          [
            OrderingTerm.desc(database.favorites.addedAt),
          ],
        );

    return [
      for (final TypedResult row in await query.get())
        _episode(
          row.readTable(database.favorites),
          row.readTableOrNull(database.episodeProgress),
        ),
    ];
  }

  Future<void> add({
    required String feedUrl,
    required String guid,
    required Episode episode,
  }) {
    return database
        .into(database.favorites)
        .insertOnConflictUpdate(
          FavoritesCompanion.insert(
            feedUrl: feedUrl,
            guid: guid,
            episode: jsonEncode(episode.toJson()),
            addedAt: .now(),
          ),
        );
  }

  Future<void> remove({
    required String feedUrl,
    required String guid,
  }) {
    return (database.delete(database.favorites)..where(
          ($FavoritesTable favorite) {
            return favorite.feedUrl.equals(feedUrl) &
                favorite.guid.equals(guid);
          },
        ))
        .go();
  }

  Episode _episode(Favorite favorite, EpisodeProgressData? progress) {
    return Episode.fromJson({
      ...jsonDecode(favorite.episode),
      // saved copy has old progress
      'position': progress?.position,
      'completed': progress?.completed,
    });
  }
}
