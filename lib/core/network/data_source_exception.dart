import 'package:flutter_white_label/core/errors/field_error.dart';

/// What a data source throws (mobile_architecture.md §4.2): the same types
/// for remote and mock implementations, so repositories handle both alike.
///
/// * [ApiException]: the API answered with an error status.
/// * [NetworkException]: no usable response arrived.
/// * [UnexpectedResponseException]: a response arrived but does not match
///   the contract.
///
/// The error mapper turns each into an `AppFailure`. Diagnostics (causes,
/// stack traces) stay here and never reach the failure. [toString] never
/// shows response bodies, server text or causes.
sealed class DataSourceException implements Exception {
  const DataSourceException();
}

/// An error response from the API (api_contract.md §7): any status outside
/// 2xx, with the problem details that could be read from its body.
///
/// The HTTP [status] is always kept. A body that is not valid problem
/// details (for example an HTML page from a proxy) leaves [code] and the
/// other body fields null; it never hides the status.
final class ApiException extends DataSourceException {
  /// [fieldErrors] is copied: the exception cannot be changed afterwards.
  ApiException({
    required this.status,
    this.code,
    this.detail,
    this.requestId,
    Map<String, List<FieldError>> fieldErrors = const {},
    this.retryAfter,
  }) : fieldErrors = unmodifiableFieldErrors(fieldErrors);

  /// The HTTP status.
  final int status;

  /// The stable machine code (`code`), kept even when the app does not
  /// recognize it; null when the body had none.
  final String? code;

  /// The user-safe explanation (`detail`).
  final String? detail;

  /// The request ID (`requestId`, else the `X-Request-Id` response header).
  final String? requestId;

  /// Field errors of `validation_failed` (`errors`). Unmodifiable.
  final Map<String, List<FieldError>> fieldErrors;

  /// The delay before retrying (`retryAfterSeconds`, else the `Retry-After`
  /// header).
  final Duration? retryAfter;

  @override
  bool operator ==(Object other) =>
      other is ApiException &&
      other.status == status &&
      other.code == code &&
      other.detail == detail &&
      other.requestId == requestId &&
      other.retryAfter == retryAfter &&
      sameElements(
        fieldErrorsEqualityKey(other.fieldErrors),
        fieldErrorsEqualityKey(fieldErrors),
      );

  @override
  int get hashCode => Object.hash(
    ApiException,
    status,
    code,
    detail,
    requestId,
    retryAfter,
    Object.hashAll(fieldErrorsEqualityKey(fieldErrors)),
  );

  /// Status, code, request ID, retry delay and field codes; never [detail]
  /// or field messages.
  @override
  String toString() {
    final parts = [
      'status: $status',
      if (code != null) 'code: $code',
      if (requestId != null) 'requestId: $requestId',
      if (retryAfter != null) 'retryAfter: ${retryAfter!.inSeconds}s',
      ?describeFieldErrors(fieldErrors),
    ];
    return 'ApiException(${parts.join(', ')})';
  }
}

/// Why no usable response arrived.
///
/// [isRetryable] says whether repeating the same request may succeed. A
/// rejected certificate never fixes itself; an unclassified failure is
/// treated as not retryable because nothing is known about it (the user
/// can still try again; the app does not retry on its own).
enum NetworkErrorKind {
  /// The connection could not be established or was lost (no
  /// connectivity, DNS failure, connection refused or reset).
  connection(isRetryable: true),

  /// Establishing the connection took too long.
  connectionTimeout(isRetryable: true),

  /// Sending the request took too long.
  sendTimeout(isRetryable: true),

  /// Receiving the response took too long.
  receiveTimeout(isRetryable: true),

  /// The TLS handshake or the server certificate was rejected.
  badCertificate(isRetryable: false),

  /// Any other transport failure that could not be classified.
  other(isRetryable: false);

  const NetworkErrorKind({required this.isRetryable});

  final bool isRetryable;
}

/// No usable HTTP response arrived, so there is no status.
///
/// [cause] and [stackTrace] are the original error and its stack trace, for
/// debugging only: [toString] leaves them out, and they never reach a
/// failure.
final class NetworkException extends DataSourceException {
  const NetworkException(this.kind, {this.cause, this.stackTrace});

  final NetworkErrorKind kind;

  /// The underlying error, if any.
  final Object? cause;

  /// Where [cause] was thrown, if known.
  final StackTrace? stackTrace;

  bool get isRetryable => kind.isRetryable;

  /// Equal when [kind] and [cause] are equal; [stackTrace] is diagnostic
  /// only and does not take part.
  @override
  bool operator ==(Object other) =>
      other is NetworkException && other.kind == kind && other.cause == cause;

  @override
  int get hashCode => Object.hash(NetworkException, kind, cause);

  @override
  String toString() => 'NetworkException(${kind.name})';
}

/// A response arrived but does not match the contract (api_contract.md §9
/// rule 3): not JSON, a broken envelope, or a model that cannot be read
/// (missing required field, wrong type).
///
/// [reason] is written by the app and names only what is wrong and where
/// (for example `missing "data"`, or a model's class and field name); it
/// never contains the response body or values from it. [cause] and
/// [stackTrace] are kept for debugging and left out of [toString].
final class UnexpectedResponseException extends DataSourceException {
  const UnexpectedResponseException(
    this.reason, {
    this.status,
    this.requestId,
    this.cause,
    this.stackTrace,
  });

  final String reason;

  /// The HTTP status of the response, when the caller knows it.
  final int? status;

  /// The request ID of the response, when the caller knows it.
  final String? requestId;

  /// The underlying decoding error, if any.
  final Object? cause;

  /// Where [cause] was thrown, if known.
  final StackTrace? stackTrace;

  /// Equal when [reason], [status] and [requestId] are equal; [cause] and
  /// [stackTrace] are diagnostic only and do not take part.
  @override
  bool operator ==(Object other) =>
      other is UnexpectedResponseException &&
      other.reason == reason &&
      other.status == status &&
      other.requestId == requestId;

  @override
  int get hashCode =>
      Object.hash(UnexpectedResponseException, reason, status, requestId);

  @override
  String toString() {
    final parts = [
      reason,
      if (status != null) 'status: $status',
      if (requestId != null) 'requestId: $requestId',
    ];
    return 'UnexpectedResponseException(${parts.join(', ')})';
  }
}
