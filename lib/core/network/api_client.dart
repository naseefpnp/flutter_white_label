import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/api_response_parser.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/problem_details.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

/// Cancels requests made with it. Keeps Dio's cancel token inside
/// `core/network`.
final class ApiCancelToken {
  final CancelToken _token = CancelToken();

  bool get isCancelled => _token.isCancelled;

  void cancel() => _token.cancel();
}

/// A request was cancelled by its caller through [ApiCancelToken].
///
/// Control flow, not a failure: it is deliberately not a
/// [DataSourceException], so it is never mapped to an `AppFailure` (in
/// particular never to a retryable network failure) and passes through
/// code that handles data source failures. The caller that cancelled
/// expects it.
final class RequestCancelledException implements Exception {
  const RequestCancelledException();

  @override
  String toString() => 'RequestCancelledException()';
}

/// The thin client that remote data sources use to call the API
/// (mobile_architecture.md §8). It is the only code that uses Dio, and all
/// transport errors are converted here.
///
/// Each method takes a `path` relative to `{apiBaseUrl}/v1` (it must start
/// with `/` and contain no scheme, query, fragment or dot segment; pass
/// query values as `query`) and returns the decoded JSON body, or null for
/// `204 No Content`. An unsafe path throws an [ArgumentError] before
/// anything is sent.
///
/// Errors (never an `AppFailure`; mapping happens later, after
/// authentication handling):
///
/// * Any non-2xx response → [ApiException] with its status and whatever
///   problem details its body holds (an HTML or broken body keeps the
///   status with a null code).
/// * A 2xx response whose body is not JSON → [UnexpectedResponseException]
///   with the status and request ID.
/// * No usable response → [NetworkException] with its kind: timeouts,
///   connection failures (`SocketException`), TLS failures (not
///   retryable), other HTTP transport failures (`HttpException`).
/// * Cancellation → [RequestCancelledException].
/// * Anything else Dio reports as unknown (for example an error thrown by
///   an interceptor or a provider) is not a transport problem: the
///   original error is rethrown with its original stack trace.
/// * A Dio report this client's setup makes impossible (a transform
///   timeout, an unknown error without a cause, a bad response without a
///   response) → [StateError], never a retryable failure.
///
/// `attachAccessToken: false` sends the request without `Authorization`
/// (for the token refresh request); all common headers are still sent.
final class ApiClient {
  ApiClient(this._dio);

  final Dio _dio;

  Future<Object?> get(
    String path, {
    Map<String, Object?>? query,
    bool attachAccessToken = true,
    ApiCancelToken? cancelToken,
  }) => _send(
    'GET',
    path,
    query: query,
    attachAccessToken: attachAccessToken,
    cancelToken: cancelToken,
  );

