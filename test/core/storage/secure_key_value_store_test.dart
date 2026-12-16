import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';

/// Drives the real plugin through its method channel, so the wrapper is
/// tested against what the platform side actually receives and throws.
void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  const channel = MethodChannel('plugins.it_nomads.com/flutter_secure_storage');
  late Map<String, String> platformValues;
  late List<MethodCall> calls;
  PlatformException? failure;

  setUp(() {
    platformValues = {};
    calls = [];
    failure = null;
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, (call) async {
          calls.add(call);
          final failWith = failure;
          if (failWith != null) {
            throw failWith;
          }
          final args = (call.arguments as Map<Object?, Object?>)
              .cast<String, Object?>();
          final key = args['key']! as String;
          switch (call.method) {
            case 'read':
              return platformValues[key];
            case 'write':
              platformValues[key] = args['value']! as String;
              return null;
            case 'delete':
              platformValues.remove(key);
              return null;
          }
          throw MissingPluginException(call.method);
        });
  });

  tearDown(() {
    TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
        .setMockMethodCallHandler(channel, null);
  });

  final store = FlutterSecureKeyValueStore();

  group('operations', () {
    test('reads an existing value', () async {
      platformValues['k'] = 'v';
      expect(await store.read('k'), 'v');
      expect(calls.single.method, 'read');
    });

    test('reads a missing value as null', () async {
      expect(await store.read('missing'), isNull);
    });

    test('writes and overwrites a value', () async {
      await store.write('k', 'one');
      await store.write('k', 'two');
      expect(platformValues, {'k': 'two'});
    });

    test('deletes a value; deleting a missing key is not an error', () async {
      platformValues['k'] = 'v';
      await store.delete('k');
      await store.delete('k');
      expect(platformValues, isEmpty);
    });

    test('constructing the store touches no storage', () {
      FlutterSecureKeyValueStore();
      expect(calls, isEmpty);
    });

    test('Android never resets all data on a decryption error', () async {
      // Under test the target platform is Android.
      await store.read('k');
      final options =
          (calls.single.arguments as Map<Object?, Object?>)['options']!
              as Map<Object?, Object?>;
      expect(options['resetOnError'], 'false');
    });
  });

  group('platform failures', () {
    const secretValue = 'refresh-secret-value';
    const secretKeyContent = 'wl.api.session';

    for (final (operation, action) in [
      (SecureStorageOperation.read, () => store.read(secretKeyContent)),
      (
        SecureStorageOperation.write,
        () => store.write(secretKeyContent, secretValue),
      ),
      (SecureStorageOperation.delete, () => store.delete(secretKeyContent)),
    ]) {
      test('${operation.name} → SecureStorageException', () async {
        failure = PlatformException(
          code: 'Exception encountered',
          message: 'BadPaddingException for $secretValue',
        );
        try {
          await action();
          fail('expected a SecureStorageException');
        } on SecureStorageException catch (e) {
          expect(e.operation, operation);
          expect(
            e.cause,
            isA<PlatformException>().having(
              (c) => c.code,
              'code',
              'Exception encountered',
            ),
          );
          expect(e.stackTrace, isNotNull);
          expect(e.toString(), 'SecureStorageException(${operation.name})');
          expect(e.toString(), isNot(contains(secretValue)));
          expect(e.toString(), isNot(contains(secretKeyContent)));
        }
      });
    }

    test('a failed write stores nothing', () async {
      failure = PlatformException(code: 'x');
      await expectLater(
        store.write('k', 'v'),
        throwsA(isA<SecureStorageException>()),
      );
      expect(platformValues, isEmpty);
    });

    test('a missing plugin is a programming error, not translated', () async {
      TestDefaultBinaryMessengerBinding.instance.defaultBinaryMessenger
          .setMockMethodCallHandler(channel, null);
      await expectLater(
        store.read('k'),
        throwsA(isA<MissingPluginException>()),
      );
    });
  });

  test('toString shows nothing stored', () {
    expect(store.toString(), 'FlutterSecureKeyValueStore()');
    expect(
      const SecureStorageException(SecureStorageOperation.write).toString(),
      'SecureStorageException(write)',
    );
  });
}
