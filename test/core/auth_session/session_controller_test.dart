import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/auth_session/secure_token_store.dart';
import 'package:flutter_white_label/core/auth_session/session_access_token_source.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';

import '../../support/memory_key_value_store.dart';
import '../../support/session_support.dart';

const signedOutNone = SessionSignedOut(SignedOutReason.none);
const signedOutExpired = SessionSignedOut(SignedOutReason.expired);

void main() {
  late FakeTokenStore store;
  late SessionController session;

  setUp(() {
    store = FakeTokenStore();
    session = SessionController(store: store);
  });

  tearDown(() => session.dispose());

  test('starts unknown, without tokens, touching no storage', () {
    expect(session.state, const SessionUnknown());
    expect(session.currentTokens, isNull);
    expect(store.operations, isEmpty);
  });

  group('restore', () {
    test('nothing stored → signed out (none)', () async {
      final result = await session.restore();
      expect(session.state, signedOutNone);
      expect(result.state, signedOutNone);
      expect(result.read, const NoStoredSession());
      expect(result.clear, isNull);
      expect(store.operations, ['read']);
    });

    test('a valid session → active, generation 1, tokens in memory', () async {
      store.readResult = StoredSessionFound(testSession(1));
      await session.restore();
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 1),
      );
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, ['read']);
    });

    for (final problem in StoredSessionProblem.values) {
      test('${problem.name} → cleared, then signed out (none)', () async {
        store.readResult = StoredSessionUnusable(problem);
        final result = await session.restore();
        expect(session.state, signedOutNone);
        expect(result.clear!.succeeded, isTrue);
        expect(store.operations, ['read', 'clear']);
      });

      test(
        '${problem.name} with a failed clear is reported as failed',
        () async {
          store
            ..readResult = StoredSessionUnusable(problem)
            ..failClears = true;
          final result = await session.restore();
          expect(session.state, signedOutNone);
          expect(result.clear!.succeeded, isFalse);
          expect(result.clear!.failure!.operation, TokenStoreOperation.clear);
        },
      );
    }

    test('storage unreadable → signed out (storageUnavailable), nothing '
        'deleted', () async {
      store.readResult = const TokenStorageUnavailable();
      final result = await session.restore();
      expect(
        session.state,
        const SessionSignedOut(SignedOutReason.storageUnavailable),
      );
      expect(result.clear, isNull);
      expect(store.operations, ['read']);
    });

    test('with the real store: exactly one secure read, no writes', () async {
      final storage = MemoryKeyValueStore();
      const binding = SessionBinding(environment: 'staging', apiBaseUrl: 'u');
      await SecureTokenStore(
        storage: storage,
        binding: binding,
      ).write(testSession(1));
      storage.log.clear();
      final real = SessionController(
        store: SecureTokenStore(storage: storage, binding: binding),
      );
      await real.restore();
      expect(real.state, isA<SessionActive>());
      expect(storage.log, ['read ${SecureStorageKeys.apiSession}']);
      await real.dispose();
    });

    test('with the real store: a binding mismatch is cleared', () async {
      final storage = MemoryKeyValueStore();
      await SecureTokenStore(
        storage: storage,
        binding: const SessionBinding(environment: 'staging', apiBaseUrl: 'u'),
      ).write(testSession(1));
      final real = SessionController(
        store: SecureTokenStore(
          storage: storage,
          binding: const SessionBinding(
            environment: 'production',
            apiBaseUrl: 'u',
          ),
        ),
      );
      await real.restore();
      expect(real.state, signedOutNone);
      expect(storage.values, isEmpty);
      await real.dispose();
    });

    test('runs once', () async {
      await session.restore();
      expect(session.restore, throwsStateError);
      expect(store.operations, ['read']);
    });
  });

  group('activate', () {
    test('a new generation, then saved', () async {
      await session.restore();
      final update = await session.activate(testSession(1));
      expect(update.succeeded, isTrue);
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 1),
      );
      expect(store.saved, testSession(1));
    });

    test('generations keep increasing across sessions', () async {
      await session.activate(testSession(1));
      await session.expire(generation: 1);
      await session.activate(testSession(2, accountId: 'acc-2'));
      expect(
        session.state,
        const SessionActive(accountId: 'acc-2', generation: 2),
      );
    });

    test('a failed save is reported, never as success', () async {
      store.failWrites = true;
      final update = await session.activate(testSession(1));
      expect(update.succeeded, isFalse);
      expect(update.failure!.operation, TokenStoreOperation.write);
      expect(session.state, isA<SessionActive>());
    });
  });

  group('rotate', () {
    setUp(() async {
      store.readResult = StoredSessionFound(testSession(1));
      await session.restore();
    });

    test('new tokens and generation, then saved', () async {
      final update = await session.rotate(testTokens(2), generation: 1);
      expect(update!.succeeded, isTrue);
      expect(
        session.state,
        const SessionActive(accountId: 'acc-1', generation: 2),
      );
      expect(session.currentTokens, testTokens(2));
      expect(store.saved, testSession(2));
    });

    test('an outdated generation changes nothing', () async {
      expect(session.rotate(testTokens(2), generation: 7), isNull);
      expect(session.currentTokens, testTokens(1));
      expect(store.operations, ['read']);
    });

    test('a failed save keeps the new tokens in memory and says so', () async {
      store.failWrites = true;
      final update = await session.rotate(testTokens(2), generation: 1);
      expect(update!.succeeded, isFalse);
      expect(session.currentTokens, testTokens(2));
    });
  });

  group('expire', () {
    setUp(() async {
      store.readResult = StoredSessionFound(testSession(1));
      await session.restore();
    });

    test('signed out (expired), tokens dropped, store cleared', () async {
      final update = await session.expire(generation: 1);
      expect(update!.succeeded, isTrue);
      expect(session.state, signedOutExpired);
      expect(session.currentTokens, isNull);
      expect(store.operations, ['read', 'clear']);
    });

    test('a failed clear is reported; the state is still signed out', () async {
      store.failClears = true;
      final update = await session.expire(generation: 1);
      expect(update!.succeeded, isFalse);
      expect(session.state, signedOutExpired);
    });

    test('an outdated generation changes nothing', () async {
      expect(session.expire(generation: 2), isNull);
      expect(session.state, isA<SessionActive>());
    });
  });

  test('changes emits each new state', () async {
    final states = <SessionState>[];
    final sub = session.changes.listen(states.add);
    store.readResult = StoredSessionFound(testSession(1));
    await session.restore();
    await session.rotate(testTokens(2), generation: 1);
    await session.expire(generation: 2);
    await pumpEventQueue();
    expect(states, [
      const SessionActive(accountId: 'acc-1', generation: 1),
      const SessionActive(accountId: 'acc-1', generation: 2),
      signedOutExpired,
    ]);
    await sub.cancel();
  });

  test('store operations run in order', () async {
    await session.activate(testSession(1));
    final rotate = session.rotate(testTokens(2), generation: 1);
    final expire = session.expire(generation: 2);
    await Future.wait([rotate!, expire!]);
    expect(store.operations, ['write', 'write', 'clear']);
    expect(store.saved, isNull);
  });

  test('the access token source reads the current token', () async {
    final source = SessionAccessTokenSource(session);
    expect(await source.currentAccessToken(), isNull);
    await session.activate(testSession(1));
    expect(await source.currentAccessToken(), 'access-1');
    await session.rotate(testTokens(2), generation: 1);
    expect(await source.currentAccessToken(), 'access-2');
    await session.expire(generation: 2);
    expect(await source.currentAccessToken(), isNull);
  });

  test('no token or account ID in toString', () async {
    await session.activate(testSession(1));
    for (final text in [
      session.toString(),
      session.state.toString(),
      SessionAccessTokenSource(session).toString(),
    ]) {
      expect(text, isNot(contains('access-1')));
      expect(text, isNot(contains('refresh-1')));
      expect(text, isNot(contains('acc-1')));
    }
  });
}
