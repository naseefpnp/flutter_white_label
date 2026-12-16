/// The app's API session (mobile_architecture.md §8). Immutable values;
/// they never hold tokens.
sealed class SessionState {
  const SessionState();
}

/// Before the stored session has been restored.
final class SessionUnknown extends SessionState {
  const SessionUnknown();

  @override
  bool operator ==(Object other) => other is SessionUnknown;

  @override
  int get hashCode => (SessionUnknown).hashCode;

  @override
  String toString() => 'SessionUnknown()';
}

/// Signed in as [accountId].
///
/// [generation] increases whenever a session is established or its tokens
/// are refreshed, so a request can tell whether the tokens it was sent with
/// have been replaced since.
final class SessionActive extends SessionState {
  const SessionActive({required this.accountId, required this.generation});

  final String accountId;
  final int generation;

  @override
  bool operator ==(Object other) =>
      other is SessionActive &&
      other.accountId == accountId &&
      other.generation == generation;

  @override
  int get hashCode => Object.hash(SessionActive, accountId, generation);

  /// The account ID is not shown.
  @override
  String toString() => 'SessionActive(generation: $generation)';
}

/// Why there is no session. The authentication feature (Phase 3) adds a
/// reason for signing out on purpose.
enum SignedOutReason {
  /// Never signed in, or nothing usable was stored.
  none,

  /// A session existed and has ended (its refresh token is no longer
  /// accepted). The user is signed out, not in an "expired" session.
  expired,

  /// Secure storage could not be read at startup; stored data is kept and
  /// may be readable on a later launch.
  storageUnavailable,
}

/// Not signed in.
final class SessionSignedOut extends SessionState {
  const SessionSignedOut(this.reason);

  final SignedOutReason reason;

  @override
  bool operator ==(Object other) =>
      other is SessionSignedOut && other.reason == reason;

  @override
  int get hashCode => Object.hash(SessionSignedOut, reason);

  @override
  String toString() => 'SessionSignedOut(${reason.name})';
}
