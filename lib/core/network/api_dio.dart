import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_logging_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_origin_guard_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/request_headers_interceptor.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

/// The one `Dio` for the API (mobile_architecture.md §8). Only `ApiClient`
/// uses it.
///
/// * Base URL `{apiBaseUrl}/v1` and the fixed timeouts of [ApiConfig].
/// * Responses are read as bytes; `ApiClient` decodes them, so "the body is
///   broken" and "no response" stay distinct.
/// * Only 2xx counts as success; any other status is an error response.
/// * Redirects are not followed: the API does not redirect, and following
///   one could send headers (including `Authorization`) elsewhere.
/// * Interceptors, in order: the origin guard (refuses any URL outside
///   `{apiBaseUrl}/v1` before a header is added), common headers (with a
///   new request ID), the access token, then logging when [logSink] is
///   given (it runs last on requests, so it sees the request ID).
///
/// [adapter] replaces the HTTP transport in tests.
Dio createApiDio({
  required ApiConfig config,
  required RequestContext context,
  required AccessTokenSource accessTokens,
  ApiLogSink? logSink,
  HttpClientAdapter? adapter,
}) {
  final dio = Dio(
    BaseOptions(
      baseUrl: config.baseUrl,
      connectTimeout: ApiConfig.connectTimeout,
      sendTimeout: ApiConfig.sendTimeout,
      receiveTimeout: ApiConfig.receiveTimeout,
      responseType: ResponseType.bytes,
      followRedirects: false,
      validateStatus: (status) =>
          status != null && status >= 200 && status < 300,
    ),
  );
  if (adapter != null) {
    dio.httpClientAdapter = adapter;
  }
  dio.interceptors.addAll([
    ApiOriginGuardInterceptor(config.baseUri),
    RequestHeadersInterceptor(context),
    AccessTokenInterceptor(accessTokens),
    if (logSink != null) ApiLoggingInterceptor(logSink),
  ]);
  return dio;
}