  Future<Object?> post(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    bool attachAccessToken = true,
    ApiCancelToken? cancelToken,
  }) => _send(
    'POST',
    path,
    body: body,
    query: query,
    attachAccessToken: attachAccessToken,
    cancelToken: cancelToken,
  );

  Future<Object?> put(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    bool attachAccessToken = true,
    ApiCancelToken? cancelToken,
  }) => _send(
    'PUT',
    path,
    body: body,
    query: query,
    attachAccessToken: attachAccessToken,
    cancelToken: cancelToken,
  );

  Future<Object?> patch(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    bool attachAccessToken = true,
    ApiCancelToken? cancelToken,
  }) => _send(
    'PATCH',
    path,
    body: body,
    query: query,
    attachAccessToken: attachAccessToken,
    cancelToken: cancelToken,
  );

  Future<Object?> delete(
    String path, {
    Object? body,
    Map<String, Object?>? query,
    bool attachAccessToken = true,
    ApiCancelToken? cancelToken,
  }) => _send(
    'DELETE',
    path,
    body: body,
    query: query,
    attachAccessToken: attachAccessToken,
    cancelToken: cancelToken,
  );

  Future<Object?> _send(
    String method,
    String path, {
    required bool attachAccessToken,
    Object? body,
    Map<String, Object?>? query,
    ApiCancelToken? cancelToken,
  }) async {
    _checkPath(path);
    final Response<List<int>> response;
    try {
      response = await _dio.request<List<int>>(
        path,
        data: body,
        queryParameters: query,
        cancelToken: cancelToken?._token,
        options: Options(
          method: method,
          extra: {
            if (!attachAccessToken)
              AccessTokenInterceptor.skipAccessTokenKey: true,
          },
        ),
      );
    } on DioException catch (error, stackTrace) {
      throw _convert(error, stackTrace);
    }
    return _decode(response);
  }

  /// Rejects, before anything is sent, a path that could leave the API
  /// base URL: headers (including `Authorization`) must never reach another
  /// host or another path prefix. `ApiOriginGuardInterceptor` checks the
  /// final URL again.
  ///
  /// A path must start with `/` and be made of non-empty segments (so no
  /// `//`, which Dio would collapse or a server could read as a host, and no
  /// trailing `/`). It may not contain a query, fragment, backslash,
  /// whitespace or control character, a `.` or `..` segment (also when
  /// percent-encoded), an encoded `/` or `\`, or broken percent-encoding.
  ///
  /// The error never includes the path: it may hold a secret (for example
  /// an invitation token).
  static void _checkPath(String path) {
    final problem = _pathProblem(path);
    if (problem != null) {
      throw ArgumentError('Invalid API path: $problem.');
    }
  }

  /// Why [path] is not a safe API path, or null when it is.
  static String? _pathProblem(String path) {
    if (!path.startsWith('/')) {
      return 'it must start with "/"';
    }
    for (final unit in path.codeUnits) {
      if (unit <= 0x20 || unit == 0x7f) {
        return 'it contains whitespace or a control character';
      }
      switch (unit) {
        case 0x3f: // ?
          return 'it contains a query (pass query values separately)';
        case 0x23: // #
          return 'it contains a fragment';
        case 0x5c: // \
          return 'it contains a backslash';
      }
    }
    if (!_validPercentEncoding.hasMatch(path)) {
      return 'it contains invalid percent-encoding';
    }
    if (_encodedSeparator.hasMatch(path)) {
      return 'it contains an encoded path separator';
    }
    for (final segment in path.substring(1).split('/')) {
      if (segment.isEmpty) {
        return 'it contains an empty segment';
      }
      final decodedDots = segment.replaceAll(_encodedDot, '.');
      if (decodedDots == '.' || decodedDots == '..') {
        return 'it contains a dot segment';
      }
    }
    return null;
  }

  /// Every `%` is followed by two hex digits.
  static final _validPercentEncoding = RegExp(r'^(?:[^%]|%[0-9A-Fa-f]{2})*$');
  static final _encodedSeparator = RegExp('%(?:2f|5c)', caseSensitive: false);
  static final _encodedDot = RegExp('%2e', caseSensitive: false);

  static Object? _decode(Response<List<int>> response) {
    final status = response.statusCode;
    final body = response.data ?? const <int>[];
    if (status == HttpStatus.noContent) {
      return null;
    }
    try {
      return ApiResponseParser.decodeJson(body);
    } on UnexpectedResponseException catch (error) {
      throw UnexpectedResponseException(
        error.reason,
        status: status,
        requestId: _requestId(response.headers, response.requestOptions),
        cause: error.cause,
        stackTrace: error.stackTrace,
      );
    }
  }

  /// The exception for [error]. Rethrows (with the original stack trace)
  /// what is not a transport, response or cancellation problem.
  static Exception _convert(DioException error, StackTrace stackTrace) {
    NetworkException network(NetworkErrorKind kind) =>
        NetworkException(kind, cause: error.error, stackTrace: stackTrace);

    switch (error.type) {
      case DioExceptionType.connectionTimeout:
        return network(NetworkErrorKind.connectionTimeout);
      case DioExceptionType.sendTimeout:
        return network(NetworkErrorKind.sendTimeout);
      case DioExceptionType.receiveTimeout:
        return network(NetworkErrorKind.receiveTimeout);
      case DioExceptionType.transformTimeout:
        // Dio raises this only when `Options.transformTimeout` is set and a
        // JSON response is decoded by its transformer. This client sets
        // neither (bytes in, decoded here), so it signals a configuration
        // error, not a slow network: it is not a retryable receive timeout.
        _programmingError('a response transform timeout', error);
      case DioExceptionType.badCertificate:
        return network(NetworkErrorKind.badCertificate);
      case DioExceptionType.cancel:
        return const RequestCancelledException();
      case DioExceptionType.connectionError:
        return network(
          _transportKind(error.error) ?? NetworkErrorKind.connection,
        );
      case DioExceptionType.badResponse:
        final response = error.response;
        final status = response?.statusCode;
        if (response == null || status == null) {
          // Dio always attaches the response it rejected.
          _programmingError('a bad response without a response', error);
        }
        final data = response.data;
        return ProblemDetails.toApiException(
          status: status,
          body: data is List<int> ? data : null,
          retryAfterHeader: _single(response.headers, 'retry-after'),
          requestIdHeader: _requestId(response.headers, error.requestOptions),
        );
      case DioExceptionType.unknown:
        final kind = _transportKind(error.error);
        if (kind != null) {
          return network(kind);
        }
        final cause = error.error;
        if (cause != null) {
          Error.throwWithStackTrace(cause, error.stackTrace);
        }
        // Dio always records the cause of an unknown error, so this is not
        // a transport problem either.
        _programmingError('an unknown error without a cause', error);
    }
  }

  /// Throws a [StateError] for a Dio report that this client's setup makes
  /// impossible. It is not a `DataSourceException` (so it is never mapped
  /// to a retryable failure), it names no URL or Dio type, and it keeps
  /// Dio's stack trace.
  static Never _programmingError(String what, DioException error) {
    Error.throwWithStackTrace(
      StateError('Unexpected HTTP client state: $what.'),
      error.stackTrace,
    );
  }

  /// The network kind of a transport error, or null when [error] is not
  /// one. TLS errors (including certificate errors) come first:
  /// `HandshakeException` is a `TlsException`.
  static NetworkErrorKind? _transportKind(Object? error) => switch (error) {
    TlsException() => NetworkErrorKind.badCertificate,
    SocketException() => NetworkErrorKind.connection,
    HttpException() => NetworkErrorKind.other,
    _ => null,
  };

  /// The server's echoed request ID, else the one this request sent.
  static String? _requestId(Headers headers, RequestOptions options) {
    final echoed = _single(headers, ApiHeaders.requestId);
    if (echoed != null) {
      return echoed;
    }
    final sent = options.headers[ApiHeaders.requestId];
    return sent is String ? sent : null;
  }

  /// The header's value when it was sent exactly once.
  static String? _single(Headers headers, String name) {
    final values = headers[name];
    return values != null && values.length == 1 ? values.single : null;
  }
}
