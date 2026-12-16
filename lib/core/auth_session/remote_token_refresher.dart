import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/api_response_parser.dart';

/// [TokenRefresher] over the API: `POST /auth/token/refresh` with
/// `{"refreshToken": …}`, answered by `{"data": AuthTokens}`
/// (api/authentication.md §5.7).
///
/// * Sent with `attachAccessToken: false`: the endpoint is public, and no
///   (possibly expired) access token goes with it. Common headers, a new
///   request ID and the path-free log line still apply.
/// * It calls [ApiClient] directly, never through `AuthenticatedExecutor`,
///   so a failing refresh can never trigger another refresh.
/// * The refresh token travels only in the request body, which is never
///   logged; no error repeats it.
final class RemoteTokenRefresher implements TokenRefresher {
  const RemoteTokenRefresher(this._client);

  static const String path = '/auth/token/refresh';

  final ApiClient _client;

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    final json = await _client.post(
      path,
      body: {'refreshToken': refreshToken},
      attachAccessToken: false,
    );
    return ApiResponseParser.single(json, AuthTokens.fromJson);
  }

  @override
  String toString() => 'RemoteTokenRefresher()';
}
