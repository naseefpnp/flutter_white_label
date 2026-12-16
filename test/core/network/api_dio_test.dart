import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_logging_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_origin_guard_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/request_headers_interceptor.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/network_support.dart';

void main() {
  late FakeHttpAdapter adapter;

  setUp(() => adapter = FakeHttpAdapter());

  group('configuration', () {
    test('base URL, fixed timeouts, bytes, 2xx only, no redirects', () {
      final options = testApiDio(adapter).options;
      expect(options.baseUrl, '$testApiBaseUrl/v1');
      expect(options.connectTimeout, ApiConfig.connectTimeout);
      expect(options.sendTimeout, ApiConfig.sendTimeout);
      expect(options.receiveTimeout, ApiConfig.receiveTimeout);
      expect(options.responseType, ResponseType.bytes);
      expect(options.followRedirects, isFalse);
      expect(options.validateStatus(200), isTrue);
      expect(options.validateStatus(204), isTrue);
      expect(options.validateStatus(299), isTrue);
      expect(options.validateStatus(199), isFalse);
      expect(options.validateStatus(301), isFalse);
      expect(options.validateStatus(404), isFalse);
      expect(options.validateStatus(null), isFalse);
    });

    test('interceptor order: origin guard, headers, access token, '
        'logging', () {
      final interceptors = testApiDio(adapter, logSink: (_) {}).interceptors;
      // Dio keeps its own built-in interceptor first; ours follow in order.
      final ours = [
        for (final i in interceptors)
          if (i is ApiOriginGuardInterceptor ||
              i is RequestHeadersInterceptor ||
              i is AccessTokenInterceptor ||
              i is ApiLoggingInterceptor)
            i.runtimeType,
      ];
      expect(ours, [
        ApiOriginGuardInterceptor,
        RequestHeadersInterceptor,
        AccessTokenInterceptor,
        ApiLoggingInterceptor,
      ]);
      expect(
        testApiDio(adapter).interceptors.whereType<ApiLoggingInterceptor>(),
        isEmpty,
      );
    });

    test('paths are joined to {apiBaseUrl}/v1', () async {
      adapter.enqueueJson({'data': <String, Object?>{}});
      await testApiDio(adapter).get<List<int>>('/events/e1');
      expect(
        adapter.lastRequest.uri.toString(),
        '$testApiBaseUrl/v1/events/e1',
      );
    });

    for (final (baseUrl, expected) in [
      ('https://example.com/backend', 'https://example.com/backend/v1/events'),
      (
        'https://example.com/backend/v1',
        'https://example.com/backend/v1/events',
      ),
      (
        'https://example.com:8443/backend/v1/',
        'https://example.com:8443/backend/v1/events',
      ),
    ]) {
      test('a base path is kept: $baseUrl', () async {
        adapter.enqueueJson({'data': 1});
        await testApiDio(adapter, baseUrl: baseUrl).get<List<int>>('/events');
        expect(adapter.lastRequest.uri.toString(), expected);
      });
    }
  });

  group('origin guard (requests made directly on Dio)', () {
    // ApiClient rejects these paths itself; the guard is the last check on
    // the final URL, so even a direct Dio call cannot leave the API.
    for (final (name, path) in [
      ('an absolute URL', 'https://attacker.example/steal'),
      ('an absolute http URL', 'http://api.test.example-platform.com/v1/me'),
      ('a dot segment leaving the base path', '/../other'),
      ('an encoded dot segment', '/%2e%2e/other'),
      ('a different port', 'https://api.test.example-platform.com:444/v1/me'),
      ('user info', 'https://user@api.test.example-platform.com/v1/me'),
      ('the base path without /v1', '$testApiBaseUrl/other'),
    ]) {
      test('$name is refused before dispatch', () async {
        final tokens = FakeAccessTokens('token-secret');
        final lines = <String>[];
        adapter.enqueueJson({'data': 1});
        final error =
            await testApiDio(
                  adapter,
                  tokens: tokens,
                  logSink: lines.add,
                )
                .get<List<int>>(path)
                .then<Object?>((_) => null, onError: (Object e) => e);
        expect(error, isA<DioException>());
        final cause = (error! as DioException).error;
        expect(cause, isA<StateError>());
        expect('$cause', isNot(contains('attacker')));
        expect(adapter.requests, isEmpty);
        expect(tokens.reads, 0);
        // The refusal is logged without the URL.
        expect(lines, ['GET → unknown (? ms)']);
      });
    }

    test('the guard itself refuses other origins and paths', () {
      final guard = ApiOriginGuardInterceptor(
        Uri.parse('https://example.com/backend/v1'),
      );
      void check(String url, {required bool allowed}) {
        final handler = RequestInterceptorHandler();
        final options = RequestOptions(path: url);
        if (allowed) {
          guard.onRequest(options, handler);
        } else {
          expect(
            () => guard.onRequest(options, handler),
            throwsA(isA<StateError>()),
            reason: url,
          );
        }
      }

      check('https://example.com/backend/v1/events', allowed: true);
      check('https://example.com/backend/v1', allowed: false);
      check('https://example.com/backend/v10/events', allowed: false);
      check('https://example.com/other/v1/events', allowed: false);
      check('https://evil.example/backend/v1/events', allowed: false);
      check('http://example.com/backend/v1/events', allowed: false);
      check('https://example.com:444/backend/v1/events', allowed: false);
      check('https://a@example.com/backend/v1/events', allowed: false);
      check('https://example.com/backend/v1/events#x', allowed: false);
    });
  });

  group('common headers', () {
    test('every request gets them, with a new request ID', () async {
      final dio = testApiDio(adapter);
      adapter
        ..enqueueJson({'data': 1})
        ..enqueueJson({'data': 2});
      await dio.get<List<int>>('/a');
      await dio.get<List<int>>('/b');
      final [first, second] = adapter.requests;
      for (final request in [first, second]) {
        expect(request.header('X-Client-App'), 'dev-sandbox');
        expect(request.header('X-App-Version'), '1.4.0+42');
        expect(request.header('X-Device-Id'), 'test-device-id');
        expect(request.header('X-Platform'), 'android');
        expect(request.header('Accept-Language'), 'en-GB');
      }
      expect(first.header('X-Request-Id'), 'req-1');
      expect(second.header('X-Request-Id'), 'req-2');
    });

    test('replace values set by the caller', () async {
      adapter.enqueueJson({'data': 1});
      await testApiDio(adapter).get<List<int>>(
        '/a',
        options: Options(
          headers: {'X-Client-App': 'other-app', 'X-Request-Id': 'mine'},
        ),
      );
      expect(adapter.lastRequest.header('X-Client-App'), 'dev-sandbox');
      expect(adapter.lastRequest.header('X-Request-Id'), 'req-1');
    });
  });

  group('access token', () {
    test('no Authorization without a token', () async {
      final tokens = FakeAccessTokens();
      adapter.enqueueJson({'data': 1});
      await testApiDio(adapter, tokens: tokens).get<List<int>>('/a');
      expect(adapter.lastRequest.hasHeader('Authorization'), isFalse);
      expect(tokens.reads, 1);
    });

    test('an empty token is not sent', () async {
      adapter.enqueueJson({'data': 1});
      await testApiDio(
        adapter,
        tokens: FakeAccessTokens(''),
      ).get<List<int>>('/a');
      expect(adapter.lastRequest.hasHeader('Authorization'), isFalse);
    });

    test('Bearer token read when each request is sent', () async {
      final tokens = FakeAccessTokens('token-1');
      final dio = testApiDio(adapter, tokens: tokens);
      adapter
        ..enqueueJson({'data': 1})
        ..enqueueJson({'data': 2})
        ..enqueueJson({'data': 3});
      await dio.get<List<int>>('/a');
      tokens.token = 'token-2';
      await dio.get<List<int>>('/a');
      tokens.token = null;
      await dio.get<List<int>>('/a');
      expect(adapter.requests.map((r) => r.header('Authorization')), [
        'Bearer token-1',
        'Bearer token-2',
        null,
      ]);
      expect(tokens.reads, 3);
    });

    test('a caller-set Authorization is never passed through', () async {
      adapter.enqueueJson({'data': 1});
      await testApiDio(adapter).get<List<int>>(
        '/a',
        options: Options(headers: {'Authorization': 'Bearer forged'}),
      );
      expect(adapter.lastRequest.hasHeader('Authorization'), isFalse);
    });
  });

  group('skipping the access token (refresh request)', () {
    Options skip() =>
        Options(extra: {AccessTokenInterceptor.skipAccessTokenKey: true});

    test('no Authorization and the token is not even read', () async {
      final tokens = FakeAccessTokens('token-1');
      adapter.enqueueJson({'data': 1});
      await testApiDio(
        adapter,
        tokens: tokens,
      ).post<List<int>>('/auth/token/refresh', options: skip());
      expect(adapter.lastRequest.hasHeader('Authorization'), isFalse);
      expect(tokens.reads, 0);
    });

    test('common headers and request ID are still sent', () async {
      adapter.enqueueJson({'data': 1});
      await testApiDio(
        adapter,
        tokens: FakeAccessTokens('token-1'),
      ).post<List<int>>('/auth/token/refresh', options: skip());
      final request = adapter.lastRequest;
      for (final header in [
        'X-Client-App',
        'X-App-Version',
        'X-Device-Id',
        'X-Platform',
        'Accept-Language',
      ]) {
        expect(request.hasHeader(header), isTrue, reason: header);
      }
      expect(request.header('X-Request-Id'), 'req-1');
    });

    test('logging still runs', () async {
      final lines = <String>[];
      adapter.enqueueJson({'data': 1});
      await testApiDio(
        adapter,
        tokens: FakeAccessTokens('token-1'),
        logSink: lines.add,
      ).post<List<int>>('/auth/token/refresh', options: skip());
      expect(lines, hasLength(1));
      expect(lines.single, startsWith('POST → 200'));
    });

    test('only that request skips the token', () async {
      final tokens = FakeAccessTokens('token-1');
      final dio = testApiDio(adapter, tokens: tokens);
      adapter
        ..enqueueJson({'data': 1})
        ..enqueueJson({'data': 2});
      await dio.post<List<int>>('/auth/token/refresh', options: skip());
      await dio.get<List<int>>('/me');
      expect(adapter.requests.map((r) => r.header('Authorization')), [
        null,
        'Bearer token-1',
      ]);
    });

    test('a value other than true does not skip', () async {
      adapter.enqueueJson({'data': 1});
      await testApiDio(adapter, tokens: FakeAccessTokens('t')).get<List<int>>(
        '/a',
        options: Options(
          extra: {AccessTokenInterceptor.skipAccessTokenKey: 'yes'},
        ),
      );
      expect(adapter.lastRequest.header('Authorization'), 'Bearer t');
    });
  });

  group('logging', () {
    const secrets = [
      'token-secret',
      'device-secret',
      'query-secret',
      'body-secret',
      'response-secret',
      'problem-secret',
      'person@example.com',
    ];

    void expectNoSecrets(List<String> lines) {
      for (final line in lines) {
        for (final secret in secrets) {
          expect(line, isNot(contains(secret)), reason: line);
        }
      }
    }

    test('method, status, duration and request ID only (no path)', () async {
      final lines = <String>[];
      final dio = testApiDio(
        adapter,
        tokens: FakeAccessTokens('token-secret'),
        context: testRequestContext(deviceId: FakeDeviceId('device-secret')),
        logSink: lines.add,
      );
      adapter.enqueueJson({
        'data': {'email': 'response-secret'},
      });
      await dio.post<List<int>>(
        '/events/e1/registrations',
        queryParameters: {'q': 'query-secret'},
        data: {'email': 'person@example.com', 'note': 'body-secret'},
      );
      expect(lines, hasLength(1));
      expect(
        lines.single,
        matches(
          RegExp(
            r'^POST → 200 \(\d+ ms\) \[req-1\]$',
          ),
        ),
      );
      expectNoSecrets(lines);
    });

    test('error responses log the status, not the body', () async {
      final lines = <String>[];
      adapter.enqueueProblem(422, {
        'code': 'validation_failed',
        'detail': 'problem-secret',
      });
      await expectLater(
        testApiDio(adapter, logSink: lines.add).get<List<int>>(
          '/me',
          queryParameters: {'q': 'query-secret'},
        ),
        throwsA(isA<DioException>()),
      );
      expect(
        lines.single,
        matches(RegExp(r'^GET → 422 \(\d+ ms\) \[req-1\]$')),
      );
      expectNoSecrets(lines);
    });

    test('transport errors log the error kind only', () async {
      final lines = <String>[];
      adapter.enqueueDioError(DioExceptionType.connectionTimeout);
      await expectLater(
        testApiDio(adapter, logSink: lines.add).get<List<int>>(
          '/me',
          queryParameters: {'q': 'query-secret'},
        ),
        throwsA(isA<DioException>()),
      );
      expect(
        lines.single,
        matches(
          RegExp(r'^GET → connectionTimeout \(\d+ ms\) \[req-1\]$'),
        ),
      );
      expectNoSecrets(lines);
    });

    test('sensitive path values never appear, whatever the outcome', () async {
      const path = '/invitations/inv-secret-7Qx/accept';
      final lines = <String>[];
      final dio = testApiDio(adapter, logSink: lines.add);
      adapter
        ..enqueueJson({'data': 1})
        ..enqueueProblem(404, {'code': 'not_found'})
        ..enqueueDioError(DioExceptionType.receiveTimeout);
      await dio.post<List<int>>(path);
      for (var i = 0; i < 2; i++) {
        await expectLater(
          dio.post<List<int>>(path),
          throwsA(isA<DioException>()),
        );
      }
      expect(lines, hasLength(3));
      for (final line in lines) {
        expect(line, isNot(contains('inv-secret-7Qx')), reason: line);
        expect(line, isNot(contains('invitations')), reason: line);
        expect(line, isNot(contains('/')), reason: line);
      }
      expect(lines[0], startsWith('POST → 200 '));
      expect(lines[1], startsWith('POST → 404 '));
      expect(lines[2], startsWith('POST → receiveTimeout '));
    });

    test('allowed in debug builds and the mock variant only', () {
      // Tests run as a debug build.
      expect(apiLoggingAllowed(compiled: BuildVariant.production), isTrue);
      expect(
        apiLoggingAllowed(compiled: BuildVariant.mock, isDebugBuild: false),
        isTrue,
      );
      expect(
        apiLoggingAllowed(
          compiled: BuildVariant.production,
          isDebugBuild: false,
        ),
        isFalse,
      );
    });
  });
}
