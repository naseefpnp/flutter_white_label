import 'dart:convert';
import 'dart:io';

/// Valid fixture files under `test/fixtures/`.
const List<String> validFixtures = [
  'spec_example.json',
  'minimal_event.json',
  'minimal_organization.json',
];

String fixtureSource(String name) =>
    File('test/fixtures/$name').readAsStringSync();

/// A fresh, mutable decoded copy of fixture [name].
Map<String, Object?> fixture(String name) =>
    jsonDecode(fixtureSource(name)) as Map<String, Object?>;

/// Marker for [mutate]: remove the property instead of setting it.
const Object remove = _Remove();

final class _Remove {
  const _Remove();
}

/// Sets (or, with [remove], deletes) the value at [path] in [json].
///
/// [path] uses the validator's notation for identifier keys and indices,
/// for example `runtime.navigation.items[0].icon`. Intermediate containers
/// must exist.
void mutate(Map<String, Object?> json, String path, Object? value) {
  final segments = _segments(path);
  Object? container = json;
  for (final segment in segments.sublist(0, segments.length - 1)) {
    container = switch (segment) {
      final int index => (container! as List<Object?>)[index],
      final String key => (container! as Map<String, Object?>)[key],
      _ => throw ArgumentError(path),
    };
  }
  final last = segments.last;
  if (last is int) {
    final list = container! as List<Object?>;
    if (identical(value, remove)) {
      list.removeAt(last);
    } else {
      list[last] = value;
    }
  } else {
    final map = container! as Map<String, Object?>;
    if (identical(value, remove)) {
      map.remove(last);
    } else {
      map[last as String] = value;
    }
  }
}

List<Object> _segments(String path) {
  final segments = <Object>[];
  for (final part in path.split('.')) {
    final match = RegExp(r'^([^\[]*)((?:\[\d+\])*)$').firstMatch(part)!;
    if (match[1]!.isNotEmpty) segments.add(match[1]!);
    for (final index in RegExp(r'\[(\d+)\]').allMatches(match[2]!)) {
      segments.add(int.parse(index[1]!));
    }
  }
  return segments;
}
