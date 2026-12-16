import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_refresh_coordinator.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:flutter_white_label/core/time/clock.dart';

/// Runs a call that uses the session and turns it into a [Result]
/// (mobile_architecture.md §8): data source → this executor →
/// `GlobalFailureHandler` → `ErrorMapper`.
///
/// It sees the raw [ApiException] before mapping:
///
/// 1. **Early refresh:** with an active session whose access token expires
///    within [earlyRefreshWindow] ([Clock]), the tokens are refreshed
///    first. If that refresh fails for a transient reason, the call still
///    goes ahead while the token has not expired yet.
/// 2. The call runs. The access token is read when each request is sent,
///    so a retry carries the current token.
/// 3. **`401 unauthenticated`:**
///    * not signed in → [SignInRequiredFailure], no refresh;
///    * the session's generation moved on since the call was sent (another
///      request refreshed it) → retried without refreshing;
///    * otherwise one refresh (shared with concurrent callers), then the
///      call is retried **once**.
///    * The session ended (refresh token rejected or expired) →
///      [SessionExpiredFailure]. A refresh that failed for another reason
///      (network, server, malformed response) → that failure; the session
///      is kept.
///    * Rejected again after the tokens were replaced → the session ends
///      ([SessionExpiredFailure]); there is never a second refresh or
///      retry.
/// 4. Every other [DataSourceException] (including
///    `401 reauthentication_required`, `invalid_credentials` and other
///    codes) goes to the [RepositoryGuard] without a refresh.
///
/// Cancellation (`RequestCancelledException`) and programming errors are
/// not caught. There are no other retries.
final class AuthenticatedExecutor {
  AuthenticatedExecutor({
    required this._session,
    required this._refresh,
    required this._guard,
    required this._clock,
  });

  /// How long before its expiry the access token is refreshed early.
  static const Duration earlyRefreshWindow = Duration(seconds: 60);

  final SessionController _session;
  final SessionRefreshCoordinator _refresh;
  final RepositoryGuard _guard;
  final Clock _clock;

  Future<Result<T>> run<T>(Future<T> Function() call) async {
    // A refresh already attempted by this run: there is never a second.
    RefreshOutcome? refreshed;

    final initial = _session.state;
    final tokens = _session.currentTokens;
    if (initial is SessionActive && tokens != null) {
      final now = _clock.now();
      if (tokens.accessTokenExpiresAt.difference(now) <= earlyRefreshWindow) {
        refreshed = await _refresh.refresh(generation: initial.generation);
        switch (refreshed) {
          case RefreshSessionEnded():
            return Failure(_ended(refreshed));
          case RefreshFailed(:final cause)
              when !tokens.accessTokenExpiresAt.isAfter(now):
            return Failure(_guard.failureOf(cause));
          case RefreshFailed() ||
              RefreshSucceeded() ||
              RefreshAlreadyDone() ||
              RefreshNotSignedIn():
            break;
        }
      }
    }

    final sentWith = _generation();
    final ApiException rejected;
    switch (await _attempt(call)) {
      case _Done(:final result):
        return result;
      case _Unauthenticated(:final error):
        rejected = error;
    }

    final current = _session.state;
    if (current is! SessionActive) {
      return Failure(_signedOut(rejected, wasActive: sentWith != null));
    }
    if (current.generation == sentWith) {
      switch (refreshed) {
        case RefreshFailed(:final cause):
          // The early refresh could not reach a verdict; do not try again.
          return Failure(_guard.failureOf(cause));
        case RefreshSucceeded():
          // Tokens refreshed by this run were rejected right away.
          return Failure(await _endAfterRetry(rejected, current.generation));
        case RefreshSessionEnded() ||
            RefreshAlreadyDone() ||
            RefreshNotSignedIn() ||
            null:
          break;
      }
      final outcome = await _refresh.refresh(generation: current.generation);
      switch (outcome) {
        case RefreshSucceeded() || RefreshAlreadyDone():
          break;
        case RefreshSessionEnded():
          return Failure(_ended(outcome));
        case RefreshFailed(:final cause):
          return Failure(_guard.failureOf(cause));
        case RefreshNotSignedIn():
          return Failure(_signedOut(rejected, wasActive: true));
      }
    }

    // Exactly one retry, with the tokens of the current generation.
    final retriedWith = _generation();
    final second = await _attempt(call);
    switch (second) {
      case _Done(:final result):
        return result;
      case _Unauthenticated(:final error):
        if (retriedWith == null) {
          return Failure(_signedOut(error, wasActive: true));
        }
        return Failure(await _endAfterRetry(error, retriedWith));
    }
  }

  int? _generation() => switch (_session.state) {
    SessionActive(:final generation) => generation,
    _ => null,
  };

  Future<_Attempt<T>> _attempt<T>(Future<T> Function() call) async {
    try {
      return _Done(Success(await call()));
    } on ApiException catch (error) {
      if (error.status == 401 && error.code == 'unauthenticated') {
        return _Unauthenticated(error);
      }
      return _Done(Failure(_guard.failureOf(error)));
    } on DataSourceException catch (error) {
      return _Done(Failure(_guard.failureOf(error)));
    }
  }

  /// The session's refresh token was rejected or had expired.
  AppFailure _ended(RefreshSessionEnded outcome) {
    final cause = outcome.cause;
    // ErrorMapper maps both session-ending codes to SessionExpiredFailure.
    return cause == null
        ? const SessionExpiredFailure()
        : _guard.failureOf(cause);
  }

  /// A 401 while not (or no longer) signed in: an ended session is
  /// [SessionExpiredFailure], otherwise [SignInRequiredFailure].
  AppFailure _signedOut(ApiException error, {required bool wasActive}) {
    final state = _session.state;
    if (wasActive && state == const SessionSignedOut(SignedOutReason.expired)) {
      return _expired(error);
    }
    return SignInRequiredFailure(
      code: error.code,
      status: error.status,
      detail: error.detail,
      requestId: error.requestId,
    );
  }

  /// The current tokens were rejected after a refresh: the session ends.
  Future<AppFailure> _endAfterRetry(ApiException error, int generation) async {
    await _session.expire(generation: generation);
    return _expired(error);
  }

  static SessionExpiredFailure _expired(ApiException error) =>
      SessionExpiredFailure(
        code: error.code,
        status: error.status,
        detail: error.detail,
        requestId: error.requestId,
      );

  @override
  String toString() => 'AuthenticatedExecutor()';
}

sealed class _Attempt<T> {
  const _Attempt();
}

final class _Done<T> extends _Attempt<T> {
  const _Done(this.result);

  final Result<T> result;
}

final class _Unauthenticated<T> extends _Attempt<T> {
  const _Unauthenticated(this.error);

  final ApiException error;
}
