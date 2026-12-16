import 'dart:convert';

import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';
import 'package:json_annotation/json_annotation.dart';

/// The real [TokenStore]: the whole session is one JSON entry in secure
/// storage under [SecureStorageKeys.apiSession], so a restore is exactly
/// one read:
///
/// ```json
/// {
///   "format": 1,
///   "binding": {"environment": "production", "apiBaseUrl": "https://…/v1"},
///   "accountId": "…",
///   "tokens": { …AuthTokens (api/authentication.md §4.2)… }
/// }
/// ```
///
/// This class is the only place that writes or parses that entry; the
/// tokens themselves go through [AuthTokens.fromJson] / [AuthTokens.toJson].
///
/// Reading:
/// * no entry → [NoStoredSession];
/// * an entry that is not this format → [StoredSessionUnusable] with
///   `malformed` (the entry is kept; the session layer decides to clear);
/// * a session saved for another [SessionBinding] →
///   [StoredSessionUnusable] with `bindingMismatch`;
/// * a storage failure → [TokenStorageUnavailable]; nothing is deleted.
///
/// Writing or clearing throws a [TokenStoreException] when storage fails;
/// a failed write is never reported as success.
///
/// Nothing here logs, and no error or [toString] contains a token, the
/// account ID or the stored text.
final class SecureTokenStore implements TokenStore {
  SecureTokenStore({required this._storage, required this._binding});

  /// The version of the stored format.
  static const int format = 1;

  final SecureKeyValueStore _storage;
  final SessionBinding _binding;

  @override
  Future<StoredSessionRead> read() async {
    final String? text;
    try {
      text = await _storage.read(SecureStorageKeys.apiSession);
    } on SecureStorageException catch (error, stackTrace) {
      return TokenStorageUnavailable(cause: error, stackTrace: stackTrace);
    }
    if (text == null) {
      return const NoStoredSession();
    }
    return _decode(text);
  }

  @override
  Future<void> write(StoredSession session) async {
    final text = jsonEncode({
      'format': format,
      'binding': {
        'environment': _binding.environment,
        'apiBaseUrl': _binding.apiBaseUrl,
      },
      'accountId': session.accountId,
      'tokens': session.tokens.toJson(),
    });
    try {
      await _storage.write(SecureStorageKeys.apiSession, text);
    } on SecureStorageException catch (error, stackTrace) {
      throw TokenStoreException(
        TokenStoreOperation.write,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  @override
  Future<void> clear() async {
    try {
      await _storage.delete(SecureStorageKeys.apiSession);
    } on SecureStorageException catch (error, stackTrace) {
      throw TokenStoreException(
        TokenStoreOperation.clear,
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  StoredSessionRead _decode(String text) {
    const malformed = StoredSessionUnusable(StoredSessionProblem.malformed);
    final Object? json;
    try {
      json = jsonDecode(text);
    } on FormatException {
      // The exception text quotes the stored value; it is not kept.
      return malformed;
    }
    if (json is! Map<String, Object?> || json['format'] != format) {
      return malformed;
    }
    final binding = json['binding'];
    final accountId = json['accountId'];
    final tokens = json['tokens'];
    if (binding is! Map<String, Object?> ||
        binding['environment'] is! String ||
        binding['apiBaseUrl'] is! String ||
        accountId is! String ||
        accountId.isEmpty ||
        tokens is! Map<String, Object?>) {
      return malformed;
    }
    final AuthTokens authTokens;
    try {
      authTokens = AuthTokens.fromJson(tokens);
    } on CheckedFromJsonException {
      return malformed;
    }
    final stored = SessionBinding(
      environment: binding['environment']! as String,
      apiBaseUrl: binding['apiBaseUrl']! as String,
    );
    if (stored != _binding) {
      return const StoredSessionUnusable(StoredSessionProblem.bindingMismatch);
    }
    return StoredSessionFound(
      StoredSession(tokens: authTokens, accountId: accountId),
    );
  }

  @override
  String toString() => 'SecureTokenStore($_binding)';
}
