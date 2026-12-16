import 'dart:math';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/network/secure_device_id_provider.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/memory_key_value_store.dart';
import '../../support/network_support.dart';

/// Deterministic UUIDs: one new value per call.
String Function() sequentialIds([int seed = 1]) {
  final random = Random(seed);
  return () => SecureDeviceIdProvider.randomDeviceId(random);
}

void main() {
  late MemoryKeyValueStore storage;
  late List<String> generated;

  setUp(() {
    storage = MemoryKeyValueStore();
    generated = [];
  });

  SecureDeviceIdProvider provider() {
    final next = sequentialIds(generated.length + 1);
    return SecureDeviceIdProvider(
      storage: storage,
      newId: () {
        final id = next();
        generated.add(id);
        return id;
      },
    );
  }

  group('persistence', () {
    test('generates and saves an ID when none exists', () async {
      final id = await provider().deviceId();
      expect(generated, [id]);
      expect(storage.values[SecureStorageKeys.deviceId], id);
    });

    test('the next launch reuses the saved ID', () async {
      final first = await provider().deviceId();
      final second = await provider().deviceId();
      expect(second, first);
      expect(generated, hasLength(1));
    });

    test('an existing ID is used as is', () async {
      const saved = '0f8fad5b-d9cb-469f-a165-70867728950e';
      storage.values[SecureStorageKeys.deviceId] = saved;
      expect(await provider().deviceId(), saved);
      expect(generated, isEmpty);
      expect(storage.writes, 0);
    });

    test('an invalid stored value is replaced', () async {
      storage.values[SecureStorageKeys.deviceId] = 'not-a-uuid';
      final id = await provider().deviceId();
      expect(id, isNot('not-a-uuid'));
      expect(storage.values[SecureStorageKeys.deviceId], id);
    });
  });

  group('once per process', () {
    test('repeated requests read storage once and never regenerate', () async {
      final ids = provider();
      final values = [for (var i = 0; i < 5; i++) await ids.deviceId()];
      expect(values.toSet(), hasLength(1));
      expect(storage.reads, 1);
      expect(storage.writes, 1);
      expect(generated, hasLength(1));
    });

    test('concurrent first requests share one load', () async {
      final ids = provider();
      final values = await Future.wait([
        for (var i = 0; i < 5; i++) ids.deviceId(),
      ]);
      expect(values.toSet(), hasLength(1));
      expect(storage.reads, 1);
      expect(generated, hasLength(1));
    });
  });

  group('storage failures never fail a request', () {
    test('read failure: one in-memory ID, reused, nothing written', () async {
      const saved = '0f8fad5b-d9cb-469f-a165-70867728950e';
      storage
        ..values[SecureStorageKeys.deviceId] = saved
        ..failReads = true;
      final ids = provider();
      final first = await ids.deviceId();
      final again = await ids.deviceId();
      expect(again, first);
      expect(first, isNot(saved));
      expect(SecureDeviceIdProvider.isValid(first), isTrue);
      expect(generated, [first]);
      // A stored ID that is only temporarily unreadable is not overwritten.
      expect(storage.writes, 0);
      expect(storage.values[SecureStorageKeys.deviceId], saved);
    });

    test('write failure: the new ID is reused for this process', () async {
      storage.failWrites = true;
      final ids = provider();
      final first = await ids.deviceId();
      expect(await ids.deviceId(), first);
      expect(generated, [first]);
      expect(storage.values, isEmpty);
    });

    test('after a write failure, the next launch saves a new ID', () async {
      storage.failWrites = true;
      await provider().deviceId();
      storage.failWrites = false;
      final next = await provider().deviceId();
      expect(storage.values[SecureStorageKeys.deviceId], next);
    });

    test('API requests still carry X-Device-Id when storage fails', () async {
      storage
        ..failReads = true
        ..failWrites = true;
      final adapter = FakeHttpAdapter()
        ..enqueueJson({'data': 1})
        ..enqueueJson({'data': 2});
      final client = testApiClient(
        adapter,
        context: testRequestContext(deviceId: provider()),
      );
      await client.get('/a');
      await client.get('/b');
      final sent = adapter.requests.map((r) => r.header(ApiHeaders.deviceId));
      expect(sent.toSet(), hasLength(1));
      expect(SecureDeviceIdProvider.isValid(sent.first!), isTrue);
    });
  });

  group('random IDs', () {
    test('are lower-case version 4 UUIDs', () {
      final random = Random(7);
      for (var i = 0; i < 200; i++) {
        final id = SecureDeviceIdProvider.randomDeviceId(random);
        expect(SecureDeviceIdProvider.isValid(id), isTrue, reason: id);
        expect(id[14], '4');
        expect('89ab', contains(id[19]));
      }
    });

    test('the default source is secure and gives distinct IDs', () {
      final ids = {
        for (var i = 0; i < 100; i++) SecureDeviceIdProvider.randomDeviceId(),
      };
      expect(ids, hasLength(100));
    });

    test('validation', () {
      for (final id in [
        '',
        '0F8FAD5B-D9CB-469F-A165-70867728950E',
        '0f8fad5b-d9cb-169f-a165-70867728950e',
        '0f8fad5b-d9cb-469f-c165-70867728950e',
        '0f8fad5bd9cb469fa16570867728950e',
        ' 0f8fad5b-d9cb-469f-a165-70867728950e',
      ]) {
        expect(SecureDeviceIdProvider.isValid(id), isFalse, reason: id);
      }
    });
  });

  test('toString never shows the ID', () async {
    final ids = provider();
    final id = await ids.deviceId();
    expect(ids.toString(), 'SecureDeviceIdProvider()');
    expect(ids.toString(), isNot(contains(id)));
  });
}
