import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/secure_token_store.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';

import '../../support/memory_key_value_store.dart';

const binding = SessionBinding(
  environment: 'production',
  apiBaseUrl: 'https://api.example-platform.com/v1',
);

final AuthTokens tokens = AuthTokens(
  tokenType: 'Bearer',
  accessToken: 'access-secret',
  accessTokenExpiresAt: DateTime.utc(2026, 12, 16, 10, 15),
  refreshToken: 'refresh-secret',
  refreshTokenExpiresAt: DateTime.utc(2027, 1, 15),
);

final StoredSession session = StoredSession(
  tokens: tokens,
  accountId: 'acc-secret',
);

const malformed = StoredSessionUnusable(StoredSessionProblem.malformed);

void main() {
  late MemoryKeyValueStore storage;
  late SecureTokenStore store;

  setUp(() {
    storage = MemoryKeyValueStore();
    store = SecureTokenStore(storage: storage, binding: binding);
  });

  /// The JSON entry as a valid store writes it, with [change] applied.
  String entry([void Function(Map<String, Object?> json)? change]) {
    final json = <String, Object?>{
      'format': 1,
      'binding': {
        'environment': binding.environment,
        'apiBaseUrl': binding.apiBaseUrl,
      },
      'accountId': 'acc-secret',
      'tokens': tokens.toJson(),
    };
    change?.call(json);
    return jsonEncode(json);
  }

  group('save and restore', () {
    test('a saved session is restored', () async {
      await store.write(session);
      expect(await store.read(), StoredSessionFound(session));
    });

    test('a new store instance (next launch) restores it', () async {
      await store.write(session);
      final next = SecureTokenStore(storage: storage, binding: binding);
      expect(await next.read(), StoredSessionFound(session));
    });

    test('one entry under one key; a restore is exactly one read', () async {
      await store.write(session);
      expect(storage.values.keys, [SecureStorageKeys.apiSession]);
      storage.log.clear();
      await store.read();
      expect(storage.log, ['read ${SecureStorageKeys.apiSession}']);
    });

    test('the stored format', () async {
      await store.write(session);
      expect(
        jsonDecode(storage.values[SecureStorageKeys.apiSession]!),
        jsonDecode(entry()),
      );
    });

    test('a write replaces the previous session', () async {
      await store.write(session);
      final rotated = StoredSession(
        tokens: AuthTokens(
          tokenType: 'Bearer',
          accessToken: 'access-2',
          accessTokenExpiresAt: DateTime.utc(2026, 12, 16, 11),
          refreshToken: 'refresh-2',
          refreshTokenExpiresAt: DateTime.utc(2027, 1, 16),
        ),
        accountId: 'acc-secret',
      );
      await store.write(rotated);
      expect(await store.read(), StoredSessionFound(rotated));
    });
  });

  test('nothing stored → NoStoredSession, not an error', () async {
    expect(await store.read(), const NoStoredSession());
  });

  group('malformed stored data', () {
    for (final (name, text) in [
      ('not JSON', '{"format": 1, "tokens": access-secret'),
      ('empty text', ''),
      ('a JSON list', '[1]'),
      ('a JSON string', '"access-secret"'),
      ('no format', entry((j) => j.remove('format'))),
      ('a future format', entry((j) => j['format'] = 2)),
      ('format as text', entry((j) => j['format'] = '1')),
      ('no binding', entry((j) => j.remove('binding'))),
      ('binding not an object', entry((j) => j['binding'] = 'production')),
      (
        'binding without base URL',
        entry((j) => j['binding'] = {'environment': 'production'}),
      ),
      ('no account', entry((j) => j.remove('accountId'))),
      ('empty account', entry((j) => j['accountId'] = '')),
      ('numeric account', entry((j) => j['accountId'] = 7)),
      ('no tokens', entry((j) => j.remove('tokens'))),
      ('tokens not an object', entry((j) => j['tokens'] = 'access-secret')),
      (
        'tokens missing a field',
        entry(
          (j) => (j['tokens']! as Map<String, Object?>).remove('refreshToken'),
        ),
      ),
      (
        'tokens with an empty access token',
        entry(
          (j) => (j['tokens']! as Map<String, Object?>)['accessToken'] = '',
        ),
      ),
      (
        'tokens with a bad expiry',
        entry(
          (j) =>
              (j['tokens']! as Map<String, Object?>)['accessTokenExpiresAt'] =
                  'never',
        ),
      ),
    ]) {
      test('$name → malformed, and the entry is kept', () async {
        storage.values[SecureStorageKeys.apiSession] = text;
        final result = await store.read();
        expect(result, malformed);
        expect(result.toString(), isNot(contains('secret')));
        expect(storage.values[SecureStorageKeys.apiSession], text);
        expect(storage.deletes, 0);
      });
    }
  });

  group('binding', () {
    for (final (name, other) in [
      (
        'another environment',
        const SessionBinding(
          environment: 'staging',
          apiBaseUrl: 'https://api.example-platform.com/v1',
        ),
      ),
      (
        'another API base URL',
        const SessionBinding(
          environment: 'production',
          apiBaseUrl: 'https://other.example-platform.com/v1',
        ),
      ),
    ]) {
      test(
        'a session saved for $name is not used (kept until cleared)',
        () async {
          await SecureTokenStore(
            storage: storage,
            binding: other,
          ).write(session);
          expect(
            await store.read(),
            const StoredSessionUnusable(StoredSessionProblem.bindingMismatch),
          );
          expect(storage.deletes, 0);
        },
      );
    }
  });

  group('clear', () {
    test('removes the session', () async {
      await store.write(session);
      await store.clear();
      expect(storage.values, isEmpty);
      expect(await store.read(), const NoStoredSession());
    });

    test('clearing an empty store is fine', () async {
      await store.clear();
      expect(await store.read(), const NoStoredSession());
    });

    test('only the session is removed', () async {
      storage.values[SecureStorageKeys.deviceId] = 'device';
      await store.write(session);
      await store.clear();
      expect(storage.values.keys, [SecureStorageKeys.deviceId]);
    });
  });

  group('storage failures', () {
    test('a read failure is TokenStorageUnavailable, not empty', () async {
      await store.write(session);
      storage.failReads = true;
      final result = await store.read();
      expect(result, isA<TokenStorageUnavailable>());
      expect(result, isNot(const NoStoredSession()));
      final unavailable = result as TokenStorageUnavailable;
      expect(unavailable.cause, isA<SecureStorageException>());
      expect(unavailable.stackTrace, isNotNull);
      expect(result.toString(), 'TokenStorageUnavailable()');
    });

    test('a read failure deletes nothing', () async {
      await store.write(session);
      storage.failReads = true;
      await store.read();
      expect(storage.deletes, 0);
      storage.failReads = false;
      expect(await store.read(), StoredSessionFound(session));
    });

    test('a write failure is thrown, and nothing is saved', () async {
      storage.failWrites = true;
      try {
        await store.write(session);
        fail('expected a TokenStoreException');
      } on TokenStoreException catch (e) {
        expect(e.operation, TokenStoreOperation.write);
        expect(e.cause, isA<SecureStorageException>());
        expect(e.stackTrace, isNotNull);
        expect(e.toString(), 'TokenStoreException(write)');
      }
      expect(storage.values, isEmpty);
    });

    test('a failed rotation keeps the previous session', () async {
      await store.write(session);
      storage.failWrites = true;
      await expectLater(
        store.write(
          StoredSession(
            tokens: AuthTokens(
              tokenType: 'Bearer',
              accessToken: 'access-2',
              accessTokenExpiresAt: DateTime.utc(2026, 12, 16, 11),
              refreshToken: 'refresh-2',
              refreshTokenExpiresAt: DateTime.utc(2027, 1, 16),
            ),
            accountId: 'acc-secret',
          ),
        ),
        throwsA(isA<TokenStoreException>()),
      );
      expect(await store.read(), StoredSessionFound(session));
    });

    test('a clear failure is thrown, and the session is kept', () async {
      await store.write(session);
      storage.failDeletes = true;
      await expectLater(
        store.clear(),
        throwsA(
          isA<TokenStoreException>().having(
            (e) => e.operation,
            'operation',
            TokenStoreOperation.clear,
          ),
        ),
      );
      expect(await store.read(), StoredSessionFound(session));
    });
  });

  test('no token, account ID or stored text in any toString', () async {
    await store.write(session);
    final texts = [
      store.toString(),
      session.toString(),
      tokens.toString(),
      (await store.read()).toString(),
      malformed.toString(),
      const TokenStoreException(TokenStoreOperation.write).toString(),
    ];
    for (final text in texts) {
      expect(text, isNot(contains('secret')), reason: text);
    }
  });
}
