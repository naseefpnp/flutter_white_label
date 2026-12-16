import 'dart:convert';

import 'package:flutter_white_label/core/models/page_result.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:json_annotation/json_annotation.dart';

/// Reads a model from its JSON object (a generated `fromJson`).
typedef JsonDecoder<T> = T Function(Map<String, Object?> json);

/// Reads successful responses (api_contract.md §5, §5.4).
///
/// Envelopes:
///
/// * single: `{ "data": { … } }`
/// * page: `{ "data": [ { … } ], "meta": { "pagination": { "limit",
///   "nextCursor", "hasMore", "totalCount" } } }`
///
/// Unknown fields are ignored (§8). Anything that breaks the envelope or a
/// model becomes an [UnexpectedResponseException] whose reason never
/// contains response values.
///
/// Only decoding failures are caught: `FormatException` from UTF-8 and
/// JSON decoding, and `CheckedFromJsonException` and `FormatException`
/// thrown by a model decoder (app models are generated in checked mode,
/// root `build.yaml`). Any other error from a decoder, such as a
/// `TypeError` or `StateError`, is a programming error and propagates.
abstract final class ApiResponseParser {
  /// Decodes a UTF-8 JSON body. An empty body, invalid UTF-8 or invalid
  /// JSON is an unexpected response. A leading byte-order mark is ignored,
  /// as Dart's JSON decoder does (RFC 8259 §8.1 allows parsers to ignore
  /// it).
  static Object? decodeJson(List<int> body) {
    try {
      return jsonDecode(utf8.decode(body));
    } on FormatException catch (error, stackTrace) {
      throw UnexpectedResponseException(
        'body is not valid UTF-8 JSON',
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// The model in `data` of a single-resource response.
  static T single<T>(Object? json, JsonDecoder<T> fromJson) {
    final envelope = _envelope(json);
    final data = envelope['data'];
    if (data is! Map<String, Object?>) {
      throw const UnexpectedResponseException('"data" is not an object');
    }
    return _decode(data, fromJson, '"data"');
  }

  /// The items in `data` and the `meta.pagination` of a collection
  /// response.
  static PageResult<T> page<T>(Object? json, JsonDecoder<T> fromJson) {
    final envelope = _envelope(json);
    final data = envelope['data'];
    if (data is! List<Object?>) {
      throw const UnexpectedResponseException('"data" is not a list');
    }
    final items = <T>[];
    for (var i = 0; i < data.length; i++) {
      final item = data[i];
      if (item is! Map<String, Object?>) {
        throw UnexpectedResponseException('"data[$i]" is not an object');
      }
      items.add(_decode(item, fromJson, '"data[$i]"'));
    }
    return PageResult(items: items, page: _pageInfo(envelope['meta']));
  }

  static Map<String, Object?> _envelope(Object? json) {
    if (json is! Map<String, Object?>) {
      throw const UnexpectedResponseException('body is not a JSON object');
    }
    if (!json.containsKey('data')) {
      throw const UnexpectedResponseException('missing "data"');
    }
    return json;
  }

  static T _decode<T>(
    Map<String, Object?> json,
    JsonDecoder<T> fromJson,
    String where,
  ) {
    try {
      return fromJson(json);
    } on CheckedFromJsonException catch (error, stackTrace) {
      // className and key are model and field names, never values.
      throw UnexpectedResponseException(
        '$where does not match ${error.className ?? 'the model'}'
        '${error.key == null ? '' : ' at "${error.key}"'}',
        cause: error,
        stackTrace: stackTrace,
      );
    } on FormatException catch (error, stackTrace) {
      throw UnexpectedResponseException(
        '$where has a badly formatted value',
        cause: error,
        stackTrace: stackTrace,
      );
    }
  }

  /// `meta.pagination` (§5.2, §6): `limit` a positive integer, `hasMore` a
  /// boolean, `nextCursor` a non-empty string exactly when `hasMore` is
  /// true (null or absent on the last page), `totalCount` a non-negative
  /// integer, null or absent.
  static PageInfo _pageInfo(Object? meta) {
    if (meta is! Map<String, Object?>) {
      throw const UnexpectedResponseException('"meta" is not an object');
    }
    final pagination = meta['pagination'];
    if (pagination is! Map<String, Object?>) {
      throw const UnexpectedResponseException(
        '"meta.pagination" is not an object',
      );
    }
    final limit = pagination['limit'];
    if (limit is! int || limit < 1) {
      throw const UnexpectedResponseException(
        '"meta.pagination.limit" is not a positive integer',
      );
    }
    final hasMore = pagination['hasMore'];
    if (hasMore is! bool) {
      throw const UnexpectedResponseException(
        '"meta.pagination.hasMore" is not a boolean',
      );
    }
    final nextCursor = pagination['nextCursor'];
    if (nextCursor != null && (nextCursor is! String || nextCursor.isEmpty)) {
      throw const UnexpectedResponseException(
        '"meta.pagination.nextCursor" is not a non-empty string or null',
      );
    }
    if (hasMore != (nextCursor != null)) {
      throw const UnexpectedResponseException(
        '"meta.pagination.nextCursor" must be present exactly when '
        '"hasMore" is true',
      );
    }
    final totalCount = pagination['totalCount'];
    if (totalCount != null && (totalCount is! int || totalCount < 0)) {
      throw const UnexpectedResponseException(
        '"meta.pagination.totalCount" is not a non-negative integer or null',
      );
    }
    return PageInfo(
      limit: limit,
      hasMore: hasMore,
      nextCursor: nextCursor as String?,
      totalCount: totalCount as int?,
    );
  }
}
