import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

/// Supplies the current access token when a request is sent. Implemented by
/// the session layer (Phase 1 step 5, checkpoints 4 and 5); this layer
/// never stores a token.
abstract interface class AccessTokenSource {
  /// The access token to send now, or null when there is none.
  Future<String?> currentAccessToken();
}

/// Adds `Authorization: Bearer <token>` from [AccessTokenSource] when the
/// request is sent, so a repeated request (after a refresh) reads the new
/// token. Without a token, no `Authorization` header is sent.
///
/// A request marked with [skipAccessTokenKey] (the token refresh request,
/// through `ApiClient`'s `attachAccessToken: false`) never gets one. Only
/// this interceptor reads the mark; common headers and logging still apply.
final class AccessTokenInterceptor extends Interceptor {
  AccessTokenInterceptor(this._tokens);

  /// The `RequestOptions.extra` key that skips the access token.
  static const String skipAccessTokenKey = 'white_label.skipAccessToken';

  final AccessTokenSource _tokens;

  @override
  Future<void> onRequest(
    RequestOptions options,
    RequestInterceptorHandler handler,
  ) async {
    options.headers.remove(ApiHeaders.authorization);
    if (options.extra[skipAccessTokenKey] != true) {
      final token = await _tokens.currentAccessToken();
      if (token != null && token.isNotEmpty) {
        options.headers[ApiHeaders.authorization] = 'Bearer $token';
      }
    }
    handler.next(options);
  }
}
