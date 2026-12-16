import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/error_mapper.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

const mapper = ErrorMapper();

AppFailure api(int status, [String? code]) => mapper.map(
  ApiException(status: status, code: code, detail: 'd', requestId: 'r'),
);

void main() {
  group('recognized codes (api_contract.md §7.1)', () {
    final cases = <(int, String, Type)>[
      (400, 'bad_request', UnexpectedFailure),
      (400, 'client_app_unknown', AppConfigurationFailure),
      (401, 'unauthenticated', SessionExpiredFailure),
      (401, 'auth_token_client_mismatch', SessionExpiredFailure),
      (401, 'refresh_token_invalid', SessionExpiredFailure),
      (401, 'reauthentication_required', ReauthenticationRequiredFailure),
      (403, 'forbidden', ForbiddenFailure),
      (403, 'client_app_disabled', AppDisabledFailure),
      (403, 'module_not_enabled', FeatureUnavailableFailure),
      (403, 'account_inactive', AccountInactiveFailure),
      (404, 'not_found', NotFoundFailure),
      (409, 'conflict', ConflictFailure),
      (409, 'idempotency_conflict', UnexpectedFailure),
      (422, 'validation_failed', ValidationFailure),
      (426, 'app_version_unsupported', UpdateRequiredFailure),
      (429, 'rate_limited', RateLimitedFailure),
      (500, 'internal_error', ServerFailure),
      (503, 'maintenance', ServiceUnavailableFailure),
    ];

    for (final (status, code, type) in cases) {
      test('$status $code → $type', () {
        final failure = api(status, code);
        expect(failure.runtimeType, type);
        expect(failure.code, code);
        expect(failure.status, status);
        expect(failure.detail, 'd');
        expect(failure.requestId, 'r');
      });
    }

    test('a recognized code decides even with an unusual status', () {
      expect(api(400, 'not_found'), isA<NotFoundFailure>());
      expect(api(500, 'maintenance'), isA<ServiceUnavailableFailure>());
    });
  });

  group('by status when the code is unknown or missing', () {
    final cases = <(int, String?, Type)>[
      (404, null, NotFoundFailure),
      (404, 'event_not_found', NotFoundFailure),
      (409, 'already_registered', ConflictFailure),
      (422, null, ValidationFailure),
      (429, null, RateLimitedFailure),
      (503, null, ServiceUnavailableFailure),
      (503, 'upstream_down', ServiceUnavailableFailure),
      (500, null, ServerFailure),
      (502, null, ServerFailure),
      (504, 'gateway_timeout', ServerFailure),
      (599, null, ServerFailure),
      (400, null, UnexpectedFailure),
      (401, null, UnexpectedFailure),
      (401, 'invalid_credentials', UnexpectedFailure),
      (403, 'auth_realm_not_accepted', UnexpectedFailure),
      (410, 'challenge_expired', UnexpectedFailure),
      (426, null, UnexpectedFailure),
      (418, 'some_future_code', UnexpectedFailure),
      (304, null, UnexpectedFailure),
      (600, null, UnexpectedFailure),
    ];

    for (final (status, code, type) in cases) {
      test('$status ${code ?? '(no code)'} → $type', () {
        final failure = api(status, code);
        expect(failure.runtimeType, type);
        expect(failure.code, code, reason: 'the server code is kept');
        expect(failure.status, status);
        expect(failure.requestId, 'r');
      });
    }
  });

  test('invalid_credentials never becomes a session failure', () {
    final failure = api(401, 'invalid_credentials');
    expect(failure, isNot(isA<SessionExpiredFailure>()));
    expect(failure, isNot(isA<SignInRequiredFailure>()));
    expect(failure, isNot(isA<ReauthenticationRequiredFailure>()));
    expect(failure.code, 'invalid_credentials');
  });

  test('maintenance is a service-unavailable failure with its code', () {
    expect(
      api(503, 'maintenance'),
      const ServiceUnavailableFailure(
        code: 'maintenance',
        status: 503,
        detail: 'd',
        requestId: 'r',
      ),
    );
    expect(
      api(503),
      const ServiceUnavailableFailure(
        status: 503,
        detail: 'd',
        requestId: 'r',
      ),
    );
  });

  test('validation keeps the field errors', () {
    final errors = {
      'email': [const FieldError(code: 'invalid_format', message: 'm')],
    };
    for (final code in ['validation_failed', null]) {
      expect(
        mapper.map(ApiException(status: 422, code: code, fieldErrors: errors)),
        ValidationFailure(fieldErrors: errors, code: code, status: 422),
      );
    }
  });

  test('rate limiting keeps the retry delay', () {
    for (final code in ['rate_limited', null]) {
      final failure = mapper.map(
        ApiException(
          status: 429,
          code: code,
          retryAfter: const Duration(seconds: 9),
        ),
      );
      expect(
        failure,
        RateLimitedFailure(
          retryAfter: const Duration(seconds: 9),
          code: code,
          status: 429,
        ),
      );
    }
  });

  test('network retryability follows the kind', () {
    for (final kind in NetworkErrorKind.values) {
      expect(
        mapper.map(NetworkException(kind, cause: 'c')),
        NetworkFailure(isRetryable: kind.isRetryable),
        reason: kind.name,
      );
    }
    expect(
      mapper
          .map(const NetworkException(NetworkErrorKind.badCertificate))
          .isRetryable,
      isFalse,
    );
    expect(
      mapper
          .map(const NetworkException(NetworkErrorKind.connection))
          .isRetryable,
      isTrue,
    );
  });

  test('a network failure carries no status or diagnostics', () {
    final failure = mapper.map(
      NetworkException(
        NetworkErrorKind.connection,
        cause: 'host secret.example.com',
        stackTrace: StackTrace.current,
      ),
    );
    expect(failure.status, isNull);
    expect(failure.code, isNull);
    expect(failure.toString(), isNot(contains('secret')));
  });

  test('unexpected responses keep status and request ID, not the reason', () {
    expect(
      mapper.map(
        const UnexpectedResponseException(
          'missing "data"',
          status: 200,
          requestId: 'r',
          cause: FormatException('body'),
        ),
      ),
      const UnexpectedResponseFailure(status: 200, requestId: 'r'),
    );
    expect(
      mapper.map(const UnexpectedResponseException('r')),
      const UnexpectedResponseFailure(),
    );
  });
}
