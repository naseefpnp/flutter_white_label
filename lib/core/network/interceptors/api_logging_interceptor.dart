import 'dart:developer' as developer;

import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

/// Receives one log line.
typedef ApiLogSink = void Function(String line);

/// The default [ApiLogSink]: `dart:developer` `log` (debugger and device
/// logs, not the UI).
void developerApiLog(String line) =>
    developer.log(line, name: 'white_label.api');

/// Whether API requests may be logged: debug builds and the mock variant
/// only (Phase 1 step 5, D5-14).
bool apiLoggingAllowed({
  required BuildVariant compiled,
  bool isDebugBuild = kDebugMode,
}) => isDebugBuild || compiled == BuildVariant.mock;

/// Logs one line per finished request: method, outcome (status or error
/// kind), duration and request ID, for example
/// `GET → 200 (35 ms) [01J…]`.
///
/// Never logged: the URL (no path, because paths can hold tokens or other
/// sensitive values such as `/invitations/{token}`; no query), headers (so
/// never `Authorization` or the device ID), request and response bodies,
/// error messages and causes. The request ID correlates a line with the
/// server's logs.
final class ApiLoggingInterceptor extends Interceptor {
  ApiLoggingInterceptor(this._sink, {Stopwatch Function()? startTimer})
    : _startTimer = startTimer ?? (() => Stopwatch()..start());

  static const String _timerKey = 'white_label.logTimer';

  final ApiLogSink _sink;
  final Stopwatch Function() _startTimer;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    options.extra[_timerKey] = _startTimer();
    handler.next(options);
  }

  @override
  void onResponse(
    Response<dynamic> response,
    ResponseInterceptorHandler handler,
  ) {
    _log(response.requestOptions, '${response.statusCode}');
    handler.next(response);
  }

  @override
  void onError(DioException err, ErrorInterceptorHandler handler) {
    final status = err.response?.statusCode;
    _log(err.requestOptions, status != null ? '$status' : err.type.name);
    handler.next(err);
  }

  void _log(RequestOptions options, String outcome) {
    final timer = options.extra[_timerKey];
    final duration = timer is Stopwatch
        ? '${timer.elapsedMilliseconds} ms'
        : '? ms';
    final requestId = options.headers[ApiHeaders.requestId];
    _sink(
      '${options.method} → $outcome ($duration)'
      '${requestId is String ? ' [$requestId]' : ''}',
    );
  }
}
