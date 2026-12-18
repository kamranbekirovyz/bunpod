import 'package:bunpod/bunpod.dart';
import 'package:dio/dio.dart';

class FeedLinkFetcher {
  const FeedLinkFetcher();

  // or a huge file fills memory
  static const int _maxBytes = 30 * 1024 * 1024;

  static final RegExp _linkTag = RegExp(r'<link\b[^>]*>', caseSensitive: false);
  static final RegExp _feedType = RegExp(
    r'application/(rss|atom)\+xml',
    caseSensitive: false,
  );
  static final RegExp _href = RegExp(
    r'''href\s*=\s*["']([^"']+)["']''',
    caseSensitive: false,
  );

  Future<Channel> fetch(String text) async {
    final Uri uri = FeedLink.parse(text);

    return await _followed(uri) ?? await _fetch(uri, page: true);
  }

  Future<Channel?> _followed(Uri uri) {
    return locator<SubscriptionsLocalData>().channelByFeedUrl('$uri');
  }

  Future<Channel> _fetch(Uri uri, {required bool page}) async {
    final RssBody body = await _download('$uri');
    final ParsedFeed? feed = await _parse(body.xml);

    if (feed == null) {
      // a website can tell where its feed is
      final Uri? found = page ? _feedIn(body.xml, uri) : null;

      if (found == null) {
        throw FeedLinkException(l10n.addLinkErrorNoPodcast);
      }

      return await _followed(found) ?? await _fetch(found, page: false);
    }

    final bool playable = feed.episodes.any((episode) {
      return episode.audioUrl != null;
    });

    if (!playable) {
      throw FeedLinkException(l10n.addLinkErrorNothingToPlay);
    }

    return _save(uri, body, feed);
  }

  Future<RssBody> _download(String url) async {
    try {
      final RssBody? body = await locator<RssRemoteData>().fetch(
        url,
        maxBytes: _maxBytes,
      );

      return body ?? const RssBody(xml: '');
    } on DioException catch (error) {
      throw FeedLinkException(_messageOf(error));
    }
  }

  Future<ParsedFeed?> _parse(String xml) async {
    try {
      final ParsedFeed feed = await RssParser.parseInBackground(xml);
      final bool empty = feed.title == null && feed.episodes.isEmpty;

      return empty ? null : feed;
    } catch (_) {
      // not xml at all
      return null;
    }
  }

  Uri? _feedIn(String html, Uri base) {
    for (final RegExpMatch match in _linkTag.allMatches(html)) {
      final String tag = match.group(0)!;
      if (!_feedType.hasMatch(tag)) continue;

      final String? href = _href.firstMatch(tag)?.group(1);
      final Uri? uri = href == null
          ? null
          : Uri.tryParse(href.replaceAll('&amp;', '&'));

      if (uri != null) return base.resolveUri(uri);
    }

    return null;
  }

  Future<Channel> _save(
    Uri uri,
    RssBody body,
    ParsedFeed feed,
  ) async {
    final String url = '$uri';
    final Channel channel = Channel(
      id: FeedLink.idOf(url),
      feedUrl: url,
      title: feed.title ?? uri.host,
      author: feed.author,
      description: feed.description,
      image: feed.image,
      language: feed.language,
      lastEpisodeAt: feed.episodes.firstOrNull?.publishedAt,
      isPrivate: feed.blocked || FeedLink.looksPrivate(uri),
    );

    await locator<EpisodesLocalData>().saveFeed(
      feedUrl: url,
      channel: channel,
      parsed: feed,
      etag: body.etag,
      lastModified: body.lastModified,
    );
    await locator<SubscriptionsLocalData>().subscribe([channel]);

    return channel;
  }

  String _messageOf(DioException error) {
    final int? status = error.response?.statusCode;

    return switch (error.type) {
      .connectionTimeout ||
      .sendTimeout ||
      .receiveTimeout => l10n.addLinkErrorTimeout,
      .badCertificate => l10n.addLinkErrorNotSecure,
      .cancel => l10n.addLinkErrorTooBig,
      .badResponse when status == 401 || status == 403 =>
        l10n.addLinkErrorLocked,
      .badResponse when status == 404 || status == 410 =>
        l10n.addLinkErrorGone,
      .badResponse => l10n.addLinkErrorWebsite,
      _ => l10n.addLinkErrorUnreachable,
    };
  }
}
