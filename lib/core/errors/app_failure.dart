import 'package:flutter_white_label/core/errors/field_error.dart';

export 'package:flutter_white_label/core/errors/field_error.dart'
    show FieldError;

/// Failures returned to the app by repositories (api_contract.md §7.1,
/// mobile_architecture.md §5).
///
/// A sealed hierarchy: callers `switch` over it exhaustively. Every failure
/// carries the same optional metadata, taken from the API problem details
/// when there was a response and null otherwise (for example for a network
/// failure or a local check):
///
/// * [code]: the stable machine code (`not_found`, `maintenance`, or a
///   module-specific code such as `otp_invalid`). Features branch on it.
/// * [status]: the HTTP status.
/// * [detail]: the server's user-safe explanation.
/// * [requestId]: the correlation ID for support.
///
/// Failures never hold exceptions, stack traces, HTTP client objects or
/// other diagnostics: those stay on the exceptions that the error mapper
/// (Phase 1 step 5, checkpoint 2) turns into failures. User-facing text is
/// chosen by the presentation layer, not stored here.
///
/// Retrying is a fixed property of each type ([isRetryable]), except for
/// [NetworkFailure], whose mapper states it explicitly.
///
/// [toString] is a diagnostic summary that leaves out [detail] and field
/// error messages, which may repeat user input.
///
/// Hand-written (not Freezed), with value equality, like the other core
/// value types.
sealed class AppFailure {
  const AppFailure({this.code, this.status, this.detail, this.requestId});

  /// The stable error code, or null when there is none.
  final String? code;

  /// The HTTP status, or null when there was no HTTP response.
  final int? status;

  /// The server's user-safe explanation, or null.
  final String? detail;

  /// The server's request ID, or null.
  final String? requestId;

  /// Whether repeating the same request may succeed without the user
  /// changing anything.
  bool get isRetryable;

  /// The type name used by [toString].
  String get _name;

  /// Subtype-specific values that take part in equality.
  List<Object?> get _values => const [];

  /// Subtype-specific values shown by [toString] (never user text).
  List<String> get _describe => const [];

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) {
      return true;
    }
    if (other is! AppFailure ||
        other.runtimeType != runtimeType ||
        other.code != code ||
        other.status != status ||
        other.detail != detail ||
        other.requestId != requestId) {
      return false;
    }
    return sameElements(_values, other._values);
  }

  @override
  int get hashCode => Object.hash(
    runtimeType,
    code,
    status,
    detail,
    requestId,
    Object.hashAll(_values),
  );

  @override
  String toString() {
    final parts = [
      if (code != null) 'code: $code',
      if (status != null) 'status: $status',
      if (requestId != null) 'requestId: $requestId',
      ..._describe,
    ];
    return '$_name(${parts.join(', ')})';
  }
}

/// A request the app should not have made, or a server answer that maps to
/// no other failure: `bad_request`, `idempotency_conflict`, and any
/// unrecognized code whose status has no closer failure. [code] keeps the
/// server's code, so a feature can still handle a module-specific one.
final class UnexpectedFailure extends AppFailure {
  const UnexpectedFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'UnexpectedFailure';
}

/// The API does not recognize this client application
/// (`client_app_unknown`), or the bootstrap identity does not match the
/// bundled configuration. Not a blocking state and not the startup
/// configuration error (mobile_architecture.md §11.1).
final class AppConfigurationFailure extends AppFailure {
  const AppConfigurationFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'AppConfigurationFailure';
}

/// A session that existed has ended (refresh token invalid, expired or
/// reused; token bound to another client app). The user must sign in
/// again. Never used for a caller that was not signed in
/// ([SignInRequiredFailure]).
final class SessionExpiredFailure extends AppFailure {
  const SessionExpiredFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'SessionExpiredFailure';
}

/// The session is still valid, but this sensitive action needs fresh
/// authentication (`reauthentication_required`). After re-authenticating,
/// the same action can be repeated.
final class ReauthenticationRequiredFailure extends AppFailure {
  const ReauthenticationRequiredFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'ReauthenticationRequiredFailure';
}

/// The caller is not signed in and the action needs an account. An
/// app-side failure (Phase 1 step 5 decision E-1): unlike
/// [SessionExpiredFailure], no session existed.
final class SignInRequiredFailure extends AppFailure {
  const SignInRequiredFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'SignInRequiredFailure';
}

