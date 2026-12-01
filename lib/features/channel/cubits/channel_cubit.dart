import 'package:bunpod/bunpod.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChannelCubit extends Cubit<Channel?> {
  ChannelCubit() : super(null);

  Future<void> load({int? id, int? appleId, Channel? known}) async {
    final SubscriptionsLocalData subscriptions =
        locator<SubscriptionsLocalData>();

    final Channel? followed = await subscriptions.channel(
      id: id,
      appleId: appleId,
    );
    if (followed != null) return _show(followed);

    // only on this phone, so nowhere to ask
    if (known != null && known.addedByLink) return _show(known);

    final Channel? found = await _find(id: id, appleId: appleId);
    final String? feedUrl = found?.feedUrl;

    // same show may be added by link before
    final Channel? same = feedUrl == null
        ? null
        : await subscriptions.channelByFeedUrl(feedUrl);

    _show(same ?? found);
  }

  Future<Channel?> _find({int? id, int? appleId}) async {
    final PodcastIndexRemoteData podcastIndex =
        locator<PodcastIndexRemoteData>();

    if (id != null && id > 0) return podcastIndex.byFeedId(id);
    if (appleId != null) return podcastIndex.byItunesId(appleId);

    return null;
  }

  void _show(Channel? channel) {
    // page may be closed
    if (!isClosed) emit(channel);
  }
}
