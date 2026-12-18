import 'dart:convert';

import 'package:bunpod/bunpod.dart';
import 'package:file_picker/file_picker.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OpmlImportCubit extends Cubit<ViewState<OpmlImport>> {
  OpmlImportCubit() : super(const ViewIdle());

  static const int _maxFeeds = 500;
  static const int _concurrency = 4;

  OpmlImport? get _import {
    return state.data;
  }

  Future<void> pickAndImport() async {
    final List<PlatformFile> files = await FilePicker.pickFiles(
      // android has no opml mime type
      type: .any,
    );

    if (files.isEmpty || isClosed) return;

    try {
      final List<int> bytes = await files.first.readAsBytes();

      await import(utf8.decode(bytes, allowMalformed: true));
    } catch (error) {
      logarte.log('opml import failed: ${error.runtimeType}');
      if (!isClosed) emit(const ViewFailed());
    }
  }

  Future<void> import(String xml) async {
    final List<OpmlFeed> feeds = OpmlParser.parse(xml);

    if (feeds.isEmpty || feeds.length > _maxFeeds) {
      throw const FormatException('No feeds, or too many');
    }

    emit(ViewReady(OpmlImport(total: feeds.length)));

    await _move(feeds);
  }

  Future<void> retry() async {
    final OpmlImport? import = _import;
    if (import == null || import.moving) return;

    emit(ViewReady(import.retry()));

    await _move([
      for (final OpmlFailure failure in import.failed) failure.feed,
    ]);
  }

  Future<void> _move(List<OpmlFeed> feeds) async {
    await mapWithLimit(feeds, _concurrency, _moveOne);

    // otherwise finishes after last cover lands
    if (_import?.arrived.isEmpty ?? false) finish();
  }

  void finish() {
    final OpmlImport? import = _import;
    if (isClosed || import == null || !import.moving) return;

    // counts only, links may be secret
    logarte.log(
      'opml import: ${import.arrived.length} arrived, '
      '${import.failed.length} failed',
    );

    emit(ViewReady(import.finish()));
  }

  Future<void> _moveOne(OpmlFeed feed) async {
    // page is closed, so stop
    if (isClosed) return;

    try {
      final Channel channel = await locator<FeedLinkFetcher>().fetch(
        feed.url ?? '',
      );

      _update((import) {
        return import.arrive(channel);
      });
    } on FeedLinkException catch (error) {
      _fail(feed, error.message);
    } catch (error) {
      logarte.log('opml feed failed: ${error.runtimeType}');
      _fail(feed, l10n.commonSomethingWentWrong);
    }
  }

  void _fail(OpmlFeed feed, String reason) {
    _update((import) {
      return import.fail(OpmlFailure(feed: feed, reason: reason));
    });
  }

  void _update(OpmlImport Function(OpmlImport import) change) {
    final OpmlImport? import = _import;
    if (isClosed || import == null) return;

    emit(ViewReady(change(import)));
  }
}
