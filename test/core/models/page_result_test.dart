import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/models/page_result.dart';

void main() {
  group('PageInfo', () {
    test('keeps its values; optional ones default to null', () {
      const info = PageInfo(
        limit: 20,
        hasMore: true,
        nextCursor: 'c',
        totalCount: 41,
      );
      expect(info.limit, 20);
      expect(info.hasMore, isTrue);
      expect(info.nextCursor, 'c');
      expect(info.totalCount, 41);
      const last = PageInfo(limit: 20, hasMore: false);
      expect(last.nextCursor, isNull);
      expect(last.totalCount, isNull);
    });

    test('value equality', () {
      expect(
        PageInfo(limit: 20, hasMore: true, nextCursor: 'c'),
        PageInfo(limit: 20, hasMore: true, nextCursor: 'c'),
      );
      expect(
        PageInfo(limit: 20, hasMore: true, nextCursor: 'c').hashCode,
        PageInfo(limit: 20, hasMore: true, nextCursor: 'c').hashCode,
      );
      const base = PageInfo(limit: 20, hasMore: true, nextCursor: 'c');
      expect(
        base,
        isNot(const PageInfo(limit: 10, hasMore: true, nextCursor: 'c')),
      );
      expect(
        base,
        isNot(const PageInfo(limit: 20, hasMore: true, nextCursor: 'd')),
      );
      expect(
        base,
        isNot(
          const PageInfo(
            limit: 20,
            hasMore: true,
            nextCursor: 'c',
            totalCount: 1,
          ),
        ),
      );
      expect(
        const PageInfo(limit: 20, hasMore: false),
        isNot(const PageInfo(limit: 20, hasMore: true)),
      );
    });

    test('toString does not show the cursor value', () {
      expect(
        const PageInfo(
          limit: 20,
          hasMore: true,
          nextCursor: 'opaque-cursor',
        ).toString(),
        'PageInfo(limit: 20, hasMore: true, nextCursor: present, '
        'totalCount: null)',
      );
    });
  });

  group('PageResult', () {
    const info = PageInfo(limit: 2, hasMore: false);

    test('typed items, copied and unmodifiable', () {
      final source = ['a', 'b'];
      final page = PageResult<String>(items: source, page: info);
      source.add('c');
      expect(page.items, ['a', 'b']);
      expect(page.items, isA<List<String>>());
      expect(() => page.items.add('d'), throwsUnsupportedError);
      expect(page.page, info);
    });

    test('value equality by type, items in order and page info', () {
      expect(
        PageResult<int>(items: [1, 2], page: info),
        PageResult<int>(items: [1, 2], page: info),
      );
      expect(
        PageResult<int>(items: [1, 2], page: info).hashCode,
        PageResult<int>(items: [1, 2], page: info).hashCode,
      );
      expect(
        PageResult<int>(items: [1, 2], page: info),
        isNot(PageResult<int>(items: [2, 1], page: info)),
      );
      expect(
        PageResult<int>(items: [1], page: info),
        isNot(PageResult<int>(items: [1, 2], page: info)),
      );
      expect(
        PageResult<int>(items: [1], page: info),
        isNot(
          PageResult<int>(
            items: [1],
            page: const PageInfo(limit: 2, hasMore: true, nextCursor: 'c'),
          ),
        ),
      );
      expect(
        PageResult<int>(items: [1], page: info),
        isNot(PageResult<num>(items: [1], page: info)),
      );
      expect(
        PageResult<num>(items: [1], page: info),
        isNot(PageResult<int>(items: [1], page: info)),
      );
    });

    test('toString shows the count, not the items', () {
      expect(
        PageResult<String>(items: ['secret'], page: info).toString(),
        isNot(contains('secret')),
      );
    });
  });
}
