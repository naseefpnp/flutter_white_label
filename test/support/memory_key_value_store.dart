import 'package:flutter/services.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';

/// An in-memory [SecureKeyValueStore] for unit tests, with failure
/// injection and operation counts. Failures are thrown exactly as the real
/// store throws them: a [SecureStorageException] wrapping a
/// [PlatformException].
final class MemoryKeyValueStore implements SecureKeyValueStore {
  MemoryKeyValueStore([Map<String, String>? values]) : values = {...?values};

  final Map<String, String> values;

  bool failReads = false;
  bool failWrites = false;
  bool failDeletes = false;

  int reads = 0;
  int writes = 0;
  int deletes = 0;

  /// Every operation, in order, for example `read wl.api.session`.
  final List<String> log = [];

  @override
  Future<String?> read(String key) async {
    reads++;
    log.add('read $key');
    if (failReads) {
      _fail(SecureStorageOperation.read);
    }
    return values[key];
  }

  @override
  Future<void> write(String key, String value) async {
    writes++;
    log.add('write $key');
    if (failWrites) {
      _fail(SecureStorageOperation.write);
    }
    values[key] = value;
  }

  @override
  Future<void> delete(String key) async {
    deletes++;
    log.add('delete $key');
    if (failDeletes) {
      _fail(SecureStorageOperation.delete);
    }
    values.remove(key);
  }

  static Never _fail(SecureStorageOperation operation) =>
      throw SecureStorageException(
        operation,
        cause: PlatformException(code: 'test', message: 'injected failure'),
        stackTrace: StackTrace.current,
      );
}
