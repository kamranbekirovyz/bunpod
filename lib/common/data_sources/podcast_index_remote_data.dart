import 'package:bunpod/bunpod.dart';
import 'package:dio/dio.dart';

class PodcastIndexRemoteData {
  const PodcastIndexRemoteData();

  Future<Channel?> byFeedId(int id) {
    return _feed(PodcastIndexEndpoints.byFeedId(id));
  }

  Future<Channel?> byItunesId(int appleId) {
    return _feed(PodcastIndexEndpoints.byItunesId(appleId));
  }

  Future<Channel?> _feed(Endpoint endpoint) async {
    final Map<String, dynamic> body = await _get(endpoint);
    final Object? feed = body['feed'];

    // A miss comes back as `feed: []` instead of a 404.
    return feed is Map<String, dynamic> ? Channel.fromPodcastIndex(feed) : null;
  }

  Future<Map<String, dynamic>> _get(Endpoint endpoint) async {
    final Response<Map<String, dynamic>> response = await endpoint
        .send<Map<String, dynamic>>();

    return response.data ?? {};
  }
}
