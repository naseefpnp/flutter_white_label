import 'dart:convert';

import 'package:client_config/src/validation/issue.dart';

/// Finds object keys that occur more than once in the same JSON object.
///
/// `jsonDecode` silently keeps the last value of a repeated key, which would
/// make the effective configuration ambiguous, so repeated keys are errors
/// and the document is not interpreted at all.
///
/// [source] must already be syntactically valid JSON (checked with
/// `jsonDecode` first). Keys are compared after decoding escapes, so `"a"`
/// and `"a"` are the same key. Every nesting level is checked,
/// including objects inside arrays. One issue is reported per repeated key
/// and object, at the path of that property, in order of the key's first
/// occurrence. The scan is iterative, so deeply nested input cannot
/// overflow the stack.
List<ConfigIssue> findDuplicateKeys(String source) {
  final found = <({int position, ConfigIssue issue})>[];
  final stack = <_Container>[];
  var index = 0;

  // A new container records its parent and the segment leading to it.
  _Container? parent() => stack.isEmpty ? null : stack.last;
  Object? segment() => switch (parent()) {
    null => null,
    _ObjectFrame(:final currentKey) => currentKey,
    _ArrayFrame(:final index) => index,
  };

  void close() {
    final frame = stack.removeLast();
    if (frame is _ObjectFrame) {
      for (final MapEntry(key: key, value: occurrence)
          in frame.occurrences.entries) {
        if (occurrence.count > 1) {
          found.add((
            position: occurrence.firstPosition,
            issue: ConfigIssue.error(
              path: JsonPath.property(frame.path, key),
              code: IssueCode.duplicateKey,
              message:
                  'Key "$key" appears ${occurrence.count} times in the same '
                  'object. Keys must be unique; the effective value would be '
                  'ambiguous.',
            ),
          ));
        }
      }
    }
  }

  while (index < source.length) {
    final char = source.codeUnitAt(index);
    switch (char) {
      case _openBrace:
        stack.add(_ObjectFrame(parent(), segment()));
        index += 1;
      case _openBracket:
        stack.add(_ArrayFrame(parent(), segment()));
        index += 1;
      case _closeBrace || _closeBracket:
        close();
        index += 1;
      case _comma:
        switch (stack.last) {
          case final _ObjectFrame frame:
            frame.expectingKey = true;
          case final _ArrayFrame frame:
            frame.index += 1;
        }
        index += 1;
      case _quote:
        final start = index;
        index = _skipString(source, index);
        final top = stack.isEmpty ? null : stack.last;
        if (top is _ObjectFrame && top.expectingKey) {
          final key = jsonDecode(source.substring(start, index)) as String;
          top
            ..expectingKey = false
            ..currentKey = key;
          top.occurrences.update(
            key,
            (occurrence) => occurrence..count += 1,
            ifAbsent: () => _Occurrence(start),
          );
        }
      default:
        // Whitespace, ':', numbers, true, false, null.
        index += 1;
    }
  }

  found.sort((a, b) => a.position.compareTo(b.position));
  return [for (final entry in found) entry.issue];
}

/// Index just past the string literal starting at [start] (a quote).
int _skipString(String source, int start) {
  var index = start + 1;
  while (index < source.length) {
    final char = source.codeUnitAt(index);
    if (char == _backslash) {
      index += 2; // The escaped character is never a closing quote.
    } else if (char == _quote) {
      return index + 1;
    } else {
      index += 1;
    }
  }
  throw const FormatException('Unterminated string');
}

const int _openBrace = 0x7B;
const int _closeBrace = 0x7D;
const int _openBracket = 0x5B;
const int _closeBracket = 0x5D;
const int _comma = 0x2C;
const int _quote = 0x22;
const int _backslash = 0x5C;

sealed class _Container {
  _Container(this.parent, this.segment);

  final _Container? parent;

  /// Key (in an object parent) or index (in an array parent); null at the
  /// root.
  final Object? segment;

  /// The JSON path of this container, built on demand (iteratively, so
  /// paths of deeply nested containers cost nothing unless reported).
  String get path {
    final segments = <Object>[];
    for (_Container? c = this; c != null && c.segment != null; c = c.parent) {
      segments.add(c.segment!);
    }
    var path = '';
    for (final segment in segments.reversed) {
      path = segment is int
          ? JsonPath.index(path, segment)
          : JsonPath.property(path, segment as String);
    }
    return path;
  }
}

final class _ObjectFrame extends _Container {
  _ObjectFrame(super.parent, super.segment);

  bool expectingKey = true;
  String? currentKey;
  final Map<String, _Occurrence> occurrences = {};
}

final class _ArrayFrame extends _Container {
  _ArrayFrame(super.parent, super.segment);

  int index = 0;
}

final class _Occurrence {
  _Occurrence(this.firstPosition);

  final int firstPosition;
  int count = 1;
}
