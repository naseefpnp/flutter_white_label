import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';

/// Every failure type, built with the given metadata (non-const, so
/// equality is never identity).
List<AppFailure> allFailures({
  String? code,
  int? status,
  String? detail,
  String? requestId,
}) => [
  UnexpectedFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  AppConfigurationFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  SessionExpiredFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ReauthenticationRequiredFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  SignInRequiredFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ForbiddenFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  FeatureUnavailableFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  AccountInactiveFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  NotFoundFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ConflictFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ValidationFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  RateLimitedFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ServerFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  ServiceUnavailableFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  NetworkFailure(
    isRetryable: true,
    code: code,
    detail: detail,
    requestId: requestId,
  ),
  UnexpectedResponseFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  AppDisabledFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
  UpdateRequiredFailure(
    code: code,
    status: status,
    detail: detail,
    requestId: requestId,
  ),
];

/// An exhaustive switch with no default: adding a failure type without
/// updating it is a compile error.
String nameOf(AppFailure failure) => switch (failure) {
  UnexpectedFailure() => 'UnexpectedFailure',
  AppConfigurationFailure() => 'AppConfigurationFailure',
  SessionExpiredFailure() => 'SessionExpiredFailure',
  ReauthenticationRequiredFailure() => 'ReauthenticationRequiredFailure',
  SignInRequiredFailure() => 'SignInRequiredFailure',
  ForbiddenFailure() => 'ForbiddenFailure',
  FeatureUnavailableFailure() => 'FeatureUnavailableFailure',
  AccountInactiveFailure() => 'AccountInactiveFailure',
  NotFoundFailure() => 'NotFoundFailure',
  ConflictFailure() => 'ConflictFailure',
  ValidationFailure() => 'ValidationFailure',
  RateLimitedFailure() => 'RateLimitedFailure',
  ServerFailure() => 'ServerFailure',
  ServiceUnavailableFailure() => 'ServiceUnavailableFailure',
  NetworkFailure() => 'NetworkFailure',
  UnexpectedResponseFailure() => 'UnexpectedResponseFailure',
  AppDisabledFailure() => 'AppDisabledFailure',
  UpdateRequiredFailure() => 'UpdateRequiredFailure',
};

