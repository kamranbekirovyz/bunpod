import 'package:bunpod/bunpod.dart';
import 'package:intl/intl.dart';

/// One loaded feed, already grouped by date.
class Feed {
  Feed(
    this.episodes, {
    List<Episode> arrived = const [],
  }) : groups = FeedDateGroup.group(episodes),
       arrivals = {
         for (final (int i, Episode episode) in arrived.indexed)
           if (episode.id case final String id) id: i,
       };

  final List<Episode> episodes;
  final List<FeedDateGroup> groups;

  /// Episodes new since the cached copy, by the order they arrive in.
  final Map<String, int> arrivals;

  /// The same feed with its arrivals already shown.
  Feed get settled => arrivals.isEmpty ? this : Feed(episodes);
}

class FeedDateGroup {
  const FeedDateGroup({
    required this.bucket,
    required this.episodes,
  });

  static const String today = 'today';
  static const String yesterday = 'yesterday';

  final String bucket;
  final List<Episode> episodes;

  String label(AppLocalizations l10n) {
    if (bucket == today) return l10n.feedToday;
    if (bucket == yesterday) return l10n.feedYesterday;

    final DateTime date = episodes.first.publishedAt ?? DateTime.now();

    // LLLL is the month standing alone, some languages spell it differently
    return date.year == DateTime.now().year
        ? DateFormat.LLLL(l10n.localeName).format(date)
        : DateFormat.yMMMM(l10n.localeName).format(date);
  }

  static List<FeedDateGroup> group(List<Episode> episodes) {
    final Map<String, List<Episode>> groups = {};

    for (final Episode episode in episodes) {
      (groups[episode.bucket] ??= []).add(episode);
    }

    return [
      for (final MapEntry(key: bucket, value: group) in groups.entries)
        FeedDateGroup(bucket: bucket, episodes: group),
    ];
  }
}
