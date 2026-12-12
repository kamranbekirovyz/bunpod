import 'dart:convert';

import 'package:bunpod/bunpod.dart';
import 'package:dio/dio.dart';

class ChaptersRemoteData {
  const ChaptersRemoteData();

  // Chapters of the file at [url], in playing order.
  Future<List<Chapter>> fetch(String url) async {
    // as text, hosts send these with all kinds of content types
    final Response<String> response = await Endpoint(
      url: url,
    ).send<String>(responseType: .plain);

    final Object? body = jsonDecode(response.data ?? '');
    final Object? entries = body is Map<String, dynamic>
        ? body['chapters']
        : null;
    if (entries is! List) return const [];

    final List<Chapter> chapters = [];

    for (final Object? entry in entries) {
      if (entry is! Map<String, dynamic>) continue;

      // marked as not for the list, only changes the artwork
      if (entry['toc'] == false) continue;

      final Chapter chapter = Chapter.fromFile(entry);
      if (chapter.start == null) continue;

      chapters.add(chapter);
    }

    chapters.sort((a, b) {
      return a.start!.compareTo(b.start!);
    });

    return chapters;
  }
}