void main() {
  group('construction and exhaustive handling', () {
    test('all 18 types exist and are distinct', () {
      final names = allFailures().map(nameOf).toList();
      expect(names, hasLength(18));
      expect(names.toSet(), hasLength(18));
    });

    test('toString names the type', () {
      for (final failure in allFailures()) {
        expect(failure.toString(), startsWith('${nameOf(failure)}('));
      }
    });
  });

  group('metadata', () {
    test('is optional and null by default', () {
      for (final failure in allFailures()) {
        expect(failure.code, isNull, reason: nameOf(failure));
        expect(failure.status, isNull, reason: nameOf(failure));
        expect(failure.detail, isNull, reason: nameOf(failure));
        expect(failure.requestId, isNull, reason: nameOf(failure));
      }
    });

    test('is kept as given', () {
      for (final failure in allFailures(
        code: 'some_code',
        status: 418,
        detail: 'A safe explanation.',
        requestId: 'req-1',
      )) {
        expect(failure.code, 'some_code', reason: nameOf(failure));
        expect(failure.detail, 'A safe explanation.', reason: nameOf(failure));
        expect(failure.requestId, 'req-1', reason: nameOf(failure));
        // A network failure never has an HTTP status.
        expect(
          failure.status,
          failure is NetworkFailure ? isNull : 418,
          reason: nameOf(failure),
        );
      }
    });

    test('UnexpectedFailure keeps an unrecognized server code', () {
      const failure = UnexpectedFailure(
        code: 'invalid_credentials',
        status: 401,
      );
      expect(failure.code, 'invalid_credentials');
      expect(failure.status, 401);
    });
  });

  group('equality', () {
    test('same type and metadata are equal, with equal hash codes', () {
      final first = allFailures(code: 'c', status: 400, requestId: 'r');
      final second = allFailures(code: 'c', status: 400, requestId: 'r');
      for (var i = 0; i < first.length; i++) {
        expect(first[i], second[i], reason: nameOf(first[i]));
        expect(first[i].hashCode, second[i].hashCode, reason: nameOf(first[i]));
      }
    });

    test('different types are never equal, even with the same metadata', () {
      final failures = allFailures(code: 'c');
      for (final a in failures) {
        for (final b in failures) {
          if (!identical(a, b)) {
            expect(a == b, isFalse, reason: '${nameOf(a)} vs ${nameOf(b)}');
          }
        }
      }
    });

    test('each metadata field takes part in equality', () {
      const base = NotFoundFailure(
        code: 'not_found',
        status: 404,
        detail: 'd',
        requestId: 'r',
      );
      expect(
        base,
        isNot(
          const NotFoundFailure(
            code: 'other',
            status: 404,
            detail: 'd',
            requestId: 'r',
          ),
        ),
      );
      expect(
        base,
        isNot(
          const NotFoundFailure(
            code: 'not_found',
            status: 400,
            detail: 'd',
            requestId: 'r',
          ),
        ),
      );
      expect(
        base,
        isNot(
          const NotFoundFailure(
            code: 'not_found',
            status: 404,
            detail: 'x',
            requestId: 'r',
          ),
        ),
      );
      expect(
        base,
        isNot(
          const NotFoundFailure(
            code: 'not_found',
            status: 404,
            detail: 'd',
            requestId: 'x',
          ),
        ),
      );
    });

    test('RateLimitedFailure compares its retry delay', () {
      expect(
        RateLimitedFailure(retryAfter: const Duration(seconds: 30)),
        RateLimitedFailure(retryAfter: const Duration(seconds: 30)),
      );
      expect(
        const RateLimitedFailure(retryAfter: Duration(seconds: 30)),
        isNot(const RateLimitedFailure(retryAfter: Duration(seconds: 31))),
      );
      expect(
        const RateLimitedFailure(retryAfter: Duration(seconds: 30)),
        isNot(const RateLimitedFailure()),
      );
    });

    test('NetworkFailure compares its retryability', () {
      expect(
        NetworkFailure(isRetryable: true),
        NetworkFailure(isRetryable: true),
      );
      expect(
        const NetworkFailure(isRetryable: true),
        isNot(const NetworkFailure(isRetryable: false)),
      );
    });

    test('ValidationFailure compares field errors, not field order', () {
      const email = FieldError(code: 'invalid_format', message: 'Email.');
      const name = FieldError(code: 'required', message: 'Name.');
      final a = ValidationFailure(
        fieldErrors: {
          'email': [email],
          'name': [name],
        },
      );
      final b = ValidationFailure(
        fieldErrors: {
          'name': [name],
          'email': [email],
        },
      );
      expect(a, b);
      expect(a.hashCode, b.hashCode);

      expect(
        a,
        isNot(
          ValidationFailure(
            fieldErrors: {
              'email': [email],
            },
          ),
        ),
      );
      // Same errors under different fields.
      expect(
        ValidationFailure(
          fieldErrors: {
            'a': [email, name],
            'b': <FieldError>[],
          },
        ),
        isNot(
          ValidationFailure(
            fieldErrors: {
              'a': [email],
              'b': [name],
            },
          ),
        ),
      );
      // Same errors in a different order within a field.
      expect(
        ValidationFailure(
          fieldErrors: {
            'a': [email, name],
          },
        ),
        isNot(
          ValidationFailure(
            fieldErrors: {
              'a': [name, email],
            },
          ),
        ),
      );
    });

    test('FieldError has value equality', () {
      expect(
        FieldError(code: 'c', message: 'm'),
        FieldError(code: 'c', message: 'm'),
      );
      expect(
        const FieldError(code: 'c', message: 'm'),
        isNot(const FieldError(code: 'c', message: 'n')),
      );
    });
  });

  group('ValidationFailure field errors', () {
    test('are copied and cannot be changed', () {
      final errors = [const FieldError(code: 'required', message: 'm')];
      final source = {'name': errors};
      final failure = ValidationFailure(fieldErrors: source);

      source['other'] = [];
      errors.add(const FieldError(code: 'too_long', message: 'm'));
      expect(failure.fieldErrors.keys, ['name']);
      expect(failure.fieldErrors['name'], hasLength(1));

      expect(
        () => failure.fieldErrors['x'] = [],
        throwsUnsupportedError,
      );
      expect(
        () => failure.fieldErrors['name']!.add(
          const FieldError(code: 'c', message: 'm'),
        ),
        throwsUnsupportedError,
      );
    });

    test('default to empty', () {
      expect(ValidationFailure().fieldErrors, isEmpty);
    });
  });

  group('retryability', () {
    test('only server, service unavailable and rate limited are retryable '
        'by type', () {
      final retryable = {
        for (final failure in allFailures())
          if (failure is! NetworkFailure) nameOf(failure): failure.isRetryable,
      };
      expect(retryable, {
        'UnexpectedFailure': false,
        'AppConfigurationFailure': false,
        'SessionExpiredFailure': false,
        'ReauthenticationRequiredFailure': false,
        'SignInRequiredFailure': false,
        'ForbiddenFailure': false,
        'FeatureUnavailableFailure': false,
        'AccountInactiveFailure': false,
        'NotFoundFailure': false,
        'ConflictFailure': false,
        'ValidationFailure': false,
        'RateLimitedFailure': true,
        'ServerFailure': true,
        'ServiceUnavailableFailure': true,
        'UnexpectedResponseFailure': false,
        'AppDisabledFailure': false,
        'UpdateRequiredFailure': false,
      });
    });

    test('NetworkFailure retryability is whatever its creator states', () {
      expect(const NetworkFailure(isRetryable: true).isRetryable, isTrue);
      expect(const NetworkFailure(isRetryable: false).isRetryable, isFalse);
    });

    test('RateLimitedFailure keeps its retry delay', () {
      const failure = RateLimitedFailure(
        retryAfter: Duration(seconds: 42),
        code: 'rate_limited',
        status: 429,
      );
      expect(failure.retryAfter, const Duration(seconds: 42));
      expect(failure.isRetryable, isTrue);
      expect(const RateLimitedFailure().retryAfter, isNull);
    });
  });

  group('authentication failures', () {
    test('signed out, expired and re-authentication are distinct', () {
      const failures = <AppFailure>[
        SignInRequiredFailure(),
        SessionExpiredFailure(),
        ReauthenticationRequiredFailure(),
      ];
      expect(failures.toSet(), hasLength(3));
      expect(failures[0], isNot(isA<SessionExpiredFailure>()));
      expect(failures[1], isNot(isA<SignInRequiredFailure>()));
      expect(failures[2], isNot(isA<SessionExpiredFailure>()));
      expect(failures.map(nameOf), [
        'SignInRequiredFailure',
        'SessionExpiredFailure',
        'ReauthenticationRequiredFailure',
      ]);
    });
  });

  group('service unavailable', () {
    test('keeps the maintenance code without a separate type', () {
      const maintenance = ServiceUnavailableFailure(
        code: 'maintenance',
        status: 503,
      );
      const plain = ServiceUnavailableFailure(status: 503);

      expect(maintenance.code, 'maintenance');
      expect(plain.code, isNull);
      expect(nameOf(maintenance), 'ServiceUnavailableFailure');
      expect(maintenance, isNot(plain));
      expect(maintenance.isRetryable, isTrue);
    });
  });

  group('app disabled and update required', () {
    test('are distinct failure types', () {
      expect(
        const AppDisabledFailure(code: 'c'),
        isNot(const UpdateRequiredFailure(code: 'c')),
      );
    });
  });

  group('toString', () {
    const secretDetail = 'Your token abc.def.ghi was rejected';
    const secretMessage = 'person@example.com is not valid';

    test('leaves out detail and field error messages', () {
      final failures = [
        ...allFailures(
          code: 'some_code',
          status: 400,
          detail: secretDetail,
          requestId: 'req-1',
        ),
        ValidationFailure(
          code: 'validation_failed',
          status: 422,
          detail: secretDetail,
          fieldErrors: {
            'email': [
              const FieldError(code: 'invalid_format', message: secretMessage),
            ],
          },
        ),
      ];
      for (final failure in failures) {
        final text = failure.toString();
        expect(text, isNot(contains('abc.def.ghi')), reason: text);
        expect(text, isNot(contains('person@example.com')), reason: text);
      }
    });

    test('shows the diagnostic metadata', () {
      expect(
        const NotFoundFailure(
          code: 'not_found',
          status: 404,
          detail: secretDetail,
          requestId: 'req-1',
        ).toString(),
        'NotFoundFailure(code: not_found, status: 404, requestId: req-1)',
      );
      expect(const ServerFailure().toString(), 'ServerFailure()');
      expect(
        const RateLimitedFailure(retryAfter: Duration(seconds: 5)).toString(),
        'RateLimitedFailure(retryAfter: 5s)',
      );
      expect(
        const NetworkFailure(isRetryable: false).toString(),
        'NetworkFailure(retryable: false)',
      );
      expect(
        ValidationFailure(
          fieldErrors: {
            'name': [const FieldError(code: 'required', message: 'm')],
            'email': [
              const FieldError(code: 'invalid_format', message: 'm'),
              const FieldError(code: 'too_long', message: 'm'),
            ],
          },
        ).toString(),
        'ValidationFailure(fieldErrors: '
        '{email: [invalid_format, too_long], name: [required]})',
      );
      expect(
        const FieldError(code: 'c', message: secretMessage).toString(),
        'FieldError(code: c)',
      );
    });
  });
}
