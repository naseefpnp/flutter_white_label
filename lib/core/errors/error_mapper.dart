import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

/// Turns a [DataSourceException] into an [AppFailure] (api_contract.md
/// §7.1, mobile_architecture.md §8).
///
/// Pure and stateless: it does not refresh tokens, end sessions or block
/// the app. Authentication (which needs the session) and global handling
/// (which acts on the app) come later and run before this mapping.
///
/// For an [ApiException]:
///
/// 1. A recognized code decides the failure type, whatever the status.
///    The codes are the common codes of §7.1, plus `refresh_token_invalid`
///    (api/authentication.md §5.7: the app ends the session).
/// 2. Otherwise the status decides: 404 → [NotFoundFailure], 409 →
///    [ConflictFailure], 422 → [ValidationFailure], 429 →
///    [RateLimitedFailure], 503 → [ServiceUnavailableFailure], any other
///    5xx → [ServerFailure], anything else (including other 4xx such as
///    401 `invalid_credentials`, and 426 without
///    `app_version_unsupported`) → [UnexpectedFailure].
///
/// Every failure keeps the exception's code (also an unknown one), status,
/// detail and request ID. A [NetworkException] becomes a [NetworkFailure]
/// whose retryability is that of its kind; an [UnexpectedResponseException]
/// becomes an [UnexpectedResponseFailure].
final class ErrorMapper {
  const ErrorMapper();

  AppFailure map(DataSourceException exception) => switch (exception) {
    ApiException() => _api(exception),
    NetworkException(:final kind) => NetworkFailure(
      isRetryable: kind.isRetryable,
    ),
    UnexpectedResponseException(:final status, :final requestId) =>
      UnexpectedResponseFailure(status: status, requestId: requestId),
  };

  AppFailure _api(ApiException e) {
    final code = e.code;
    final status = e.status;
    final detail = e.detail;
    final requestId = e.requestId;

    ValidationFailure validation() => ValidationFailure(
      fieldErrors: e.fieldErrors,
      code: code,
      status: status,
      detail: detail,
      requestId: requestId,
    );
    RateLimitedFailure rateLimited() => RateLimitedFailure(
      retryAfter: e.retryAfter,
      code: code,
      status: status,
      detail: detail,
      requestId: requestId,
    );

    switch (code) {
      case 'bad_request' || 'idempotency_conflict':
        return UnexpectedFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'client_app_unknown':
        return AppConfigurationFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'unauthenticated' ||
          'auth_token_client_mismatch' ||
          'refresh_token_invalid':
        return SessionExpiredFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'reauthentication_required':
        return ReauthenticationRequiredFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'forbidden':
        return ForbiddenFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'client_app_disabled':
        return AppDisabledFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'module_not_enabled':
        return FeatureUnavailableFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'account_inactive':
        return AccountInactiveFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'not_found':
        return NotFoundFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'conflict':
        return ConflictFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'validation_failed':
        return validation();
      case 'app_version_unsupported':
        return UpdateRequiredFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'rate_limited':
        return rateLimited();
      case 'internal_error':
        return ServerFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
      case 'maintenance':
        return ServiceUnavailableFailure(
          code: code,
          status: status,
          detail: detail,
          requestId: requestId,
        );
    }

    return switch (status) {
      404 => NotFoundFailure(
        code: code,
        status: status,
        detail: detail,
        requestId: requestId,
      ),
      409 => ConflictFailure(
        code: code,
        status: status,
        detail: detail,
        requestId: requestId,
      ),
      422 => validation(),
      429 => rateLimited(),
      503 => ServiceUnavailableFailure(
        code: code,
        status: status,
        detail: detail,
        requestId: requestId,
      ),
      >= 500 && < 600 => ServerFailure(
        code: code,
        status: status,
        detail: detail,
        requestId: requestId,
      ),
      _ => UnexpectedFailure(
        code: code,
        status: status,
        detail: detail,
        requestId: requestId,
      ),
    };
  }
}
