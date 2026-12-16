import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/field_error.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:flutter_white_label/core/network/problem_details.dart';

List<int> jsonBody(Object? value) => utf8.encode(jsonEncode(value));

ApiException parse(
  int status, {
  List<int>? body,
  String? retryAfter,
  String? requestIdHeader,
}) => ProblemDetails.toApiException(
  status: status,
  body: body,
  retryAfterHeader: retryAfter,
  requestIdHeader: requestIdHeader,
);

void main() {
  test('reads the contract example (api_contract.md §7)', () {
    final exception = parse(
      422,
      body: jsonBody({
        'type': 'https://errors.example-platform.com/validation_failed',
        'title': 'The request is invalid.',
        'status': 422,
        'code': 'validation_failed',
        'detail': 'One or more fields are invalid.',
        'requestId': '01JFA0M8W1C2D3E4F5G6H7J8KM',
        'errors': {
          'email': [
            {
              'code': 'invalid_format',
              'message': 'Enter a valid email address.',
            },
          ],
        },
      }),
    );
    expect(
      exception,
      ApiException(
        status: 422,
        code: 'validation_failed',
        detail: 'One or more fields are invalid.',
        requestId: '01JFA0M8W1C2D3E4F5G6H7J8KM',
        fieldErrors: {
          'email': [
            const FieldError(
              code: 'invalid_format',
              message: 'Enter a valid email address.',
            ),
          ],
        },
      ),
    );
  });

  test('optional fields may be missing or null', () {
    expect(
      parse(404, body: jsonBody({'code': 'not_found'})),
      ApiException(status: 404, code: 'not_found'),
    );
    expect(
      parse(
        404,
        body: jsonBody({
          'code': 'not_found',
          'detail': null,
          'requestId': null,
          'errors': null,
          'retryAfterSeconds': null,
        }),
      ),
      ApiException(status: 404, code: 'not_found'),
    );
  });

  test('unknown codes are kept', () {
    expect(
      parse(401, body: jsonBody({'code': 'invalid_credentials'})).code,
      'invalid_credentials',
    );
    expect(
      parse(418, body: jsonBody({'code': 'some_future_code'})).code,
      'some_future_code',
    );
  });

  test('the HTTP status wins over the body status', () {
    expect(
      parse(503, body: jsonBody({'code': 'maintenance', 'status': 200})),
      ApiException(status: 503, code: 'maintenance'),
    );
  });

  group('retry delay', () {
    test('from retryAfterSeconds', () {
      expect(
        parse(
          429,
          body: jsonBody({'code': 'rate_limited', 'retryAfterSeconds': 30}),
        ).retryAfter,
        const Duration(seconds: 30),
      );
    });

    test('the body value wins over the header', () {
      expect(
        parse(
          429,
          body: jsonBody({'code': 'rate_limited', 'retryAfterSeconds': 30}),
          retryAfter: '5',
        ).retryAfter,
        const Duration(seconds: 30),
      );
    });

    test('from the Retry-After header (delta seconds)', () {
      expect(
        parse(
          429,
          body: jsonBody({'code': 'rate_limited'}),
          retryAfter: ' 120 ',
        ).retryAfter,
        const Duration(seconds: 120),
      );
      // Also without a problem body.
      expect(
        parse(429, retryAfter: '7').retryAfter,
        const Duration(seconds: 7),
      );
      expect(parse(503, retryAfter: '0').retryAfter, Duration.zero);
    });

    test('ignores invalid values and HTTP dates', () {
      for (final body in [
        {'code': 'rate_limited', 'retryAfterSeconds': -1},
        {'code': 'rate_limited', 'retryAfterSeconds': 1.5},
        {'code': 'rate_limited', 'retryAfterSeconds': '30'},
      ]) {
        expect(parse(429, body: jsonBody(body)).retryAfter, isNull);
      }
      for (final header in [
        'Wed, 21 Oct 2026 07:28:00 GMT',
        '-5',
        '1.5',
        '',
        '99999999999999999999999',
      ]) {
        expect(parse(429, retryAfter: header).retryAfter, isNull);
      }
    });
  });

  group('request ID', () {
    test('falls back to the X-Request-Id header', () {
      expect(
        parse(
          500,
          body: jsonBody({'code': 'internal_error'}),
          requestIdHeader: 'h',
        ).requestId,
        'h',
      );
      expect(parse(502, requestIdHeader: ' h ').requestId, 'h');
      expect(parse(502, requestIdHeader: '  ').requestId, isNull);
    });

    test('the body value wins', () {
      expect(
        parse(
          500,
          body: jsonBody({'code': 'internal_error', 'requestId': 'b'}),
          requestIdHeader: 'h',
        ).requestId,
        'b',
      );
    });
  });

  group('field errors', () {
    test('several fields and errors, in order', () {
      final exception = parse(
        422,
        body: jsonBody({
          'code': 'validation_failed',
          'errors': {
            'name': [
              {'code': 'required', 'message': 'a'},
              {'code': 'too_short', 'message': 'b', 'extra': 1},
            ],
            'email': <Object?>[],
          },
        }),
      );
      expect(exception.fieldErrors['name'], const [
        FieldError(code: 'required', message: 'a'),
        FieldError(code: 'too_short', message: 'b'),
      ]);
      expect(exception.fieldErrors['email'], isEmpty);
    });

    test('a malformed errors object is dropped entirely, the rest is kept', () {
      for (final errors in <Object?>[
        'not an object',
        ['list'],
        {'name': 'not a list'},
        {
          'name': ['not an object'],
        },
        {
          'name': [
            {'code': 'required'},
          ],
        },
        {
          'name': [
            {'code': 1, 'message': 'm'},
          ],
        },
        {
          'ok': [
            {'code': 'c', 'message': 'm'},
          ],
          'bad': [
            {'message': 'm'},
          ],
        },
      ]) {
        final exception = parse(
          422,
          body: jsonBody({
            'code': 'validation_failed',
            'detail': 'd',
            'errors': errors,
          }),
        );
        expect(exception.fieldErrors, isEmpty, reason: '$errors');
        expect(exception.code, 'validation_failed');
        expect(exception.detail, 'd');
      }
    });
  });

  group('bodies that are not problem details keep the status', () {
    test('an HTML page from a proxy', () {
      expect(
        parse(
          502,
          body: utf8.encode('<html><body>Bad Gateway</body></html>'),
          requestIdHeader: 'h',
        ),
        ApiException(status: 502, requestId: 'h'),
      );
    });

    test('empty or missing body', () {
      expect(parse(500), ApiException(status: 500));
      expect(parse(500, body: const []), ApiException(status: 500));
    });

    test('malformed JSON and invalid UTF-8', () {
      expect(
        parse(500, body: utf8.encode('{"code": "internal_error"')),
        ApiException(status: 500),
      );
      expect(
        parse(500, body: const [0xff, 0xfe, 0x00]),
        ApiException(status: 500),
      );
    });

    test('JSON that is not an object', () {
      expect(parse(400, body: jsonBody(['code'])), ApiException(status: 400));
      expect(parse(400, body: jsonBody('text')), ApiException(status: 400));
    });

    test('an object without a usable code: other fields are not read', () {
      for (final body in [
        {'detail': 'd', 'requestId': 'r'},
        {'code': '', 'detail': 'd'},
        {'code': 42, 'detail': 'd'},
        {'code': null, 'detail': 'd'},
      ]) {
        expect(
          parse(400, body: jsonBody(body)),
          ApiException(status: 400),
          reason: '$body',
        );
      }
    });

    test('wrongly typed optional fields are ignored', () {
      expect(
        parse(
          403,
          body: jsonBody({'code': 'forbidden', 'detail': 1, 'requestId': true}),
        ),
        ApiException(status: 403, code: 'forbidden'),
      );
    });
  });
}
