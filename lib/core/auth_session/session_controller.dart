import 'dart:async';

import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/session_reader.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';

/// The result of saving or clearing the stored session. A failure is never
/// reported as success: [failure] holds the [TokenStoreException].
final class TokenStoreUpdate {
  const TokenStoreUpdate.succeeded() : failure = null;
  const TokenStoreUpdate.failed(TokenStoreException this.failure);

  final TokenStoreException? failure;

  bool get succeeded => failure == null;

  @override
  String toString() => succeeded
      ? 'TokenStoreUpdate.succeeded()'
      : 'TokenStoreUpdate.failed($failure)';
}

/// What [SessionController.restore] found and did.
final class SessionRestoreResult {
  const SessionRestoreResult({
    required this.read,
    required this.state,
    this.clear,
  });

  /// What the token store returned (its one read).
  final StoredSessionRead read;

  /// The state after restoring.
  final SessionState state;

  /// The result of clearing an unusable stored session, or null when
  /// nothing was cleared.
  final TokenStoreUpdate? clear;

  @override
  String toString() =>
      'SessionRestoreResult($read, $state${clear == null ? '' : ', $clear'})';
}

/// Owns the session: its state, its tokens (in memory) and the stored copy.
///
/// Features see it only as a [SessionReader]. [currentTokens], [rotate] and
/// [expire] are for the session layer (the access-token source, the
/// refresh coordinator and the authenticated executor).
///
/// * The state changes in memory first; the token store follows. Store
///   operations run one at a time, in order.
/// * Store failures never change the state and are returned as a
///   [TokenStoreUpdate], never reported as success.
/// * Nothing here performs network requests.
final class SessionController implements SessionReader {
  SessionController({required this._store});

  final TokenStore _store;
  final StreamController<SessionState> _changes =
      StreamController<SessionState>.broadcast();

  SessionState _state = const SessionUnknown();
  StoredSession? _session;
  int _generation = 0;
  bool _restoreStarted = false;
  Future<void> _storeQueue = Future<void>.value();

  @override
  SessionState get state => _state;

  @override
  Stream<SessionState> get changes => _changes.stream;

  /// The tokens of the active session, or null when signed out. Session
  /// layer only.
  AuthTokens? get currentTokens => _session?.tokens;

  /// Restores the stored session with one token-store read. Never performs
  /// network requests and never throws for storage problems:
  ///
  /// * nothing stored → [SessionSignedOut] `none`;
  /// * a usable session → [SessionActive];
  /// * an unusable one (malformed, or another binding) → it is cleared,
  ///   then [SessionSignedOut] `none` (a failed clear is reported in
  ///   [SessionRestoreResult.clear]);
  /// * storage unreadable → [SessionSignedOut] `storageUnavailable`;
  ///   nothing is deleted.
  ///
  /// Call once, before anything else changes the session; a second call is
  /// a [StateError].
  Future<SessionRestoreResult> restore() async {
    if (_restoreStarted || _state is! SessionUnknown) {
      throw StateError('The session can be restored only once.');
    }
    _restoreStarted = true;
    final read = await _store.read();
    TokenStoreUpdate? clear;
    switch (read) {
      case NoStoredSession():
        _set(const SessionSignedOut(SignedOutReason.none));
      case StoredSessionFound(:final session):
        _session = session;
        _set(
          SessionActive(
            accountId: session.accountId,
            generation: ++_generation,
          ),
        );
      case StoredSessionUnusable():
        _set(const SessionSignedOut(SignedOutReason.none));
        clear = await _persist(_store.clear);
      case TokenStorageUnavailable():
        _set(const SessionSignedOut(SignedOutReason.storageUnavailable));
    }
    return SessionRestoreResult(read: read, state: _state, clear: clear);
  }

  /// Starts a session after sign-in (Phase 3): a new generation, then the
  /// session is saved.
  Future<TokenStoreUpdate> activate(StoredSession session) {
    _session = session;
    _set(
      SessionActive(accountId: session.accountId, generation: ++_generation),
    );
    return _persist(() => _store.write(session));
  }

  /// Replaces the tokens of the active session of [generation] after a
  /// refresh (a new generation), then saves them. Returns null and changes
  /// nothing when that session is no longer active.
  Future<TokenStoreUpdate>? rotate(
    AuthTokens tokens, {
    required int generation,
  }) {
    final current = _state;
    if (current is! SessionActive || current.generation != generation) {
      return null;
    }
    final session = StoredSession(tokens: tokens, accountId: current.accountId);
    _session = session;
    _set(
      SessionActive(accountId: current.accountId, generation: ++_generation),
    );
    return _persist(() => _store.write(session));
  }

  /// Ends the active session of [generation]: [SessionSignedOut] `expired`,
  /// tokens dropped from memory, then the stored session is cleared.
  /// Returns null and changes nothing when that session is no longer
  /// active.
  Future<TokenStoreUpdate>? expire({required int generation}) {
    final current = _state;
    if (current is! SessionActive || current.generation != generation) {
      return null;
    }
    _session = null;
    _set(const SessionSignedOut(SignedOutReason.expired));
    return _persist(_store.clear);
  }

  /// Closes [changes].
  Future<void> dispose() => _changes.close();

  void _set(SessionState state) {
    if (state == _state) return;
    _state = state;
    if (!_changes.isClosed) _changes.add(state);
  }

  /// Runs [operation] after earlier store operations. Only a
  /// [TokenStoreException] becomes a failed update; anything else is a
  /// programming error and reaches the caller (the queue itself goes on).
  Future<TokenStoreUpdate> _persist(Future<void> Function() operation) {
    final result = _storeQueue.then((_) async {
      try {
        await operation();
        return const TokenStoreUpdate.succeeded();
      } on TokenStoreException catch (error) {
        return TokenStoreUpdate.failed(error);
      }
    });
    _storeQueue = result.then<void>((_) {}, onError: (Object _) {});
    return result;
  }

  @override
  String toString() => 'SessionController($_state)';
}
