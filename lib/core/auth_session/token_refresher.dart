import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';

/// Exchanges a refresh token for new tokens (api/authentication.md §5.7).
/// Used only by `SessionRefreshCoordinator`.
///
/// Failures are thrown as `DataSourceException`s (an `ApiException` for an
/// error response such as `401 refresh_token_invalid`), exactly as any
/// other API call; anything else is a programming error.
abstract interface class TokenRefresher {
  Future<AuthTokens> refresh(String refreshToken);
}
