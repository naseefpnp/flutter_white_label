import 'dart:math';

import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';

/// The real [DeviceIdProvider]: a random install ID (api_contract.md §4,
/// authentication_and_identity.md §5), generated on first use and kept in
/// secure storage under [SecureStorageKeys.deviceId].
///
/// * It is a random UUID (version 4) from a secure random source, never
///   derived from hardware, advertising or account identifiers.
/// * It is loaded once per process; every request reuses that value
///   (concurrent first requests share one load).
/// * [deviceId] never fails because of storage, so a storage problem never
///   fails an API request:
///   * if storage cannot be **read**, an in-memory ID is used for this
///     process and nothing is written (so a stored ID that is only
///     temporarily unreadable is not overwritten);
///   * if a new ID cannot be **written**, it is still used for this
///     process; the next launch tries again.
/// * A stored value that is not a valid ID is replaced.
///
/// Neither the ID nor any storage error appears in logs or [toString].
final class SecureDeviceIdProvider implements DeviceIdProvider {
  SecureDeviceIdProvider({
    required this._storage,
    String Function()? newId,
  }) : _newId = newId ?? randomDeviceId;

  final SecureKeyValueStore _storage;
  final String Function() _newId;
  Future<String>? _id;

  @override
  Future<String> deviceId() => _id ??= _load();

  Future<String> _load() async {
    final String? stored;
    try {
      stored = await _storage.read(SecureStorageKeys.deviceId);
    } on SecureStorageException {
      return _newId();
    }
    if (stored != null && isValid(stored)) {
      return stored;
    }
    final id = _newId();
    try {
      await _storage.write(SecureStorageKeys.deviceId, id);
    } on SecureStorageException {
      // Used for this process only; the next launch tries to save again.
    }
    return id;
  }

  static final _format = RegExp(
    r'^[0-9a-f]{8}-[0-9a-f]{4}-4[0-9a-f]{3}-[89ab][0-9a-f]{3}-[0-9a-f]{12}$',
  );

  /// Whether [id] is a lower-case random (version 4) UUID.
  static bool isValid(String id) => _format.hasMatch(id);

  /// A new random UUID (version 4) from [random], by default
  /// `Random.secure()`.
  static String randomDeviceId([Random? random]) {
    final source = random ?? Random.secure();
    final bytes = List<int>.generate(16, (_) => source.nextInt(256));
    bytes[6] = (bytes[6] & 0x0f) | 0x40; // version 4
    bytes[8] = (bytes[8] & 0x3f) | 0x80; // RFC 9562 variant
    final hex = [for (final b in bytes) b.toRadixString(16).padLeft(2, '0')]
        .join();
    return '${hex.substring(0, 8)}-${hex.substring(8, 12)}-'
        '${hex.substring(12, 16)}-${hex.substring(16, 20)}-'
        '${hex.substring(20)}';
  }

  @override
  String toString() => 'SecureDeviceIdProvider()';
}
