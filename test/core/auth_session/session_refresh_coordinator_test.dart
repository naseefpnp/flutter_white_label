import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/auth_session/remote_token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_refresh_coordinator.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/network_support.dart';
import '../../support/session_support.dart';

const active1 = SessionActive(accountId: 'acc-1', generation: 1);
const signedOutExpired = SessionSignedOut(SignedOutReason.expired);

void main() {
  late FakeTokenStore store;
  late SessionController session;
  late FakeTokenRefresher refresher;
  late FakeClock clock;
  late SessionRefreshCoordinator coordinator;

  setUp(() async {
    store = FakeTokenStore(StoredSessionFound(testSession(1)));
    session = SessionController(store: store);
    await session.restore();
    store.operations.clear();
    refresher = FakeTokenRefresher();
    clock = FakeClock();
    coordinator = SessionRefreshCoordinator(
      session: session,
      refresher: refresher,
      clock: clock,
    );
  });

  tearDown(() => session.dispose());

  group('success', () {
    test('rotates the tokens, saves them, one new generation', () async {
      refresher.next = (_) => testTokens(2);
      final outcome = await coordinator.refresh(generation: 1);
      expect(outcome, isA<RefreshSucceeded>());
      outcome as RefreshSucceeded;
      expect(outcome.generation, 2);
      expect(outcome.persistence.succeeded, isTrue);
      expect(refresher.refreshTokens, ['refresh-1']);
      expect(session.currentTokens, testTokens(2));
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 2),
      );
      expect(store.saved, testSession(2));
    });

    test(
      'concurrent callers share one refresh and one new generation',
      () async {
        final states = <SessionState>[];
        final sub = session.changes.listen(states.add);
        final outcomes = [
          for (var i = 0; i < 5; i++) coordinator.refresh(generation: 1),
        ];
        await pumpEventQueue();
        expect(refresher.calls, 1);
        refresher.succeed(testTokens(2));
        final results = await Future.wait(outcomes);
        expect(results.toSet(), hasLength(1));
        expect(results.first, isA<RefreshSucceeded>());
        expect(store.operations, ['write']);
        await pumpEventQueue();
        expect(states, [
          const SessionActive(accountId: 'acc-1', generation: 2),
        ]);
        await sub.cancel();
      },
    );

    test('a caller with an outdated generation sends nothing', () async {
      refresher.next = (_) => testTokens(2);
      await coordinator.refresh(generation: 1);
      final late = await coordinator.refresh(generation: 1);
      expect(late, isA<RefreshAlreadyDone>());
      expect((late as RefreshAlreadyDone).generation, 2);
      expect(refresher.calls, 1);
    });

    test('a later refresh for the new generation runs again', () async {
      refresher.next = (rt) => testTokens(rt == 'refresh-1' ? 2 : 3);
      await coordinator.refresh(generation: 1);
      final second = await coordinator.refresh(generation: 2);
      expect((second as RefreshSucceeded).generation, 3);
      expect(refresher.refreshTokens, ['refresh-1', 'refresh-2']);
    });

    test(
      'a failed save is reported, not hidden; the session goes on',
      () async {
        store.failWrites = true;
        refresher.next = (_) => testTokens(2);
        final outcome =
            await coordinator.refresh(generation: 1) as RefreshSucceeded;
        expect(outcome.persistence.succeeded, isFalse);
        expect(
          outcome.persistence.failure!.operation,
          TokenStoreOperation.write,
        );
        expect(session.currentTokens, testTokens(2));
        expect(store.saved, isNull);
      },
    );
  });

  group('the session ends', () {
    for (final code in [
      'refresh_token_invalid',
      'auth_token_client_mismatch',
    ]) {
      test('$code → tokens cleared, signed out (expired)', () async {
        refresher.next = (_) => throw ApiException(status: 401, code: code);
        final outcome = await coordinator.refresh(generation: 1);
        expect(outcome, isA<RefreshSessionEnded>());
        outcome as RefreshSessionEnded;
        expect(outcome.cause!.code, code);
        expect(outcome.clear!.succeeded, isTrue);
        expect(session.state, signedOutExpired);
        expect(session.currentTokens, isNull);
        expect(store.operations, ['clear']);
      });
    }

    test('a failed clear is reported as failed', () async {
      store.failClears = true;
      refresher.next = (_) =>
          throw ApiException(status: 401, code: 'refresh_token_invalid');
      final outcome =
          await coordinator.refresh(generation: 1) as RefreshSessionEnded;
      expect(outcome.clear!.succeeded, isFalse);
      expect(outcome.clear!.failure!.operation, TokenStoreOperation.clear);
      expect(session.state, signedOutExpired);
    });

    test('concurrent callers all see the end; one request', () async {
      final outcomes = [
        for (var i = 0; i < 3; i++) coordinator.refresh(generation: 1),
      ];
      await pumpEventQueue();
      refresher.fail(ApiException(status: 401, code: 'refresh_token_invalid'));
      final results = await Future.wait(outcomes);
      expect(results.every((r) => r is RefreshSessionEnded), isTrue);
      expect(refresher.calls, 1);
      expect(store.operations, ['clear']);
    });

    test(
      'a refresh token expired on the device ends it without a request',
      () async {
        clock.current = testNow.add(const Duration(days: 31));
        final outcome = await coordinator.refresh(generation: 1);
        expect(outcome, isA<RefreshSessionEnded>());
        expect((outcome as RefreshSessionEnded).cause, isNull);
        expect(refresher.calls, 0);
        expect(session.state, signedOutExpired);
      },
    );

    test('after the end, refresh is not possible', () async {
      refresher.next = (_) =>
          throw ApiException(status: 401, code: 'refresh_token_invalid');
      await coordinator.refresh(generation: 1);
      expect(
        await coordinator.refresh(generation: 1),
        isA<RefreshNotSignedIn>(),
      );
      expect(refresher.calls, 1);
    });
  });

  group('the session is kept', () {
    for (final (name, error) in <(String, DataSourceException)>[
      (
        'a network failure',
        const NetworkException(NetworkErrorKind.connection),
      ),
      ('a timeout', const NetworkException(NetworkErrorKind.receiveTimeout)),
      ('a server error', ApiException(status: 500)),
      ('maintenance', ApiException(status: 503, code: 'maintenance')),
      (
        'a malformed response',
        const UnexpectedResponseException('bad', status: 200),
      ),
      (
        'reauthentication required',
        ApiException(status: 401, code: 'reauthentication_required'),
      ),
      ('rate limiting', ApiException(status: 429, code: 'rate_limited')),
    ]) {
      test('$name → RefreshFailed; tokens and storage untouched', () async {
        refresher.next = (_) => throw error;
        final outcome = await coordinator.refresh(generation: 1);
        expect(outcome, isA<RefreshFailed>());
        expect((outcome as RefreshFailed).cause, same(error));
        expect(session.state, active1);
        expect(session.currentTokens, testTokens(1));
        expect(store.operations, isEmpty);
      });
    }

    test('an unspecified 401 unauthenticated from the refresh endpoint is '
        'an unexpected response; the session is kept', () async {
      final original = ApiException(
        status: 401,
        code: 'unauthenticated',
        requestId: 'r-7',
      );
      refresher.next = (_) => throw original;
      final outcome = await coordinator.refresh(generation: 1);
      expect(outcome, isA<RefreshFailed>());
      final cause = (outcome as RefreshFailed).cause;
      expect(cause, isA<UnexpectedResponseException>());
      cause as UnexpectedResponseException;
      expect(cause.status, 401);
      expect(cause.requestId, 'r-7');
      expect(cause.cause, same(original));
      expect(cause.stackTrace, isNotNull);
      expect(session.state, active1);
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, isEmpty);
    });

    test('after a failure, the next caller may try again', () async {
      refresher.next = (_) =>
          throw const NetworkException(NetworkErrorKind.connection);
      await coordinator.refresh(generation: 1);
      refresher.next = (_) => testTokens(2);
      expect(await coordinator.refresh(generation: 1), isA<RefreshSucceeded>());
      expect(refresher.calls, 2);
    });
  });

  test('not signed in → RefreshNotSignedIn, no request', () async {
    final signedOut = SessionController(store: FakeTokenStore());
    await signedOut.restore();
    final outcome = await SessionRefreshCoordinator(
      session: signedOut,
      refresher: refresher,
      clock: clock,
    ).refresh(generation: 1);
    expect(outcome, isA<RefreshNotSignedIn>());
    expect(refresher.calls, 0);
    await signedOut.dispose();
  });

  test(
    'a session replaced during the refresh discards the new tokens',
    () async {
      final outcome = coordinator.refresh(generation: 1);
      await pumpEventQueue();
      await session.activate(testSession(9, accountId: 'acc-9'));
      refresher.succeed(testTokens(2));
      expect(await outcome, isA<RefreshAlreadyDone>());
      expect(session.currentTokens, testTokens(9));
    },
  );

  test(
    'programming errors reach every caller and are not translated',
    () async {
      final outcomes = [
        coordinator.refresh(generation: 1),
        coordinator.refresh(generation: 1),
      ];
      await pumpEventQueue();
      refresher.fail(StateError('bug'));
      for (final outcome in outcomes) {
        await expectLater(outcome, throwsStateError);
      }
      expect(session.state, active1);
    },
  );

  group('RemoteTokenRefresher (api/authentication.md §5.7)', () {
    late FakeHttpAdapter adapter;
    late FakeAccessTokens accessTokens;
    late RemoteTokenRefresher remote;

    setUp(() {
      adapter = FakeHttpAdapter();
      accessTokens = FakeAccessTokens('access-1');
      remote = RemoteTokenRefresher(
        testApiClient(adapter, tokens: accessTokens),
      );
    });

    test(
      'POST /auth/token/refresh with the refresh token; no Authorization',
      () async {
        adapter.enqueueJson({'data': testTokens(2).toJson()});
        expect(await remote.refresh('refresh-1'), testTokens(2));
        final request = adapter.lastRequest;
        expect(request.method, 'POST');
        expect(request.uri.path, '/v1/auth/token/refresh');
        expect(jsonDecode(utf8.decode(request.body!)), {
          'refreshToken': 'refresh-1',
        });
        expect(request.hasHeader('Authorization'), isFalse);
        expect(accessTokens.reads, 0);
        for (final header in [
          'X-Client-App',
          'X-App-Version',
          'X-Device-Id',
          'X-Platform',
          'X-Request-Id',
        ]) {
          expect(request.hasHeader(header), isTrue, reason: header);
        }
      },
    );

    test('the refresh token is never logged', () async {
      final lines = <String>[];
      final logged = RemoteTokenRefresher(
        testApiClient(adapter, logSink: lines.add),
      );
      adapter.enqueueProblem(401, {'code': 'refresh_token_invalid'});
      await expectLater(
        logged.refresh('refresh-secret'),
        throwsA(isA<ApiException>()),
      );
      expect(lines.single, isNot(contains('refresh')));
    });

    test('refresh_token_invalid is an ApiException with its code', () async {
      adapter.enqueueProblem(401, {'code': 'refresh_token_invalid'});
      await expectLater(
        remote.refresh('refresh-1'),
        throwsA(
          isA<ApiException>().having(
            (e) => e.code,
            'code',
            'refresh_token_invalid',
          ),
        ),
      );
    });

    test('a malformed body is an UnexpectedResponseException', () async {
      adapter.enqueueJson({
        'data': {'tokenType': 'Bearer'},
      });
      await expectLater(
        remote.refresh('refresh-1'),
        throwsA(isA<UnexpectedResponseException>()),
      );
    });

    test('with the coordinator: rotation through the API', () async {
      final viaApi = SessionRefreshCoordinator(
        session: session,
        refresher: remote,
        clock: clock,
      );
      adapter.enqueueJson({'data': testTokens(2).toJson()});
      expect(await viaApi.refresh(generation: 1), isA<RefreshSucceeded>());
      expect(session.currentTokens, testTokens(2));
    });

    test('with the coordinator: 401 refresh_token_invalid ends the '
        'session', () async {
      final viaApi = SessionRefreshCoordinator(
        session: session,
        refresher: remote,
        clock: clock,
      );
      adapter.enqueueProblem(401, {'code': 'refresh_token_invalid'});
      expect(await viaApi.refresh(generation: 1), isA<RefreshSessionEnded>());
      expect(session.state, signedOutExpired);
      expect(store.operations, ['clear']);
    });

    test(
      'with the coordinator: 401 unauthenticated keeps the session',
      () async {
        final viaApi = SessionRefreshCoordinator(
          session: session,
          refresher: remote,
          clock: clock,
        );
        adapter.enqueueProblem(401, {'code': 'unauthenticated'});
        final outcome = await viaApi.refresh(generation: 1);
        expect(
          (outcome as RefreshFailed).cause,
          isA<UnexpectedResponseException>(),
        );
        expect(session.state, active1);
        expect(session.currentTokens, testTokens(1));
        expect(store.operations, isEmpty);
      },
    );

    test(
      'with the coordinator: a malformed response keeps the session',
      () async {
        final viaApi = SessionRefreshCoordinator(
          session: session,
          refresher: remote,
          clock: clock,
        );
        adapter.enqueueText('<html>');
        expect(await viaApi.refresh(generation: 1), isA<RefreshFailed>());
        expect(session.currentTokens, testTokens(1));
        expect(store.operations, isEmpty);
      },
    );
  });
}
