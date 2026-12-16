import 'dart:async';

import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/time/clock.dart';

/// The fixed test time.
final DateTime testNow = DateTime.utc(2026, 12, 16, 12);

final class FakeClock implements Clock {
  FakeClock([DateTime? now]) : current = now ?? testNow;

  DateTime current;

  @override
  DateTime now() => current;
}

/// Tokens named after [n] (`access-n`, `refresh-n`), with the access token
/// valid for [accessFor] and the refresh token for [refreshFor] after
/// [testNow].
AuthTokens testTokens(
  int n, {
  Duration accessFor = const Duration(minutes: 15),
  Duration refreshFor = const Duration(days: 30),
}) => AuthTokens(
  tokenType: 'Bearer',
  accessToken: 'access-$n',
  accessTokenExpiresAt: testNow.add(accessFor),
  refreshToken: 'refresh-$n',
  refreshTokenExpiresAt: testNow.add(refreshFor),
);

StoredSession testSession(
  int n, {
  String accountId = 'acc-1',
  Duration accessFor = const Duration(minutes: 15),
  Duration refreshFor = const Duration(days: 30),
}) => StoredSession(
  tokens: testTokens(n, accessFor: accessFor, refreshFor: refreshFor),
  accountId: accountId,
);

/// A [TokenStore] whose read result is set by the test, recording every
/// operation, with failure injection.
final class FakeTokenStore implements TokenStore {
  FakeTokenStore([this.readResult = const NoStoredSession()]);

  StoredSessionRead readResult;
  StoredSession? saved;
  bool failWrites = false;
  bool failClears = false;

  final List<String> operations = [];

  @override
  Future<StoredSessionRead> read() async {
    operations.add('read');
    return readResult;
  }

  @override
  Future<void> write(StoredSession session) async {
    operations.add('write');
    if (failWrites) {
      throw const TokenStoreException(TokenStoreOperation.write);
    }
    saved = session;
  }

  @override
  Future<void> clear() async {
    operations.add('clear');
    if (failClears) {
      throw const TokenStoreException(TokenStoreOperation.clear);
    }
    saved = null;
  }
}

/// A [TokenRefresher] answered by the test: each call waits for [succeed]
/// or [fail] (or answers at once with [next] when set).
final class FakeTokenRefresher implements TokenRefresher {
  final List<String> refreshTokens = [];
  final List<Completer<AuthTokens>> _pending = [];

  /// Answers every call at once when set.
  FutureOr<AuthTokens> Function(String refreshToken)? next;

  int get calls => refreshTokens.length;

  @override
  Future<AuthTokens> refresh(String refreshToken) async {
    refreshTokens.add(refreshToken);
    final answer = next;
    if (answer != null) {
      return answer(refreshToken);
    }
    final completer = Completer<AuthTokens>();
    _pending.add(completer);
    return completer.future;
  }

  /// Completes the oldest waiting call with [tokens].
  void succeed(AuthTokens tokens) => _pending.removeAt(0).complete(tokens);

  /// Completes the oldest waiting call with [error].
  void fail(Object error) => _pending.removeAt(0).completeError(error);
}
