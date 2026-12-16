import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

/// Adds the common headers of [RequestContext] to every request, including
/// requests that skip the access token, and a new request ID each time
/// (api_contract.md §4). The values replace any set by the caller.
final class RequestHeadersInterceptor extends Interceptor {
  RequestHeadersInterceptor(this._context);

  final RequestContext _context;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.addAll(await _context.headers());
    handler.next(options);
  }
}
