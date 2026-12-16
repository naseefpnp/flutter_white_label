import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/auth_session/authenticated_executor.dart';
import 'package:flutter_white_label/core/auth_session/remote_token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/session_access_token_source.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_refresh_coordinator.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/core/errors/app_failure.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/network_support.dart';
import '../../support/session_support.dart';

Map<String, Object?> problem(String code) => {'code': code};

Matcher isFailure<F extends AppFailure>() =>
    isA<Failure<Object?>>().having((f) => f.failure, 'failure', isA<F>());

void main() {
  late FakeTokenStore store;
  late SessionController session;
  late FakeTokenRefresher refresher;
  late FakeClock clock;
  late BlockingCubit blocking;
  late FakeHttpAdapter adapter;
  late ApiClient client;
  late AuthenticatedExecutor executor;

  Future<void> start({Duration accessFor = const Duration(minutes: 15)}) async {
    store = FakeTokenStore(
      StoredSessionFound(testSession(1, accessFor: accessFor)),
    );
    session = SessionController(store: store);
    await session.restore();
    store.operations.clear();
  }

  void build() {
    refresher = FakeTokenRefresher();
    clock = FakeClock();
    blocking = BlockingCubit();
    adapter = FakeHttpAdapter();
    client = testApiClient(adapter, tokens: SessionAccessTokenSource(session));
    executor = AuthenticatedExecutor(
      session: session,
      refresh: SessionRefreshCoordinator(
        session: session,
        refresher: refresher,
        clock: clock,
      ),
      guard: RepositoryGuard(handler: GlobalFailureHandler(blocking)),
      clock: clock,
    );
  }

  Future<Result<Object?>> getMe() => executor.run(() => client.get('/me'));

  List<String?> authorizations() =>
      adapter.requests.map((r) => r.header('Authorization')).toList();

  tearDown(() async {
    await session.dispose();
    await blocking.close();
  });

  group('early refresh', () {
    test('within 60 s of expiry: refresh first, then the call', () async {
      await start(accessFor: const Duration(seconds: 30));
      build();
      refresher.next = (_) => testTokens(2);
      adapter.enqueueJson({'data': 1});
      expect(
        await getMe(),
        isA<Success<Object?>>().having((s) => s.value, 'value', {'data': 1}),
      );
      expect(refresher.calls, 1);
      expect(authorizations(), ['Bearer access-2']);
    });

    test('exactly 60 s before expiry still refreshes', () async {
      await start(accessFor: const Duration(seconds: 60));
      build();
      refresher.next = (_) => testTokens(2);
      adapter.enqueueJson({'data': 1});
      await getMe();
      expect(refresher.calls, 1);
    });

    test('more than 60 s before expiry: no refresh', () async {
      await start(accessFor: const Duration(seconds: 61));
      build();
      adapter.enqueueJson({'data': 1});
      await getMe();
      expect(refresher.calls, 0);
      expect(authorizations(), ['Bearer access-1']);
    });

    test('a transient failure with a still-valid token: the call goes '
        'ahead', () async {
      await start(accessFor: const Duration(seconds: 30));
      build();
      refresher.next = (_) =>
          throw const NetworkException(NetworkErrorKind.connection);
      adapter.enqueueJson({'data': 1});
      expect(await getMe(), isA<Success<Object?>>());
      expect(authorizations(), ['Bearer access-1']);
    });

    test('a transient failure with an expired token: that failure, no '
        'call', () async {
      await start(accessFor: Duration.zero);
      build();
      refresher.next = (_) =>
          throw const NetworkException(NetworkErrorKind.connection);
      expect(await getMe(), isFailure<NetworkFailure>());
      expect(adapter.requests, isEmpty);
      expect(session.state, isA<SessionActive>());
    });

    test('a transient early failure is not followed by a second refresh '
        'on 401', () async {
      await start(accessFor: const Duration(seconds: 30));
      build();
      refresher.next = (_) =>
          throw const NetworkException(NetworkErrorKind.connection);
      adapter.enqueueProblem(401, problem('unauthenticated'));
      expect(await getMe(), isFailure<NetworkFailure>());
      expect(refresher.calls, 1);
      expect(adapter.requests, hasLength(1));
    });

    test('a refresh token expired on the device: session expired, no '
        'call', () async {
      await start(accessFor: Duration.zero);
      build();
      clock.current = testNow.add(const Duration(days: 31));
      expect(await getMe(), isFailure<SessionExpiredFailure>());
      expect(adapter.requests, isEmpty);
      expect(refresher.calls, 0);
      expect(session.state, const SessionSignedOut(SignedOutReason.expired));
    });
  });

  group('401 unauthenticated', () {
    setUp(() async {
      await start();
      build();
    });

    test('not signed in → SignInRequiredFailure, no refresh', () async {
      final signedOut = SessionController(store: FakeTokenStore());
      await signedOut.restore();
      final anonymous = AuthenticatedExecutor(
        session: signedOut,
        refresh: SessionRefreshCoordinator(
          session: signedOut,
          refresher: refresher,
          clock: clock,
        ),
        guard: RepositoryGuard(handler: GlobalFailureHandler(blocking)),
        clock: clock,
      );
      final anonymousClient = testApiClient(
        adapter,
        tokens: SessionAccessTokenSource(signedOut),
      );
      adapter.enqueueProblem(401, {
        'code': 'unauthenticated',
        'requestId': 'r-9',
      });
      final result = await anonymous.run(() => anonymousClient.get('/me'));
      expect(result, isFailure<SignInRequiredFailure>());
      expect((result as Failure).failure.requestId, 'r-9');
      expect(refresher.calls, 0);
      expect(authorizations(), [null]);
      await signedOut.dispose();
    });

    test('refresh, then one retry with the new token', () async {
      refresher.next = (_) => testTokens(2);
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueJson({'data': 'ok'});
      expect(
        await getMe(),
        isA<Success<Object?>>().having((s) => s.value, 'value', {'data': 'ok'}),
      );
      expect(refresher.refreshTokens, ['refresh-1']);
      expect(authorizations(), ['Bearer access-1', 'Bearer access-2']);
      expect(store.saved, testSession(2));
    });

    test('retried at most once; rejected again → session expired', () async {
      refresher.next = (_) => testTokens(2);
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueJson({'data': 'never'});
      expect(await getMe(), isFailure<SessionExpiredFailure>());
      expect(adapter.requests, hasLength(2));
      expect(refresher.calls, 1);
      expect(session.state, const SessionSignedOut(SignedOutReason.expired));
      expect(store.operations.last, 'clear');
    });

    test('concurrent requests share one refresh', () async {
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueJson({'data': 1})
        ..enqueueJson({'data': 2})
        ..enqueueJson({'data': 3});
      final results = [for (var i = 0; i < 3; i++) getMe()];
      await pumpEventQueue();
      expect(refresher.calls, 1);
      refresher.succeed(testTokens(2));
      final done = await Future.wait(results);
      expect(done.every((r) => r is Success<Object?>), isTrue);
      expect(refresher.calls, 1);
      expect(authorizations().sublist(3), List.filled(3, 'Bearer access-2'));
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 2),
      );
    });

    test('already refreshed by another request: retry, no refresh', () async {
      adapter
        ..enqueue((options, _) async {
          // Another request rotates the tokens while this one is rejected.
          await session.rotate(testTokens(2), generation: 1);
          return ResponseBody.fromString(
            jsonEncode(problem('unauthenticated')),
            401,
            headers: {
              Headers.contentTypeHeader: ['application/problem+json'],
            },
          );
        })
        ..enqueueJson({'data': 'ok'});
      expect(await getMe(), isA<Success<Object?>>());
      expect(refresher.calls, 0);
      expect(authorizations(), ['Bearer access-1', 'Bearer access-2']);
    });

    for (final code in [
      'refresh_token_invalid',
      'auth_token_client_mismatch',
    ]) {
      test(
        'refresh rejected ($code) → SessionExpiredFailure, signed out',
        () async {
          refresher.next = (_) => throw ApiException(status: 401, code: code);
          adapter.enqueueProblem(401, problem('unauthenticated'));
          final result = await getMe();
          expect(result, isFailure<SessionExpiredFailure>());
          expect((result as Failure).failure.code, code);
          expect(
            session.state,
            const SessionSignedOut(SignedOutReason.expired),
          );
          expect(store.operations, ['clear']);
          expect(adapter.requests, hasLength(1));
        },
      );
    }

    for (final (name, error, type) in [
      (
        'network failure',
        const NetworkException(NetworkErrorKind.connection),
        isFailure<NetworkFailure>(),
      ),
      ('server error', ApiException(status: 500), isFailure<ServerFailure>()),
      (
        'malformed response',
        const UnexpectedResponseException('bad', status: 200),
        isFailure<UnexpectedResponseFailure>(),
      ),
    ]) {
      test('refresh $name → that failure; session and tokens kept', () async {
        refresher.next = (_) => throw error;
        adapter.enqueueProblem(401, problem('unauthenticated'));
        expect(await getMe(), type);
        expect(
          session.state,
          const SessionActive(accountId: 'acc-1', generation: 1),
        );
        expect(session.currentTokens, testTokens(1));
        expect(store.operations, isEmpty);
        expect(adapter.requests, hasLength(1));
      });
    }

    test('API 401 unauthenticated still refreshes and retries; the refresh '
        "endpoint's own 401 unauthenticated → UnexpectedResponseFailure, "
        'session and tokens kept, no retry', () async {
      refresher.next = (_) => throw ApiException(
        status: 401,
        code: 'unauthenticated',
        requestId: 'r-refresh',
      );
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueJson({'data': 'never'});
      final result = await getMe();
      expect(result, isFailure<UnexpectedResponseFailure>());
      final failure = (result as Failure).failure;
      expect(failure.status, 401);
      expect(failure.requestId, 'r-refresh');
      expect(refresher.calls, 1);
      expect(adapter.requests, hasLength(1));
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 1),
      );
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, isEmpty);
      expect(blocking.state, const NoBlocking());
    });

    test('through the API: refresh 401 unauthenticated → '
        'UnexpectedResponseFailure; refresh 401 refresh_token_invalid → '
        'SessionExpiredFailure', () async {
      final viaApi = AuthenticatedExecutor(
        session: session,
        refresh: SessionRefreshCoordinator(
          session: session,
          refresher: RemoteTokenRefresher(client),
          clock: clock,
        ),
        guard: RepositoryGuard(handler: GlobalFailureHandler(blocking)),
        clock: clock,
      );
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueProblem(401, problem('unauthenticated'));
      expect(
        await viaApi.run(() => client.get('/me')),
        isFailure<UnexpectedResponseFailure>(),
      );
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, isEmpty);

      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueProblem(401, problem('refresh_token_invalid'));
      expect(
        await viaApi.run(() => client.get('/me')),
        isFailure<SessionExpiredFailure>(),
      );
      expect(session.state, const SessionSignedOut(SignedOutReason.expired));
      expect(store.operations, ['clear']);
      expect(adapter.requests.map((r) => r.uri.path), [
        '/v1/me',
        '/v1/auth/token/refresh',
        '/v1/me',
        '/v1/auth/token/refresh',
      ]);
    });

    test(
      'a failed save after refresh still retries; the session goes on',
      () async {
        store.failWrites = true;
        refresher.next = (_) => testTokens(2);
        adapter
          ..enqueueProblem(401, problem('unauthenticated'))
          ..enqueueJson({'data': 'ok'});
        expect(await getMe(), isA<Success<Object?>>());
        expect(store.saved, isNull);
        expect(session.currentTokens, testTokens(2));
      },
    );
  });

  group('no refresh', () {
    setUp(() async {
      await start();
      build();
    });

    test('reauthentication_required → ReauthenticationRequiredFailure; '
        'session kept', () async {
      adapter.enqueueProblem(401, problem('reauthentication_required'));
      expect(await getMe(), isFailure<ReauthenticationRequiredFailure>());
      expect(refresher.calls, 0);
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, isEmpty);
    });

    test('invalid_credentials (401) is not a session problem', () async {
      adapter.enqueueProblem(401, problem('invalid_credentials'));
      expect(await getMe(), isFailure<UnexpectedFailure>());
      expect(refresher.calls, 0);
    });

    test('a 401 without a code is not refreshed', () async {
      adapter.enqueueText('Unauthorized', status: 401);
      expect(await getMe(), isFailure<UnexpectedFailure>());
      expect(refresher.calls, 0);
    });

    test('other failures pass through global handling and mapping', () async {
      adapter.enqueueProblem(426, problem('app_version_unsupported'));
      expect(await getMe(), isFailure<UpdateRequiredFailure>());
      expect(blocking.state, const UpdateRequired());
    });
  });

  group('control flow and programming errors', () {
    setUp(() async {
      await start();
      build();
    });

    test('cancellation is rethrown, not a failure', () async {
      final token = ApiCancelToken();
      adapter.enqueueHang();
      final result = executor.run(
        () => client.get('/me', cancelToken: token),
      );
      await pumpEventQueue();
      token.cancel();
      await expectLater(result, throwsA(isA<RequestCancelledException>()));
      expect(refresher.calls, 0);
    });

    test('cancellation of the retry is rethrown too', () async {
      final token = ApiCancelToken();
      refresher.next = (_) => testTokens(2);
      adapter
        ..enqueueProblem(401, problem('unauthenticated'))
        ..enqueueHang();
      final result = executor.run(
        () => client.get('/me', cancelToken: token),
      );
      await pumpEventQueue(times: 50);
      token.cancel();
      await expectLater(result, throwsA(isA<RequestCancelledException>()));
    });

    test('programming errors propagate', () async {
      await expectLater(
        executor.run<void>(() async => throw StateError('bug')),
        throwsStateError,
      );
    });
  });
}
