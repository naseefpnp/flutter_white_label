/// A deeply unmodifiable copy of a decoded JSON value.
///
/// Every map and list is copied into a new unmodifiable collection, at every
/// depth, so the result shares no mutable state with [value]: changing the
/// caller's decoded document afterwards cannot change the copy, and the copy
/// cannot be changed through any reference obtained from it. Scalars are
/// immutable and returned as they are. Key order and element order are
/// preserved.
///
/// Maps typed `Map<String, Object?>` (what `jsonDecode` returns) keep that
/// type, so structural validation treats the copy exactly like the original.
/// Other maps are copied as `Map<Object?, Object?>` and are still rejected
/// wherever an object is expected.
Object? deepImmutableJson(Object? value) => switch (value) {
  final Map<String, Object?> map => Map<String, Object?>.unmodifiable({
    for (final MapEntry(:key, value: child) in map.entries)
      key: deepImmutableJson(child),
  }),
  final Map<Object?, Object?> map => Map<Object?, Object?>.unmodifiable({
    for (final MapEntry(:key, value: child) in map.entries)
      key: deepImmutableJson(child),
  }),
  final List<Object?> list => List<Object?>.unmodifiable([
    for (final element in list) deepImmutableJson(element),
  ]),
  _ => value,
};
