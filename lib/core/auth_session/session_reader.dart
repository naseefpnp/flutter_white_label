import 'package:flutter_white_label/core/auth_session/session_state.dart';

/// Read-only access to the session for features and mock modules: the state
/// (with account ID and generation), never a token.
abstract interface class SessionReader {
  /// The current state.
  SessionState get state;

  /// Every later state change (not the current state).
  Stream<SessionState> get changes;
}
