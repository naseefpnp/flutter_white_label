import 'dart:io';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/field_error.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

void main() {
  group('ApiException', () {
    test('keeps its metadata', () {
      final exception = ApiException(
        status: 422,
        code: 'validation_failed',
        detail: 'One or more fields are invalid.',
        requestId: 'req-1',
        fieldErrors: {
          'email': [const FieldError(code: 'invalid_format', message: 'm')],
        },
        retryAfter: const Duration(seconds: 3),
      );
      expect(exception.status, 422);
      expect(exception.code, 'validation_failed');
      expect(exception.detail, 'One or more fields are invalid.');
      expect(exception.requestId, 'req-1');
      expect(exception.fieldErrors['email']!.single.code, 'invalid_format');
      expect(exception.retryAfter, const Duration(seconds: 3));
    });

    test('only the status is required', () {
      final exception = ApiException(status: 502);
      expect(exception.code, isNull);
      expect(exception.detail, isNull);
      expect(exception.requestId, isNull);
      expect(exception.fieldErrors, isEmpty);
      expect(exception.retryAfter, isNull);
    });

    test('value equality, including field errors in any field order', () {
      const a = FieldError(code: 'a', message: 'm');
      const b = FieldError(code: 'b', message: 'm');
      final first = ApiException(
        status: 422,
        code: 'validation_failed',
        fieldErrors: {
          'x': [a],
          'y': [b],
        },
      );
      final second = ApiException(
        status: 422,
        code: 'validation_failed',
        fieldErrors: {
          'y': [b],
          'x': [a],
        },
      );
      expect(first, second);
      expect(first.hashCode, second.hashCode);
      expect(
        first,
        isNot(ApiException(status: 422, code: 'validation_failed')),
      );
      expect(ApiException(status: 400), isNot(ApiException(status: 401)));
      expect(
        ApiException(status: 400, code: 'a'),
        isNot(ApiException(status: 400, code: 'b')),
      );
      expect(
        ApiException(status: 429, retryAfter: const Duration(seconds: 1)),
        isNot(ApiException(status: 429)),
      );
    });

    test('field errors cannot be changed', () {
      final source = {
        'x': [const FieldError(code: 'c', message: 'm')],
      };
      final exception = ApiException(status: 422, fieldErrors: source);
      source['y'] = [];
      expect(exception.fieldErrors.keys, ['x']);
      expect(() => exception.fieldErrors['z'] = [], throwsUnsupportedError);
    });

    test('toString leaves out detail and field messages', () {
      final exception = ApiException(
        status: 422,
        code: 'validation_failed',
        detail: 'person@example.com is taken',
        requestId: 'req-1',
        fieldErrors: {
          'email': [
            const FieldError(
              code: 'invalid_format',
              message: 'person@example.com',
            ),
          ],
        },
        retryAfter: const Duration(seconds: 2),
      );
      expect(
        exception.toString(),
        'ApiException(status: 422, code: validation_failed, '
        'requestId: req-1, retryAfter: 2s, '
        'fieldErrors: {email: [invalid_format]})',
      );
      expect(ApiException(status: 502).toString(), 'ApiException(status: 502)');
    });
  });

  group('NetworkException', () {
    test('kinds and their retryability', () {
      expect(
        {for (final kind in NetworkErrorKind.values) kind: kind.isRetryable},
        {
          NetworkErrorKind.connection: true,
          NetworkErrorKind.connectionTimeout: true,
          NetworkErrorKind.sendTimeout: true,
          NetworkErrorKind.receiveTimeout: true,
          NetworkErrorKind.badCertificate: false,
          NetworkErrorKind.other: false,
        },
      );
      for (final kind in NetworkErrorKind.values) {
        expect(NetworkException(kind).isRetryable, kind.isRetryable);
      }
    });

    test('keeps its cause and stack trace', () {
      const cause = SocketException('Connection refused');
      final stackTrace = StackTrace.current;
      final exception = NetworkException(
        NetworkErrorKind.connection,
        cause: cause,
        stackTrace: stackTrace,
      );
      expect(exception.kind, NetworkErrorKind.connection);
      expect(exception.cause, same(cause));
      expect(exception.stackTrace, same(stackTrace));
    });

    test('equality uses kind and cause, not the stack trace', () {
      const cause = 'cause';
      expect(
        NetworkException(
          NetworkErrorKind.receiveTimeout,
          cause: cause,
          stackTrace: StackTrace.current,
        ),
        const NetworkException(NetworkErrorKind.receiveTimeout, cause: cause),
      );
      expect(
        const NetworkException(NetworkErrorKind.receiveTimeout),
        isNot(const NetworkException(NetworkErrorKind.sendTimeout)),
      );
    });

    test('toString shows only the kind', () {
      const exception = NetworkException(
        NetworkErrorKind.badCertificate,
        cause: HandshakeException('host secret.example.com token=abc'),
      );
      expect(exception.toString(), 'NetworkException(badCertificate)');
    });
  });

  group('UnexpectedResponseException', () {
    test('keeps its reason and optional metadata', () {
      final stackTrace = StackTrace.current;
      final exception = UnexpectedResponseException(
        'missing "data"',
        status: 200,
        requestId: 'req-1',
        cause: const FormatException('x'),
        stackTrace: stackTrace,
      );
      expect(exception.reason, 'missing "data"');
      expect(exception.status, 200);
      expect(exception.requestId, 'req-1');
      expect(exception.cause, isA<FormatException>());
      expect(exception.stackTrace, same(stackTrace));
      expect(const UnexpectedResponseException('r').status, isNull);
    });

    test('equality ignores cause and stack trace', () {
      expect(
        UnexpectedResponseException(
          'r',
          status: 200,
          cause: const FormatException('a'),
          stackTrace: StackTrace.current,
        ),
        const UnexpectedResponseException('r', status: 200),
      );
      expect(
        const UnexpectedResponseException('r'),
        isNot(const UnexpectedResponseException('s')),
      );
    });

    test('toString leaves out the cause', () {
      const exception = UnexpectedResponseException(
        'body is not valid UTF-8 JSON',
        status: 200,
        cause: FormatException('<html>secret page</html>'),
      );
      expect(
        exception.toString(),
        'UnexpectedResponseException(body is not valid UTF-8 JSON, '
        'status: 200)',
      );
    });
  });

  test('all three are DataSourceExceptions, handled exhaustively', () {
    String kindOf(DataSourceException e) => switch (e) {
      ApiException() => 'api',
      NetworkException() => 'network',
      UnexpectedResponseException() => 'unexpected',
    };
    expect(kindOf(ApiException(status: 500)), 'api');
    expect(kindOf(const NetworkException(NetworkErrorKind.other)), 'network');
    expect(kindOf(const UnexpectedResponseException('r')), 'unexpected');
  });
}