/// The account may not do this (`forbidden`).
final class ForbiddenFailure extends AppFailure {
  const ForbiddenFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'ForbiddenFailure';
}

/// The module is not entitled for this application (`module_not_enabled`).
final class FeatureUnavailableFailure extends AppFailure {
  const FeatureUnavailableFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'FeatureUnavailableFailure';
}

/// The account is locked, suspended, deactivated or pending deletion
/// (`account_inactive`).
final class AccountInactiveFailure extends AppFailure {
  const AccountInactiveFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'AccountInactiveFailure';
}

/// Not found, or outside the caller's scope (`not_found`).
final class NotFoundFailure extends AppFailure {
  const NotFoundFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'NotFoundFailure';
}

/// The request conflicts with the current state (`conflict`).
final class ConflictFailure extends AppFailure {
  const ConflictFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'ConflictFailure';
}

/// Invalid input (`validation_failed`), with the errors of each field.
final class ValidationFailure extends AppFailure {
  /// [fieldErrors] is copied: the failure cannot be changed afterwards.
  ValidationFailure({
    Map<String, List<FieldError>> fieldErrors = const {},
    super.code,
    super.status,
    super.detail,
    super.requestId,
  }) : fieldErrors = unmodifiableFieldErrors(fieldErrors);

  /// Field name → its errors, in the order received. Unmodifiable.
  final Map<String, List<FieldError>> fieldErrors;

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'ValidationFailure';

  /// Fields compare regardless of their order; each field's errors compare
  /// in order.
  @override
  List<Object?> get _values => fieldErrorsEqualityKey(fieldErrors);

  /// Field names and error codes only, never messages.
  @override
  List<String> get _describe => [?describeFieldErrors(fieldErrors)];
}

/// Too many requests (`rate_limited`). [retryAfter] is the server's delay,
/// when it sent one.
final class RateLimitedFailure extends AppFailure {
  const RateLimitedFailure({
    this.retryAfter,
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  final Duration? retryAfter;

  @override
  bool get isRetryable => true;

  @override
  String get _name => 'RateLimitedFailure';

  @override
  List<Object?> get _values => [retryAfter];

  @override
  List<String> get _describe => [
    if (retryAfter != null) 'retryAfter: ${retryAfter!.inSeconds}s',
  ];
}

/// An unexpected server error (`internal_error`, or any other 5xx except
/// 503).
final class ServerFailure extends AppFailure {
  const ServerFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => true;

  @override
  String get _name => 'ServerFailure';
}

/// The service is temporarily unavailable: any HTTP 503, including planned
/// maintenance (`code: maintenance`). There is no separate maintenance
/// failure; whether a maintenance code also blocks the app is decided
/// outside the failure (mobile_architecture.md §11.1).
final class ServiceUnavailableFailure extends AppFailure {
  const ServiceUnavailableFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => true;

  @override
  String get _name => 'ServiceUnavailableFailure';
}

/// No usable response: timeout, no connectivity, connection or TLS
/// failure. There is no HTTP status.
///
/// Whether retrying can help depends on what went wrong (a timeout can, a
/// rejected certificate cannot), so the mapper that creates this failure
/// states it in [isRetryable]; there is no default.
final class NetworkFailure extends AppFailure {
  const NetworkFailure({
    required this.isRetryable,
    super.code,
    super.detail,
    super.requestId,
  });

  @override
  final bool isRetryable;

  @override
  String get _name => 'NetworkFailure';

  @override
  List<Object?> get _values => [isRetryable];

  @override
  List<String> get _describe => ['retryable: $isRetryable'];
}

/// A response arrived but does not match the contract: malformed body,
/// missing required field, wrong type (api_contract.md §9 rule 3).
final class UnexpectedResponseFailure extends AppFailure {
  const UnexpectedResponseFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'UnexpectedResponseFailure';
}

/// The client application is disabled (`client_app_disabled`).
final class AppDisabledFailure extends AppFailure {
  const AppDisabledFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'AppDisabledFailure';
}

/// This app version is no longer supported (`426 app_version_unsupported`).
final class UpdateRequiredFailure extends AppFailure {
  const UpdateRequiredFailure({
    super.code,
    super.status,
    super.detail,
    super.requestId,
  });

  @override
  bool get isRetryable => false;

  @override
  String get _name => 'UpdateRequiredFailure';
}
