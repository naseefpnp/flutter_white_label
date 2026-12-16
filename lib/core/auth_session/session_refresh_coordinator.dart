import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:flutter_white_label/core/time/clock.dart';

/// The result of [SessionRefreshCoordinator.refresh].
sealed class RefreshOutcome {
  const RefreshOutcome();
}

/// The tokens were rotated; the session now has [generation].
/// [persistence] says whether the new tokens were saved: when saving
/// failed, the session goes on in memory, and the stored (now outdated)
/// tokens may end the session at the next launch.
final class RefreshSucceeded extends RefreshOutcome {
  const RefreshSucceeded({required this.generation, required this.persistence});

  final int generation;
  final TokenStoreUpdate persistence;

  @override
  String toString() =>
      'RefreshSucceeded(generation: $generation, $persistence)';
}

/// The session had already moved past the requested generation (another
/// request refreshed it); nothing was sent. Retry with the current token.
final class RefreshAlreadyDone extends RefreshOutcome {
  const RefreshAlreadyDone(this.generation);

  final int generation;

  @override
  String toString() => 'RefreshAlreadyDone(generation: $generation)';
}

/// The session has ended: the refresh token was rejected
/// (`refresh_token_invalid` or `auth_token_client_mismatch`, in [cause]) or
/// had already expired on the device (no [cause]; nothing was sent). The
/// state is [SessionSignedOut] `expired`; [clear] is the result of clearing
/// the stored session (null when another caller had already ended it).
final class RefreshSessionEnded extends RefreshOutcome {
  const RefreshSessionEnded({this.cause, this.clear});

  final ApiException? cause;
  final TokenStoreUpdate? clear;

  @override
  String toString() => 'RefreshSessionEnded(${cause?.code}, $clear)';
}

/// The refresh did not complete (network failure, server error, malformed
/// response, `reauthentication_required` or any other error response). The
/// session and its stored tokens are unchanged.
///
/// A `401 unauthenticated` from the refresh endpoint is not in its contract
/// (api/authentication.md §5.7): [cause] is then an
/// [UnexpectedResponseException] (mapped to `UnexpectedResponseFailure`)
/// wrapping the original [ApiException].
final class RefreshFailed extends RefreshOutcome {
  const RefreshFailed(this.cause);

  final DataSourceException cause;

  @override
  String toString() => 'RefreshFailed($cause)';
}

/// There is no active session to refresh.
final class RefreshNotSignedIn extends RefreshOutcome {
  const RefreshNotSignedIn();

  @override
  String toString() => 'RefreshNotSignedIn()';
}

/// Refreshes the session's tokens, one refresh at a time
/// (mobile_architecture.md §8; api/authentication.md §5.7).
///
/// * Single flight: callers asking for the same generation while a refresh
///   runs get the same result; only one request is sent, and the tokens
///   and generation change once.
/// * A caller whose generation is already outdated gets
///   [RefreshAlreadyDone] without a request.
/// * A refresh token that has expired on the device ([Clock]) ends the
///   session without a request.
/// * Only `refresh_token_invalid` and `auth_token_client_mismatch` end the
///   session (tokens cleared). Every other failure leaves the session and
///   the stored tokens as they were; an unspecified `401 unauthenticated`
///   from the refresh endpoint is reported as an unexpected response.
/// * Programming errors are not caught: they reach every waiting caller.
final class SessionRefreshCoordinator {
  SessionRefreshCoordinator({
    required this._session,
    required this._refresher,
    required this._clock,
  });

  /// Refresh errors that mean the session is over.
  static const Set<String> sessionEndingCodes = {
    'refresh_token_invalid',
    'auth_token_client_mismatch',
  };

  final SessionController _session;
  final TokenRefresher _refresher;
  final Clock _clock;

  int? _inFlightGeneration;
  Future<RefreshOutcome>? _inFlight;

  /// Refreshes the session of [generation] (the generation the caller's
  /// request was sent with).
  Future<RefreshOutcome> refresh({required int generation}) async {
    final state = _session.state;
    if (state is! SessionActive) {
      return const RefreshNotSignedIn();
    }
    if (state.generation != generation) {
      return RefreshAlreadyDone(state.generation);
    }
    final inFlight = _inFlight;
    if (inFlight != null && _inFlightGeneration == generation) {
      return inFlight;
    }
    final run = _run(generation);
    _inFlightGeneration = generation;
    _inFlight = run;
    try {
      return await run;
    } finally {
      if (identical(_inFlight, run)) {
        _inFlight = null;
        _inFlightGeneration = null;
      }
    }
  }

  Future<RefreshOutcome> _run(int generation) async {
    final tokens = _session.currentTokens!;
    if (!tokens.refreshTokenExpiresAt.isAfter(_clock.now())) {
      return RefreshSessionEnded(
        clear: await _session.expire(generation: generation),
      );
    }
    try {
      final fresh = await _refresher.refresh(tokens.refreshToken);
      final saved = _session.rotate(fresh, generation: generation);
      if (saved == null) {
        return _afterSessionChanged();
      }
      // rotate() switched to the new generation before saving.
      final rotated = (_session.state as SessionActive).generation;
      return RefreshSucceeded(generation: rotated, persistence: await saved);
    } on ApiException catch (error, stackTrace) {
      if (error.status == 401 && error.code == 'unauthenticated') {
        // Not a response the refresh contract specifies (§5.7 lists only
        // refresh_token_invalid), so it does not prove the session ended.
        return RefreshFailed(
          UnexpectedResponseException(
            'token refresh answered 401 unauthenticated',
            status: error.status,
            requestId: error.requestId,
            cause: error,
            stackTrace: stackTrace,
          ),
        );
      }
      if (!sessionEndingCodes.contains(error.code)) {
        return RefreshFailed(error);
      }
      return RefreshSessionEnded(
        cause: error,
        clear: await _session.expire(generation: generation),
      );
    } on DataSourceException catch (error) {
      return RefreshFailed(error);
    }
  }

  /// The session was replaced or ended while the refresh ran; the new
  /// tokens are discarded.
  RefreshOutcome _afterSessionChanged() => switch (_session.state) {
    SessionActive(:final generation) => RefreshAlreadyDone(generation),
    _ => const RefreshNotSignedIn(),
  };

  @override
  String toString() => 'SessionRefreshCoordinator()';
}
