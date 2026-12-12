import 'package:bunpod/bunpod.dart';
import 'package:dio/dio.dart';

class TranscriptRemoteData {
  const TranscriptRemoteData();

  Future<List<TranscriptLine>> fetch(String url) async {
    // as text, hosts send these with all kinds of content types
    final Response<String> response = await Endpoint(
      url: url,
    ).send<String>(responseType: .plain);

    return TranscriptParser.parse(response.data);
  }
}
