import 'package:flutter_white_label/core/auth_session/stored_session.dart';

/// Where the session layer keeps the signed-in session between launches
/// (mobile_architecture.md §8). The real implementation is
/// `SecureTokenStore`; the mock variant gets a memory-only store in Step 6.
///
/// The store never decides on its own to delete a session: it reports what
/// it found, and the session layer calls [clear] when it decides to.
abstract interface class TokenStore {
  /// The stored session. Never throws for storage problems: an unreadable
  /// store is [TokenStorageUnavailable], which is not the same as
  /// [NoStoredSession].
  Future<StoredSessionRead> read();

  /// Saves [session], replacing the previous one. Throws a
  /// [TokenStoreException] when it could not be saved.
  Future<void> write(StoredSession session);

  /// Removes the stored session. Throws a [TokenStoreException] when it
  /// could not be removed.
  Future<void> clear();
}

/// The result of [TokenStore.read].
sealed class StoredSessionRead {
  const StoredSessionRead();
}

/// Nothing is stored: signed out.
final class NoStoredSession extends StoredSessionRead {
  const NoStoredSession();

  @override
  bool operator ==(Object other) => other is NoStoredSession;

  @override
  int get hashCode => (NoStoredSession).hashCode;

  @override
  String toString() => 'NoStoredSession()';
}

/// A usable session.
final class StoredSessionFound extends StoredSessionRead {
  const StoredSessionFound(this.session);

  final StoredSession session;

  @override
  bool operator ==(Object other) =>
      other is StoredSessionFound && other.session == session;

  @override
  int get hashCode => Object.hash(StoredSessionFound, session);

  @override
  String toString() => 'StoredSessionFound($session)';
}

/// Why a stored entry cannot be used.
enum StoredSessionProblem {
  /// Not a session in the expected format (corrupt or from an unknown
  /// format version).
  malformed,

  /// Issued for another environment or API base URL.
  bindingMismatch,
}

/// Something is stored but cannot be used. It is not deleted here: the
/// session layer treats it as signed out and calls [TokenStore.clear].
final class StoredSessionUnusable extends StoredSessionRead {
  const StoredSessionUnusable(this.problem);

  final StoredSessionProblem problem;

  @override
  bool operator ==(Object other) =>
      other is StoredSessionUnusable && other.problem == problem;

  @override
  int get hashCode => Object.hash(StoredSessionUnusable, problem);

  @override
  String toString() => 'StoredSessionUnusable(${problem.name})';
}

/// The store could not be read (it may be temporary, such as the iOS
/// Keychain before the first unlock). Whatever is stored is kept; the
/// session layer signs out with `storageUnavailable` for this run.
///
/// [cause] and [stackTrace] are kept for diagnostics; [toString] shows
/// neither.
final class TokenStorageUnavailable extends StoredSessionRead {
  const TokenStorageUnavailable({this.cause, this.stackTrace});

  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => 'TokenStorageUnavailable()';
}

/// The token store operation that failed.
enum TokenStoreOperation { write, clear }

/// A session could not be saved or removed. [cause] and [stackTrace] are
/// kept for diagnostics; [toString] shows only the operation.
final class TokenStoreException implements Exception {
  const TokenStoreException(this.operation, {this.cause, this.stackTrace});

  final TokenStoreOperation operation;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => 'TokenStoreException(${operation.name})';
}
