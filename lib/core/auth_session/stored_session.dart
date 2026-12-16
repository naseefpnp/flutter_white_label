import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/network/api_config.dart';

/// A signed-in session as the token store keeps it: the tokens and the
/// account they belong to. The account ID comes from sign-in (Phase 3) and
/// is kept across refreshes, because a refresh response has no account.
///
/// [toString] shows neither tokens nor the account ID.
final class StoredSession {
  StoredSession({required this.tokens, required this.accountId}) {
    if (accountId.isEmpty) {
      throw ArgumentError('must not be empty', 'accountId');
    }
  }

  final AuthTokens tokens;
  final String accountId;

  @override
  bool operator ==(Object other) =>
      other is StoredSession &&
      other.tokens == tokens &&
      other.accountId == accountId;

  @override
  int get hashCode => Object.hash(StoredSession, tokens, accountId);

  @override
  String toString() => 'StoredSession($tokens)';
}

/// What a stored session was issued for: the environment and API base URL
/// (decision D5-06). A session saved under another binding (for example a
/// development build now pointed at a different API) is not used.
final class SessionBinding {
  const SessionBinding({required this.environment, required this.apiBaseUrl});

  /// The binding of the running app.
  SessionBinding.of(RuntimeConfig config, ApiConfig api)
    : this(environment: config.environment.key, apiBaseUrl: api.baseUrl);

  /// The environment name, for example `production`.
  final String environment;

  /// `{apiBaseUrl}/v1`, as [ApiConfig.baseUrl].
  final String apiBaseUrl;

  @override
  bool operator ==(Object other) =>
      other is SessionBinding &&
      other.environment == environment &&
      other.apiBaseUrl == apiBaseUrl;

  @override
  int get hashCode => Object.hash(SessionBinding, environment, apiBaseUrl);

  @override
  String toString() => 'SessionBinding($environment)';
}
