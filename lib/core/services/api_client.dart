import 'package:dio/dio.dart';
import 'package:injectable/injectable.dart';
import 'package:roam/core/constants/api_constants.dart';
import 'package:roam/core/utils/app_logger.dart';

/// Configured [Dio] client for Google Places API requests.
///
/// Registered as a lazy singleton. API key is injected from environment config.
@lazySingleton
class ApiClient {
  ApiClient() : _dio = Dio(_baseOptions) {
    _dio.interceptors.add(_LoggingInterceptor());
  }

  final Dio _dio;

  static final BaseOptions _baseOptions = BaseOptions(
    baseUrl: ApiConstants.placesBaseUrl,
    connectTimeout: ApiConstants.connectionTimeout,
    receiveTimeout: ApiConstants.receiveTimeout,
  );

  /// The underlying [Dio] instance for making HTTP requests.
  Dio get dio => _dio;
}

/// Dio interceptor that logs requests/responses/errors via [AppLogger].
class _LoggingInterceptor extends Interceptor {
  static const String _tag = 'ApiClient';

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    AppLogger.debug(
      '→ ${options.method} ${options.uri}',
      tag: _tag,
    );
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    AppLogger.debug(
      '← ${response.statusCode} ${response.requestOptions.uri}',
      tag: _tag,
    );
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    AppLogger.error(
      '[ERROR] ${err.type}: ${err.message} — ${err.requestOptions.uri}',
      tag: _tag,
      error: err,
    );
    handler.next(err);
  }
}
