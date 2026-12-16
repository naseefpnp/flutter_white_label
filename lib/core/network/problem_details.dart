import 'dart:convert';

import 'package:flutter_white_label/core/errors/field_error.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';

/// Reads an error response into an [ApiException] (api_contract.md §7,
/// RFC 9457 problem details with a stable `code`).
///
/// Never throws for any body: an error response always becomes an
/// [ApiException] with its HTTP status, so a broken body cannot hide the
/// status. What is read:
///
/// * The body counts as problem details only if it is a UTF-8 JSON object
///   with a non-empty string `code`. Otherwise (empty, HTML from a proxy,
///   other JSON) only the status and the headers are used.
/// * `code` is kept as received, including codes the app does not know.
/// * `detail` and `requestId` are used when they are strings.
/// * `errors` is used only when it is entirely valid: an object of field
///   name → list of `{code, message}` with string values. Otherwise no
///   field errors are kept (all or nothing).
/// * `retryAfterSeconds` is used when it is a non-negative integer, else
///   the `Retry-After` header in its delta-seconds form (an HTTP date is
///   not read).
/// * The request ID falls back to the `X-Request-Id` response header.
/// * `type`, `title` and `status` in the body are ignored: the HTTP status
///   is authoritative (§7: the app ignores `type` and does not parse
///   `title`).
///
/// The content type is not checked: a body is read by its content alone.
/// The body is never logged or kept.
abstract final class ProblemDetails {
  static ApiException toApiException({
    required int status,
    List<int>? body,
    String? retryAfterHeader,
    String? requestIdHeader,
  }) {
    final problem = _problemObject(body);
    final code = problem?['code'];
    final hasCode = code is String && code.isNotEmpty;
    final fields = hasCode ? problem! : const <String, Object?>{};

    return ApiException(
      status: status,
      code: hasCode ? code : null,
      detail: _string(fields['detail']),
      requestId: _string(fields['requestId']) ?? _nonEmpty(requestIdHeader),
      fieldErrors: _fieldErrors(fields['errors']) ?? const {},
      retryAfter:
          _seconds(fields['retryAfterSeconds']) ??
          _retryAfterHeader(retryAfterHeader),
    );
  }

  static Map<String, Object?>? _problemObject(List<int>? body) {
    if (body == null || body.isEmpty) {
      return null;
    }
    final Object? decoded;
    try {
      decoded = jsonDecode(utf8.decode(body));
    } on FormatException {
      // Not UTF-8 or not JSON (for example an HTML error page).
      return null;
    }
    return decoded is Map<String, Object?> ? decoded : null;
  }

  static String? _string(Object? value) => value is String ? value : null;

  static String? _nonEmpty(String? value) {
    final trimmed = value?.trim();
    return trimmed == null || trimmed.isEmpty ? null : trimmed;
  }

  static Duration? _seconds(Object? value) =>
      value is int && value >= 0 ? Duration(seconds: value) : null;

  static final RegExp _deltaSeconds = RegExp(r'^\d+$');

  static Duration? _retryAfterHeader(String? header) {
    final value = header?.trim();
    if (value == null || !_deltaSeconds.hasMatch(value)) {
      return null;
    }
    final seconds = int.tryParse(value);
    return seconds == null ? null : Duration(seconds: seconds);
  }

  /// The field errors of [errors], or null when absent or not entirely
  /// valid.
  static Map<String, List<FieldError>>? _fieldErrors(Object? errors) {
    if (errors is! Map<String, Object?>) {
      return null;
    }
    final result = <String, List<FieldError>>{};
    for (final MapEntry(key: field, :value) in errors.entries) {
      if (value is! List<Object?>) {
        return null;
      }
      final list = <FieldError>[];
      for (final item in value) {
        if (item is! Map<String, Object?>) {
          return null;
        }
        final code = item['code'];
        final message = item['message'];
        if (code is! String || message is! String) {
          return null;
        }
        list.add(FieldError(code: code, message: message));
      }
      result[field] = list;
    }
    return result;
  }
}
