import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';

/// The access token of the active session, read by `AccessTokenInterceptor`
/// each time a request is sent, so a retried request carries the rotated
/// token. Null when signed out.
final class SessionAccessTokenSource implements AccessTokenSource {
  const SessionAccessTokenSource(this._session);

  final SessionController _session;

  @override
  Future<String?> currentAccessToken() async =>
      _session.currentTokens?.accessToken;

  @override
  String toString() => 'SessionAccessTokenSource()';
}
