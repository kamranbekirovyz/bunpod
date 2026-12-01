import 'package:bunpod/bunpod.dart';

class OpmlFailure {
  const OpmlFailure({required this.feed, required this.reason});

  final OpmlFeed feed;
  final String reason;
}
