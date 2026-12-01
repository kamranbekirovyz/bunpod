import 'package:bunpod/bunpod.dart';
import 'package:dio/dio.dart';

extension EndpointExtensions on Endpoint {
  Future<Response<T>> send<T>({
    ResponseType? responseType,
    ValidateStatus? validateStatus,
    CancelToken? cancelToken,
    ProgressCallback? onReceiveProgress,
  }) {
    return locator<Dio>().get<T>(
      url,
      queryParameters: query,
      cancelToken: cancelToken,
      onReceiveProgress: onReceiveProgress,
      options: Options(
        headers: headers,
        responseType: responseType,
        validateStatus: validateStatus,
      ),
    );
  }
}
