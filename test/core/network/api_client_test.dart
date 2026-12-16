import 'dart:io';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/error_mapper.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/network_support.dart';

Matcher throwsNetwork(NetworkErrorKind kind) => throwsA(
  isA<NetworkException>().having((e) => e.kind, 'kind', kind),
);

void main() {
  late FakeHttpAdapter adapter;
  late FakeAccessTokens tokens;
  late ApiClient client;

  setUp(() {
    adapter = FakeHttpAdapter();
    tokens = FakeAccessTokens('token-1');
    client = testApiClient(adapter, tokens: tokens);
  });

  group('methods', () {
    test('GET with query, returns the decoded body', () async {
      adapter.enqueueJson({
        'data': {'id': 'e1'},
      });
      final body = await client.get(
        '/events',
        query: {'cursor': 'c', 'limit': 20},
      );
      expect(body, {
        'data': {'id': 'e1'},
      });
      final request = adapter.lastRequest;
      expect(request.method, 'GET');
      expect(request.uri.path, '/v1/events');
      expect(request.uri.queryParameters, {'cursor': 'c', 'limit': '20'});
      expect(request.body, isNull);
      expect(request.header('Authorization'), 'Bearer token-1');
    });

    for (final (method, call)
        in <(String, Future<Object?> Function(ApiClient))>[
          ('POST', (c) => c.post('/r', body: {'a': 1})),
          ('PUT', (c) => c.put('/r', body: {'a': 1})),
          ('PATCH', (c) => c.patch('/r', body: {'a': 1})),
          ('DELETE', (c) => c.delete('/r', body: {'a': 1})),
        ]) {
      test('$method sends a JSON body', () async {
        adapter.enqueueJson({'data': 'ok'}, status: 201);
        expect(await call(client), {'data': 'ok'});
        final request = adapter.lastRequest;
        expect(request.method, method);
        expect(request.uri.path, '/v1/r');
        expect(request.jsonBody, {'a': 1});
        expect(request.header('Content-Type'), startsWith('application/json'));
        expect(request.header('X-Client-App'), 'dev-sandbox');
        expect(request.header('Authorization'), 'Bearer token-1');
      });
    }

    test('204 No Content returns null', () async {
      adapter.enqueueBytes(const [], status: 204);
      expect(await client.post('/auth/logout'), isNull);
    });

    test('attachAccessToken: false sends no Authorization', () async {
      adapter.enqueueJson({'data': <String, Object?>{}});
      await client.post(
        '/auth/token/refresh',
        body: {'refreshToken': 'r'},
        attachAccessToken: false,
      );
      expect(adapter.lastRequest.hasHeader('Authorization'), isFalse);
      expect(adapter.lastRequest.header('X-Request-Id'), 'req-1');
      expect(tokens.reads, 0);
    });

    test('a retried call reads the updated token', () async {
      adapter
        ..enqueueProblem(401, {'code': 'unauthenticated'})
        ..enqueueJson({'data': 1});
      await expectLater(client.get('/me'), throwsA(isA<ApiException>()));
      tokens.token = 'token-2';
      await client.get('/me');
      expect(adapter.requests.map((r) => r.header('Authorization')), [
        'Bearer token-1',
        'Bearer token-2',
      ]);
      expect(adapter.requests.map((r) => r.header('X-Request-Id')), [
        'req-1',
        'req-2',
      ]);
    });
  });

  group('paths stay relative to the API', () {
    const secret = 'p4th-secret';
    for (final (name, path) in [
      ('no leading slash', 'events/$secret'),
      ('empty', ''),
      ('protocol-relative host', '//attacker.example/path'),
      ('protocol-relative host with secret', '//$secret.example/x'),
      ('absolute https URL', 'https://attacker.example/$secret'),
      ('absolute http URL', 'http://attacker.example/x'),
      ('mailto scheme', 'mailto:$secret@attacker.example'),
      ('javascript scheme', 'javascript:$secret'),
      ('scheme after a slash-less word', 'evil:/x'),
      ('query injection', '/x?token=$secret'),
      ('encoded-looking query', '/x?'),
      ('fragment injection', '/x#$secret'),
      ('dot-dot segment', '/../other'),
      ('dot-dot inside', '/events/../../other/$secret'),
      ('single dot segment', '/./x'),
      ('trailing dot-dot', '/events/..'),
      ('encoded dot-dot', '/%2e%2e/other'),
      ('mixed-case encoded dot-dot', '/%2E%2e/other'),
      ('half-encoded dot-dot', '/.%2e/other'),
      ('encoded single dot', '/%2E/x'),
      ('encoded slash', '/%2F%2Fattacker.example/x'),
      ('lower-case encoded slash', '/a%2fb'),
      ('encoded backslash', '/a%5Cb'),
      ('backslash', r'/a\b'),
      ('backslash host trick', r'/\attacker.example/x'),
      ('double slash inside', '/events//x'),
      ('trailing slash', '/events/'),
      ('only a slash', '/'),
      ('space', '/a b'),
      ('tab', '/a\tb'),
      ('newline (header injection)', '/a\r\nHost: attacker.example'),
      ('NUL', '/a\u0000b'),
      ('DEL', '/a\u007fb'),
      ('broken percent-encoding', '/a%zz'),
      ('truncated percent-encoding', '/a%2'),
      ('lone percent', '/a%'),
    ]) {
      test('$name is rejected before sending', () async {
        try {
          await client.get(path);
          fail('expected an ArgumentError');
        } on ArgumentError catch (e) {
          expect(e.message, startsWith('Invalid API path: '));
          // The path may hold a secret; the error never repeats it.
          expect(e.toString(), isNot(contains(secret)));
          expect(e.toString(), isNot(contains('attacker')));
          expect(e.invalidValue, isNull);
        }
        expect(adapter.requests, isEmpty);
        expect(tokens.reads, 0);
      });
    }

    for (final (path, sentPath) in [
      ('/events/e1', '/v1/events/e1'),
      ('/@attacker.example', '/v1/@attacker.example'),
      ('/a:b', '/v1/a:b'),
      ('/events/e%20one', '/v1/events/e%20one'),
      ('/events/...', '/v1/events/...'),
      ('/events/.well', '/v1/events/.well'),
    ]) {
      test('"$path" stays on the API host and path', () async {
        adapter.enqueueJson({'data': 1});
        await client.get(path);
        final uri = adapter.lastRequest.uri;
        expect(uri.host, 'api.test.example-platform.com');
        expect(uri.scheme, 'https');
        expect(uri.userInfo, isEmpty);
        expect(uri.path, sentPath);
        expect(adapter.lastRequest.header('Authorization'), 'Bearer token-1');
      });
    }

    test('a base path is kept', () async {
      final based = testApiClient(
        adapter,
        tokens: tokens,
        baseUrl: 'https://example.com/backend/v1',
      );
      adapter.enqueueJson({'data': 1});
      await based.get('/events', query: {'limit': 2});
      expect(
        adapter.lastRequest.uri.toString(),
        'https://example.com/backend/v1/events?limit=2',
      );
    });
  });

  group('error responses', () {
    test('problem details become an ApiException', () async {
      adapter.enqueueProblem(
        422,
        {
          'code': 'validation_failed',
          'detail': 'One or more fields are invalid.',
          'requestId': 'server-req',
          'errors': {
            'email': [
              {'code': 'invalid_format', 'message': 'Enter a valid email.'},
            ],
          },
        },
      );
      await expectLater(
        client.post('/x', body: {'email': 'x'}),
        throwsA(
          ApiException(
            status: 422,
            code: 'validation_failed',
            detail: 'One or more fields are invalid.',
            requestId: 'server-req',
            fieldErrors: {
              'email': [
                const FieldError(
                  code: 'invalid_format',
                  message: 'Enter a valid email.',
                ),
              ],
            },
          ),
        ),
      );
    });

    test('Retry-After and the echoed request ID from headers', () async {
      adapter.enqueueProblem(
        429,
        {'code': 'rate_limited'},
        headers: {
          'retry-after': ['12'],
          'x-request-id': ['echoed-id'],
        },
      );
      await expectLater(
        client.get('/x'),
        throwsA(
          ApiException(
            status: 429,
            code: 'rate_limited',
            requestId: 'echoed-id',
            retryAfter: const Duration(seconds: 12),
          ),
        ),
      );
    });

    test('without an echoed request ID, the sent one is kept', () async {
      adapter.enqueueProblem(404, {'code': 'not_found'});
      await expectLater(
        client.get('/x'),
        throwsA(
          ApiException(status: 404, code: 'not_found', requestId: 'req-1'),
        ),
      );
    });

    test('an HTML proxy page keeps its status, with no code', () async {
      adapter.enqueueText(
        '<html><body>502 Bad Gateway</body></html>',
        status: 502,
      );
      await expectLater(
        client.get('/x'),
        throwsA(ApiException(status: 502, requestId: 'req-1')),
      );
    });

    test('a malformed error body keeps its status', () async {
      adapter.enqueueText(
        '{"code": "internal_err',
        status: 500,
        contentType: 'application/problem+json',
      );
      await expectLater(
        client.get('/x'),
        throwsA(ApiException(status: 500, requestId: 'req-1')),
      );
    });

    test('an empty error body keeps its status', () async {
      adapter.enqueueBytes(const [], status: 503);
      await expectLater(
        client.get('/x'),
        throwsA(ApiException(status: 503, requestId: 'req-1')),
      );
    });

    test('unknown codes and maintenance are kept as received', () async {
      adapter
        ..enqueueProblem(401, {'code': 'invalid_credentials'})
        ..enqueueProblem(503, {'code': 'maintenance'});
      await expectLater(
        client.post('/auth/password/login'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.code,
            'code',
            'invalid_credentials',
          ),
        ),
      );
      await expectLater(
        client.get('/app/bootstrap'),
        throwsA(
          isA<ApiException>().having((e) => e.code, 'code', 'maintenance'),
        ),
      );
    });

    test('a 3xx response is an error response, not followed', () async {
      adapter.enqueueBytes(
        const [],
        status: 302,
        headers: {
          'location': ['https://elsewhere.example.com/'],
        },
      );
      await expectLater(
        client.get('/x'),
        throwsA(ApiException(status: 302, requestId: 'req-1')),
      );
      expect(adapter.requests, hasLength(1));
    });
  });

  group('successful responses that are not JSON', () {
    test('a malformed body is an unexpected response with metadata', () async {
      adapter.enqueueText(
        '{"data": ',
        contentType: 'application/json',
        headers: {
          'x-request-id': ['echoed-id'],
        },
      );
      await expectLater(
        client.get('/x'),
        throwsA(
          const UnexpectedResponseException(
            'body is not valid UTF-8 JSON',
            status: 200,
            requestId: 'echoed-id',
          ),
        ),
      );
    });

    test('an HTML page with 200 and an empty 200', () async {
      adapter
        ..enqueueText('<html></html>')
        ..enqueueBytes(const []);
      for (var i = 0; i < 2; i++) {
        await expectLater(
          client.get('/x'),
          throwsA(
            isA<UnexpectedResponseException>()
                .having((e) => e.status, 'status', 200)
                .having((e) => e.cause, 'cause', isA<FormatException>()),
          ),
        );
      }
    });

    test('the reason never contains the body', () async {
      adapter.enqueueText('<html>secret-page-content</html>');
      try {
        await client.get('/x');
        fail('expected an exception');
      } on UnexpectedResponseException catch (e) {
        expect(e.toString(), isNot(contains('secret-page-content')));
      }
    });
  });

  group('transport errors', () {
    void Function(FakeHttpAdapter) dio(
      DioExceptionType type, {
      Object? error,
    }) =>
        (adapter) => adapter.enqueueDioError(type, error: error);
    void Function(FakeHttpAdapter) raw(Object error) =>
        (adapter) => adapter.enqueueError(error);

    final cases = <(String, void Function(FakeHttpAdapter), NetworkErrorKind)>[
      (
        'connection timeout',
        dio(DioExceptionType.connectionTimeout),
        NetworkErrorKind.connectionTimeout,
      ),
      (
        'send timeout',
        dio(DioExceptionType.sendTimeout),
        NetworkErrorKind.sendTimeout,
      ),
      (
        'receive timeout',
        dio(DioExceptionType.receiveTimeout),
        NetworkErrorKind.receiveTimeout,
      ),
      (
        'bad certificate',
        dio(DioExceptionType.badCertificate),
        NetworkErrorKind.badCertificate,
      ),
      (
        'connection error',
        dio(
          DioExceptionType.connectionError,
          error: const SocketException('refused'),
        ),
        NetworkErrorKind.connection,
      ),
      (
        'connection error without a cause',
        dio(DioExceptionType.connectionError),
        NetworkErrorKind.connection,
      ),
      (
        'TLS handshake reported as a connection error',
        dio(
          DioExceptionType.connectionError,
          error: const HandshakeException('bad handshake'),
        ),
        NetworkErrorKind.badCertificate,
      ),
      (
        'raw SocketException (unknown)',
        raw(const SocketException('Failed host lookup')),
        NetworkErrorKind.connection,
      ),
      (
        'raw HandshakeException (unknown)',
        raw(const HandshakeException('CERTIFICATE_VERIFY_FAILED')),
        NetworkErrorKind.badCertificate,
      ),
      (
        'raw TlsException (unknown)',
        raw(const TlsException('tls')),
        NetworkErrorKind.badCertificate,
      ),
      (
        'raw HttpException (unknown)',
        raw(const HttpException('Connection closed before full header')),
        NetworkErrorKind.other,
      ),
    ];

    for (final (name, enqueue, kind) in cases) {
      test('$name → ${kind.name}', () async {
        enqueue(adapter);
        await expectLater(client.get('/x'), throwsNetwork(kind));
      });
    }

    test('TLS failures are not retryable; connection and timeouts are', () {
      const mapper = ErrorMapper();
      expect(
        mapper
            .map(const NetworkException(NetworkErrorKind.badCertificate))
            .isRetryable,
        isFalse,
      );
      for (final kind in [
        NetworkErrorKind.connection,
        NetworkErrorKind.connectionTimeout,
        NetworkErrorKind.receiveTimeout,
      ]) {
        expect(mapper.map(NetworkException(kind)).isRetryable, isTrue);
      }
    });

    test('keeps the cause, never shows it', () async {
      const cause = SocketException('Failed host lookup: secret.example.com');
      adapter.enqueueError(cause);
      try {
        await client.get('/x');
        fail('expected an exception');
      } on NetworkException catch (e) {
        expect(e.cause, same(cause));
        expect(e.stackTrace, isNotNull);
        expect(e.toString(), 'NetworkException(connection)');
      }
    });
  });

  group('programming errors are not converted', () {
    test('an error thrown by the transport is rethrown', () async {
      adapter.enqueueError(StateError('adapter bug'));
      await expectLater(
        client.get('/x'),
        throwsA(
          isA<StateError>().having((e) => e.message, 'message', 'adapter bug'),
        ),
      );
    });

    test(
      'an error thrown by a header provider is rethrown with its stack',
      () async {
        final failing = testApiClient(
          adapter,
          context: testRequestContext(deviceId: _ThrowingDeviceId()),
        );
        try {
          await failing.get('/x');
          fail('expected an exception');
        } on ArgumentError catch (e, stackTrace) {
          expect(e.message, 'device id bug');
          expect(stackTrace.toString(), contains('_ThrowingDeviceId.deviceId'));
        }
        expect(adapter.requests, isEmpty);
      },
    );

    test('an error thrown by the access token source is rethrown', () async {
      final failing = testApiClient(adapter, tokens: _ThrowingTokens());
      await expectLater(failing.get('/x'), throwsA(isA<TypeError>()));
    });

    // Reports this client's setup makes impossible: a StateError with Dio's
    // stack trace, never a (retryable) NetworkException or a Dio type.
    for (final (name, type) in [
      ('a transform timeout', DioExceptionType.transformTimeout),
      ('an unknown error without a cause', DioExceptionType.unknown),
      ('a bad response without a response', DioExceptionType.badResponse),
    ]) {
      test('$name is a StateError, not a network failure', () async {
        adapter.enqueueDioError(type);
        try {
          await client.get('/x');
          fail('expected a StateError');
        } on StateError catch (e, stackTrace) {
          expect(e.message, startsWith('Unexpected HTTP client state: '));
          expect(e.message, isNot(contains('Dio')));
          expect(e.message, isNot(contains('example-platform')));
          // Dio's own stack trace (the request's call site), not the place
          // the StateError was built.
          expect(stackTrace.toString(), contains('DioMixin.request'));
          expect(stackTrace.toString(), isNot(contains('_programmingError')));
        }
      });
    }

    test('a transform timeout is never mapped as retryable', () async {
      adapter.enqueueDioError(DioExceptionType.transformTimeout);
      final error = await client
          .get('/x')
          .then<Object?>((_) => null, onError: (Object e) => e);
      expect(error, isNot(isA<DataSourceException>()));
      expect(error, isNot(isA<DioException>()));
    });

    test('an origin guard refusal is rethrown as its StateError', () async {
      final dio = testApiDio(adapter, tokens: tokens);
      dio.options.baseUrl = 'https://attacker.example/v1';
      await expectLater(ApiClient(dio).get('/x'), throwsStateError);
      expect(adapter.requests, isEmpty);
      expect(tokens.reads, 0);
    });

    test('no response queued is a test bug, not a network failure', () async {
      await expectLater(client.get('/x'), throwsStateError);
    });
  });

  group('cancellation', () {
    test('cancelling a running request', () async {
      adapter.enqueueHang();
      final token = ApiCancelToken();
      final call = client.get('/x', cancelToken: token);
      await Future<void>.delayed(Duration.zero);
      token.cancel();
      expect(token.isCancelled, isTrue);
      await expectLater(call, throwsA(isA<RequestCancelledException>()));
    });

    test('an already cancelled token never reaches the adapter', () async {
      final token = ApiCancelToken()..cancel();
      await expectLater(
        client.get('/x', cancelToken: token),
        throwsA(isA<RequestCancelledException>()),
      );
      expect(adapter.requests, isEmpty);
    });

    test(
      'is not a data source exception, so never a network failure',
      () async {
        final token = ApiCancelToken()..cancel();
        Object? caught;
        try {
          await client.get('/x', cancelToken: token);
        } on DataSourceException catch (e) {
          fail('cancellation must not be a DataSourceException: $e');
        } on RequestCancelledException catch (e) {
          caught = e;
        }
        expect(caught, isA<RequestCancelledException>());
        expect(caught, isNot(isA<DataSourceException>()));
        expect(caught.toString(), 'RequestCancelledException()');
      },
    );
  });

  test('header names follow api_contract.md §4', () {
    expect(ApiHeaders.clientApp, 'X-Client-App');
    expect(ApiHeaders.appVersion, 'X-App-Version');
    expect(ApiHeaders.deviceId, 'X-Device-Id');
    expect(ApiHeaders.platform, 'X-Platform');
    expect(ApiHeaders.acceptLanguage, 'Accept-Language');
    expect(ApiHeaders.requestId, 'X-Request-Id');
    expect(ApiHeaders.authorization, 'Authorization');
  });

  test('no AppFailure is produced by the client', () async {
    adapter.enqueueProblem(500, {'code': 'internal_error'});
    await expectLater(
      client.get('/x'),
      throwsA(allOf(isA<ApiException>(), isNot(isA<AppFailure>()))),
    );
  });
}

final class _ThrowingDeviceId implements DeviceIdProvider {
  @override
  Future<String> deviceId() async => throw ArgumentError('device id bug');
}

final class _ThrowingTokens implements AccessTokenSource {
  @override
  Future<String?> currentAccessToken() async {
    final Object value = 1;
    return value as String;
  }
}
