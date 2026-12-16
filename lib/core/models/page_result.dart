/// Pagination metadata (`meta.pagination`, api_contract.md §5.2, §5.4, §6).
///
/// Cursors are opaque: the app never builds or parses them. [totalCount] is
/// optional and the UI must not depend on it.
final class PageInfo {
  const PageInfo({
    required this.limit,
    required this.hasMore,
    this.nextCursor,
    this.totalCount,
  });

  /// The page size used by the server.
  final int limit;

  /// The cursor of the next page; null on the last page.
  final String? nextCursor;

  /// Whether another page exists; false on the last page.
  final bool hasMore;

  /// The total number of items, when the server provides it.
  final int? totalCount;

  @override
  bool operator ==(Object other) =>
      other is PageInfo &&
      other.limit == limit &&
      other.nextCursor == nextCursor &&
      other.hasMore == hasMore &&
      other.totalCount == totalCount;

  @override
  int get hashCode =>
      Object.hash(PageInfo, limit, nextCursor, hasMore, totalCount);

  /// Leaves out the cursor value, which is opaque server data.
  @override
  String toString() =>
      'PageInfo(limit: $limit, hasMore: $hasMore, '
      'nextCursor: ${nextCursor == null ? 'none' : 'present'}, '
      'totalCount: $totalCount)';
}

/// One page of a collection (api_contract.md §5.4): the only paginated
/// type in the app. Mock and remote data sources return it alike.
final class PageResult<T> {
  /// [items] is copied: the page cannot be changed afterwards.
  PageResult({required List<T> items, required this.page})
    : items = List.unmodifiable(items);

  /// The items of this page, in server order. Unmodifiable.
  final List<T> items;

  final PageInfo page;

  /// Equal when the type argument, the items (in order) and [page] are
  /// equal.
  @override
  bool operator ==(Object other) {
    if (other is! PageResult<T> ||
        other.runtimeType != runtimeType ||
        other.page != page ||
        other.items.length != items.length) {
      return false;
    }
    for (var i = 0; i < items.length; i++) {
      if (other.items[i] != items[i]) {
        return false;
      }
    }
    return true;
  }

  @override
  int get hashCode => Object.hash(runtimeType, page, Object.hashAll(items));

  @override
  String toString() => 'PageResult(${items.length} items, $page)';
}
