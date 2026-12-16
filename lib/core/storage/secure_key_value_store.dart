import 'package:flutter/services.dart';
import 'package:flutter_secure_storage/flutter_secure_storage.dart';

/// String values in platform secure storage (Keychain on iOS, Keystore-backed
/// encryption on Android; ADR-026, authentication_and_identity.md §5).
///
/// The rest of the app depends on this interface, never on the plugin:
/// this file is the only one that imports `flutter_secure_storage`
/// (import-boundary rule `secure-storage-confined`).
///
/// Every operation that the platform cannot complete throws a
/// [SecureStorageException]; a missing key is not an error (`read` returns
/// null, `delete` does nothing).
abstract interface class SecureKeyValueStore {
  /// The value stored under [key], or null when there is none.
  Future<String?> read(String key);

  /// Stores [value] under [key], replacing any previous value.
  Future<void> write(String key, String value);

  /// Removes [key] and its value.
  Future<void> delete(String key);
}

/// The secure-storage operation that failed.
enum SecureStorageOperation { read, write, delete }

/// The platform could not complete a secure-storage operation (for example
/// the iOS Keychain before the device is first unlocked, or Android data
/// that can no longer be decrypted).
///
/// The [cause] and [stackTrace] are kept for diagnostics, but [toString]
/// shows only the operation: the platform message is not repeated, and
/// neither keys nor values ever are.
final class SecureStorageException implements Exception {
  const SecureStorageException(this.operation, {this.cause, this.stackTrace});

  final SecureStorageOperation operation;
  final Object? cause;
  final StackTrace? stackTrace;

  @override
  String toString() => 'SecureStorageException(${operation.name})';
}

/// [SecureKeyValueStore] on `flutter_secure_storage`.
///
/// Constructing it performs no platform I/O; storage is touched only by
/// [read], [write] and [delete].
///
/// Android: `resetOnError` is off. The plugin's default would erase **all**
/// stored data when a value cannot be decrypted (for example after a backup
/// restore); here that error is reported as a [SecureStorageException]
/// instead, so a read failure never deletes credentials by itself. Other
/// options are the plugin defaults (no native configuration changes).
final class FlutterSecureKeyValueStore implements SecureKeyValueStore {
  FlutterSecureKeyValueStore({FlutterSecureStorage? storage})
    : _storage =
          storage ?? const FlutterSecureStorage(aOptions: androidOptions);

  /// The Android options used by default.
  static const AndroidOptions androidOptions = AndroidOptions(
    resetOnError: false,
  );

  final FlutterSecureStorage _storage;

  @override
  Future<String?> read(String key) =>
      _guard(SecureStorageOperation.read, () => _storage.read(key: key));

  @override
  Future<void> write(String key, String value) => _guard(
    SecureStorageOperation.write,
    () => _storage.write(key: key, value: value),
  );

  @override
  Future<void> delete(String key) =>
      _guard(SecureStorageOperation.delete, () => _storage.delete(key: key));

  /// Translates the plugin's documented failure ([PlatformException]) only;
  /// anything else is a programming error and propagates unchanged.
  static Future<T> _guard<T>(
    SecureStorageOperation operation,
    Future<T> Function() action,
  ) async {
    try {
      return await action();
    } on PlatformException catch (error, stackTrace) {
      throw SecureStorageException(
        operation,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  String toString() => 'FlutterSecureKeyValueStore()';
}
