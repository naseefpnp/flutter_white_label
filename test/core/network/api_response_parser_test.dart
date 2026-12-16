import 'dart:convert';

import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/models/page_result.dart';
import 'package:flutter_white_label/core/network/api_response_parser.dart';
import 'package:flutter_white_label/core/network/data_source_exception.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../support/checked_json_fixture.dart';

const fixture = CheckedJsonFixture.fromJson;

Map<String, Object?> item(String id) => {'id': id, 'title': 'Title $id'};

Map<String, Object?> pagination({
  Object? limit = 20,
  Object? nextCursor = 'cursor-2',
  Object? hasMore = true,
  Object? totalCount,
}) => {
  'limit': limit,
  'nextCursor': nextCursor,
  'hasMore': hasMore,
  'totalCount': totalCount,
};

Matcher unexpected(Object reason) => throwsA(
  isA<UnexpectedResponseException>().having((e) => e.reason, 'reason', reason),
);

void main() {
  group('decodeJson', () {
    test('decodes UTF-8 JSON', () {
      expect(
        ApiResponseParser.decodeJson(utf8.encode('{"data": {"a": "é"}}')),
        {
          'data': {'a': 'é'},
        },
      );
    });

    test('invalid JSON, invalid UTF-8 or an empty body are unexpected '
        'responses', () {
      for (final body in [
        utf8.encode('{"data": '),
        utf8.encode('<html></html>'),
        const [0xff, 0xfe],
        const <int>[],
      ]) {
        expect(
          () => ApiResponseParser.decodeJson(body),
          unexpected('body is not valid UTF-8 JSON'),
        );
      }
    });

    test('a leading byte-order mark is ignored', () {
      expect(
        ApiResponseParser.decodeJson([
          0xef,
          0xbb,
          0xbf,
          ...utf8.encode('{"data": {}}'),
        ]),
        {'data': <String, Object?>{}},
      );
    });

    test('keeps the decoding error as the cause', () {
      try {
        ApiResponseParser.decodeJson(utf8.encode('{'));
        fail('expected an exception');
      } on UnexpectedResponseException catch (e) {
        expect(e.cause, isA<FormatException>());
        expect(e.stackTrace, isNotNull);
      }
    });
  });

  group('single', () {
    test('reads data and ignores meta and unknown fields', () {
      expect(
        ApiResponseParser.single(
          {
            'data': {...item('1'), 'unknown': true},
            'meta': {'anything': 1},
            'extra': 'ignored',
          },
          fixture,
        ),
        const CheckedJsonFixture(id: '1', title: 'Title 1'),
      );
    });

    test('reads optional model fields', () {
      expect(
        ApiResponseParser.single({
          'data': {...item('1'), 'note': 'n'},
        }, fixture).note,
        'n',
      );
    });

    test('envelope violations', () {
      expect(
        () => ApiResponseParser.single(['data'], fixture),
        unexpected('body is not a JSON object'),
      );
      expect(
        () => ApiResponseParser.single(null, fixture),
        unexpected('body is not a JSON object'),
      );
      expect(
        () => ApiResponseParser.single(item('1'), fixture),
        unexpected('missing "data"'),
      );
      for (final data in [null, 'text', 1, <Object?>[]]) {
        expect(
          () => ApiResponseParser.single({'data': data}, fixture),
          unexpected('"data" is not an object'),
          reason: '$data',
        );
      }
    });

    test('a missing required model field', () {
      expect(
        () => ApiResponseParser.single({
          'data': {'id': '1'},
        }, fixture),
        unexpected('"data" does not match CheckedJsonFixture at "title"'),
      );
    });

    test('a wrongly typed model field', () {
      expect(
        () => ApiResponseParser.single({
          'data': {'id': 1, 'title': 't'},
        }, fixture),
        unexpected('"data" does not match CheckedJsonFixture at "id"'),
      );
      expect(
        () => ApiResponseParser.single({
          'data': {...item('1'), 'note': 5},
        }, fixture),
        unexpected('"data" does not match CheckedJsonFixture at "note"'),
      );
    });

    test('the reason never contains response values', () {
      try {
        ApiResponseParser.single({
          'data': {'id': 'secret-value-123', 'title': 99},
        }, fixture);
        fail('expected an exception');
      } on UnexpectedResponseException catch (e) {
        expect(e.toString(), isNot(contains('secret-value-123')));
        expect(e.toString(), isNot(contains('99')));
        expect(e.cause, isA<CheckedFromJsonException>());
      }
    });

    test('a FormatException from a decoder is an unexpected response', () {
      expect(
        () => ApiResponseParser.single<Object>({
          'data': item('1'),
        }, (_) => throw const FormatException('bad date')),
        unexpected('"data" has a badly formatted value'),
      );
    });

    test('programming errors in a decoder are not caught', () {
      expect(
        () => ApiResponseParser.single<int>({
          'data': item('1'),
        }, (json) => json['id']! as int),
        throwsA(isA<TypeError>()),
      );
      expect(
        () => ApiResponseParser.single<Object>({
          'data': item('1'),
        }, (_) => throw StateError('bug')),
        throwsStateError,
      );
      expect(
        () => ApiResponseParser.single<Object>({
          'data': item('1'),
        }, (_) => throw ArgumentError('bug')),
        throwsArgumentError,
      );
    });
  });

  group('page', () {
    test('reads items and pagination (api_contract.md §5.2)', () {
      final page = ApiResponseParser.page({
        'data': [item('1'), item('2')],
        'meta': {
          'pagination': {
            'limit': 20,
            'nextCursor': 'eyJzdGFydHNBdCI6IjIwMjctMDMtMTBUMDk6MDA6MDBaIn0',
            'hasMore': true,
            'totalCount': null,
          },
        },
      }, fixture);
      expect(
        page,
        PageResult(
          items: const [
            CheckedJsonFixture(id: '1', title: 'Title 1'),
            CheckedJsonFixture(id: '2', title: 'Title 2'),
          ],
          page: const PageInfo(
            limit: 20,
            hasMore: true,
            nextCursor: 'eyJzdGFydHNBdCI6IjIwMjctMDMtMTBUMDk6MDA6MDBaIn0',
          ),
        ),
      );
    });

    test('the last page and an empty page', () {
      final page = ApiResponseParser.page({
        'data': <Object?>[],
        'meta': {
          'pagination': {'limit': 20, 'hasMore': false, 'totalCount': 0},
        },
      }, fixture);
      expect(page.items, isEmpty);
      expect(
        page.page,
        const PageInfo(limit: 20, hasMore: false, totalCount: 0),
      );
      expect(
        ApiResponseParser.page({
          'data': [item('9')],
          'meta': {'pagination': pagination(nextCursor: null, hasMore: false)},
        }, fixture).page.nextCursor,
        isNull,
      );
    });

    test('envelope violations', () {
      final meta = {'pagination': pagination()};
      expect(
        () => ApiResponseParser.page('text', fixture),
        unexpected('body is not a JSON object'),
      );
      expect(
        () => ApiResponseParser.page({'meta': meta}, fixture),
        unexpected('missing "data"'),
      );
      for (final data in [null, item('1'), 'x']) {
        expect(
          () => ApiResponseParser.page({'data': data, 'meta': meta}, fixture),
          unexpected('"data" is not a list'),
        );
      }
      expect(
        () => ApiResponseParser.page({
          'data': [item('1'), 'x'],
          'meta': meta,
        }, fixture),
        unexpected('"data[1]" is not an object'),
      );
      expect(
        () => ApiResponseParser.page({
          'data': [
            item('1'),
            <String, Object?>{'id': '2'},
          ],
          'meta': meta,
        }, fixture),
        unexpected('"data[1]" does not match CheckedJsonFixture at "title"'),
      );
    });

    test('meta and pagination violations', () {
      void expectMeta(Object? meta, Object reason) => expect(
        () => ApiResponseParser.page({
          'data': <Object?>[],
          if (meta != #absent) 'meta': meta,
        }, fixture),
        unexpected(reason),
        reason: '$meta',
      );

      expectMeta(#absent, '"meta" is not an object');
      expectMeta(null, '"meta" is not an object');
      expectMeta(<String, Object?>{}, '"meta.pagination" is not an object');
      expectMeta({'pagination': 'x'}, '"meta.pagination" is not an object');

      for (final limit in [null, 0, -1, 20.5, '20']) {
        expectMeta({
          'pagination': pagination(limit: limit),
        }, '"meta.pagination.limit" is not a positive integer');
      }
      for (final hasMore in [null, 'true', 1]) {
        expectMeta({
          'pagination': pagination(hasMore: hasMore),
        }, '"meta.pagination.hasMore" is not a boolean');
      }
      for (final cursor in [1, '', true]) {
        expectMeta({
          'pagination': pagination(nextCursor: cursor),
        }, '"meta.pagination.nextCursor" is not a non-empty string or null');
      }
      expectMeta(
        {'pagination': pagination(nextCursor: null)},
        '"meta.pagination.nextCursor" must be present exactly when '
        '"hasMore" is true',
      );
      expectMeta(
        {'pagination': pagination(hasMore: false)},
        '"meta.pagination.nextCursor" must be present exactly when '
        '"hasMore" is true',
      );
      for (final total in [-1, 1.5, '3']) {
        expectMeta(
          {
            'pagination': pagination(totalCount: total),
          },
          '"meta.pagination.totalCount" is not a non-negative integer or null',
        );
      }
    });

    test('programming errors in an item decoder are not caught', () {
      expect(
        () => ApiResponseParser.page<Object>({
          'data': [item('1')],
          'meta': {'pagination': pagination()},
        }, (_) => throw StateError('bug')),
        throwsStateError,
      );
    });
  });

  test('checked mode: generated code reports the class and field', () {
    expect(
      () => CheckedJsonFixture.fromJson({'id': '1'}),
      throwsA(
        isA<CheckedFromJsonException>()
            .having((e) => e.className, 'className', 'CheckedJsonFixture')
            .having((e) => e.key, 'key', 'title'),
      ),
    );
  });
}
