import 'package:client_config/src/validation/issue.dart';

/// A node of the structural schema description.
///
/// The same description drives three things, so they cannot drift apart:
/// - [validateNode], which collects every structural issue with its JSON
///   path (configuration spec §6: list all errors at once),
/// - [toJsonSchema], which produces the committed JSON Schema
///   (`schemas/client-config/1.0.json`), and
/// - [canonicalizeNode], which fixes the key order of serialized documents.
///
/// Only rules that JSON Schema expresses as assertions belong here. Patterns
/// are compiled exactly as JSON Schema validators compile them
/// (`RegExp(pattern, unicode: true)`, unanchored `hasMatch`), so every
/// pattern is written with explicit `^` and `$` anchors. `format` is emitted
/// as an annotation only and is never relied upon: under Draft 2020-12 it is
/// not asserted by default, so every enforced format is a `pattern`.
sealed class SchemaNode {
  const SchemaNode({this.description});

  /// Emitted into the JSON Schema and used in messages.
  final String? description;
}

/// An object with a fixed set of properties; unknown properties are errors.
final class ObjectNode extends SchemaNode {
  const ObjectNode(
    this.properties, {
    this.required = const {},
    super.description,
  });

  /// Declared properties, in document order.
  final Map<String, SchemaNode> properties;

  final Set<String> required;
}

/// An object whose keys are free but constrained by [keys]; every value
/// matches [values].
final class MapNode extends SchemaNode {
  const MapNode({
    required this.keys,
    required this.values,
    this.minProperties,
    super.description,
  });

  final StringNode keys;
  final SchemaNode values;
  final int? minProperties;
}

/// Any JSON object (free-form parameters).
final class FreeObjectNode extends SchemaNode {
  const FreeObjectNode({super.description});
}

final class StringNode extends SchemaNode {
  const StringNode({
    this.values,
    this.pattern,
    this.patternHint,
    this.minLength,
    this.maxLength,
    this.format,
    super.description,
  });

  /// Allowed values (JSON Schema `enum`).
  final List<String>? values;

  /// Anchored regular expression (JSON Schema `pattern`).
  final String? pattern;

  /// Human-readable description of [pattern] for messages.
  final String? patternHint;

  /// Length limits in Unicode code points, as in JSON Schema.
  final int? minLength;
  final int? maxLength;

  /// Annotation only (see [SchemaNode]).
  final String? format;
}

final class IntegerNode extends SchemaNode {
  const IntegerNode({this.minimum, this.maximum, super.description});

  final int? minimum;
  final int? maximum;
}

final class BooleanNode extends SchemaNode {
  const BooleanNode({super.description});
}

final class ArrayNode extends SchemaNode {
  const ArrayNode(
    this.items, {
    this.minItems,
    this.maxItems,
    this.maxItemsHint,
    this.uniqueItems = false,
    super.description,
  });

  final SchemaNode items;
  final int? minItems;
  final int? maxItems;

  /// Explains a `maxItems` limit in messages (for example "no custom
  /// workflows are registered").
  final String? maxItemsHint;

  /// Only used for arrays of strings.
  final bool uniqueItems;
}

/// [inner] or `null`.
final class NullableNode extends SchemaNode {
  const NullableNode(this.inner, {super.description});

  final SchemaNode inner;
}

// ---------------------------------------------------------------------------
// Validation
// ---------------------------------------------------------------------------

final Map<String, RegExp> _patternCache = {};

RegExp _compiled(String pattern) =>
    _patternCache.putIfAbsent(pattern, () => RegExp(pattern, unicode: true));

String _describe(Object? value) => switch (value) {
  null => 'null',
  bool() => 'a boolean',
  int() => 'an integer',
  double() => 'a number',
  String() => 'a string',
  List<Object?>() => 'an array',
  Map<String, Object?>() => 'an object',
  // Decoded JSON always has String keys; a map typed otherwise (for example
  // `Map<dynamic, dynamic>` built in code) is not a JSON object here.
  Map<Object?, Object?>() =>
    'a map without String keys (${value.runtimeType}); JSON objects must be '
        'typed Map<String, Object?>',
  _ => 'an unsupported value',
};

/// Whether [value] is an integer in the JSON Schema sense: an `int`, or a
/// finite `double` without a fractional part (for example `12.0`).
bool isJsonInteger(Object? value) => switch (value) {
  int() => true,
  double() => value.isFinite && value == value.truncateToDouble(),
  _ => false,
};

/// Validates [value] against [node] and appends issues to [issues].
void validateNode(
  SchemaNode node,
  Object? value,
  String path,
  List<ConfigIssue> issues,
) {
  void error(String code, String message, [String? at]) {
    issues.add(
      ConfigIssue.error(path: at ?? path, code: code, message: message),
    );
  }

  switch (node) {
    case NullableNode(:final inner):
      if (value != null) {
        validateNode(inner, value, path, issues);
      }

    case ObjectNode(:final properties, :final required):
      if (value is! Map<String, Object?>) {
        error(IssueCode.type, 'Expected an object, found ${_describe(value)}.');
        return;
      }
      for (final MapEntry(:key, value: child) in properties.entries) {
        final childPath = JsonPath.property(path, key);
        if (value.containsKey(key)) {
          validateNode(child, value[key], childPath, issues);
        } else if (required.contains(key)) {
          error(IssueCode.required, 'Required property is missing.', childPath);
        }
      }
      for (final key in value.keys) {
        if (!properties.containsKey(key)) {
          error(
            IssueCode.unknownProperty,
            'Unknown property "$key". Allowed: ${properties.keys.join(', ')}.',
            JsonPath.property(path, key),
          );
        }
      }

    case MapNode(:final keys, :final values, :final minProperties):
      if (value is! Map<String, Object?>) {
        error(IssueCode.type, 'Expected an object, found ${_describe(value)}.');
        return;
      }
      if (minProperties != null && value.length < minProperties) {
        error(
          IssueCode.minProperties,
          'Expected at least $minProperties entr'
          '${minProperties == 1 ? 'y' : 'ies'}.',
        );
      }
      for (final MapEntry(:key, value: child) in value.entries) {
        final childPath = JsonPath.property(path, key);
        final keyIssues = <ConfigIssue>[];
        validateNode(keys, key, childPath, keyIssues);
        for (final issue in keyIssues) {
          error(
            IssueCode.invalidKey,
            'Invalid key "$key": ${issue.message}',
            childPath,
          );
        }
        validateNode(values, child, childPath, issues);
      }

    case FreeObjectNode():
      if (value is! Map<String, Object?>) {
        error(IssueCode.type, 'Expected an object, found ${_describe(value)}.');
      }

    case StringNode(
      values: final allowed,
      :final pattern,
      :final patternHint,
      :final minLength,
      :final maxLength,
    ):
      if (value is! String) {
        error(IssueCode.type, 'Expected a string, found ${_describe(value)}.');
        return;
      }
      if (allowed != null && !allowed.contains(value)) {
        error(
          IssueCode.enumValue,
          allowed.isEmpty
              ? '"$value" is not allowed here.'
              : '"$value" is not one of: ${allowed.join(', ')}.',
        );
      }
      final length = value.runes.length;
      if (minLength != null && length < minLength) {
        error(IssueCode.minLength, 'Must have at least $minLength characters.');
      }
      if (maxLength != null && length > maxLength) {
        error(
          IssueCode.maxLength,
          'Must have at most $maxLength characters (has $length).',
        );
      }
      if (pattern != null && !_compiled(pattern).hasMatch(value)) {
        error(
          IssueCode.pattern,
          '"$value" is invalid: ${patternHint ?? 'must match $pattern'}.',
        );
      }

    case IntegerNode(:final minimum, :final maximum):
      // JSON Schema Draft 2020-12: a number with a zero fractional part is
      // an integer, so 12.0 is accepted (jsonDecode yields a double for it)
      // and the models read it with `num.toInt()`. 12.5 is rejected.
      if (!isJsonInteger(value)) {
        error(
          IssueCode.type,
          'Expected an integer, found ${_describe(value)}.',
        );
        return;
      }
      value as num;
      if (minimum != null && value < minimum) {
        error(IssueCode.minimum, 'Must be at least $minimum.');
      }
      if (maximum != null && value > maximum) {
        error(IssueCode.maximum, 'Must be at most $maximum.');
      }

    case BooleanNode():
      if (value is! bool) {
        error(IssueCode.type, 'Expected a boolean, found ${_describe(value)}.');
      }

    case ArrayNode(
      :final items,
      :final minItems,
      :final maxItems,
      :final maxItemsHint,
      :final uniqueItems,
    ):
      if (value is! List<Object?>) {
        error(IssueCode.type, 'Expected an array, found ${_describe(value)}.');
        return;
      }
      if (minItems != null && value.length < minItems) {
        error(IssueCode.minItems, 'Expected at least $minItems item(s).');
      }
      if (maxItems != null && value.length > maxItems) {
        error(
          IssueCode.maxItems,
          maxItemsHint ?? 'Expected at most $maxItems item(s).',
        );
      }
      if (uniqueItems) {
        final seen = <Object?>{};
        for (var i = 0; i < value.length; i++) {
          if (!seen.add(value[i])) {
            error(
              IssueCode.uniqueItems,
              'Duplicate value ${value[i]}.',
              JsonPath.index(path, i),
            );
          }
        }
      }
      for (var i = 0; i < value.length; i++) {
        validateNode(items, value[i], JsonPath.index(path, i), issues);
      }
  }
}

// ---------------------------------------------------------------------------
// Canonical key order
// ---------------------------------------------------------------------------

/// [value] (a decoded JSON document matching [node]) with a fixed key order,
/// so equal documents always serialize to identical bytes:
/// - [ObjectNode]: declared properties in declaration order, then any
///   undeclared keys sorted (they only occur in invalid documents);
/// - [MapNode] with enumerated keys (API module maps): enumeration order;
///   other [MapNode]s (locale maps): keys sorted;
/// - [FreeObjectNode] (workflow parameters): keys sorted at every depth;
/// - arrays keep their element order; scalars are unchanged.
///
/// Keys are sorted by UTF-16 code units (`String.compareTo`). Only key order
/// changes: the result is equal to [value] as a JSON value.
Object? canonicalizeNode(SchemaNode node, Object? value) {
  switch (node) {
    case NullableNode(:final inner):
      return value == null ? null : canonicalizeNode(inner, value);
    case ObjectNode(:final properties) when value is Map<String, Object?>:
      return {
        for (final MapEntry(:key, value: child) in properties.entries)
          if (value.containsKey(key)) key: canonicalizeNode(child, value[key]),
        for (final key in _sortedKeys(value))
          if (!properties.containsKey(key)) key: _sortedDeep(value[key]),
      };
    case MapNode(:final keys, :final values) when value is Map<String, Object?>:
      final order = keys.values;
      final ordered = order == null
          ? _sortedKeys(value)
          : [
              for (final key in order)
                if (value.containsKey(key)) key,
              for (final key in _sortedKeys(value))
                if (!order.contains(key)) key,
            ];
      return {
        for (final key in ordered) key: canonicalizeNode(values, value[key]),
      };
    case FreeObjectNode():
      return _sortedDeep(value);
    case ArrayNode(:final items) when value is List<Object?>:
      return [for (final element in value) canonicalizeNode(items, element)];
    case _:
      return _sortedDeep(value);
  }
}

List<String> _sortedKeys(Map<String, Object?> map) => map.keys.toList()..sort();

Object? _sortedDeep(Object? value) => switch (value) {
  final Map<String, Object?> map => {
    for (final key in _sortedKeys(map)) key: _sortedDeep(map[key]),
  },
  final List<Object?> list => [for (final e in list) _sortedDeep(e)],
  _ => value,
};

// ---------------------------------------------------------------------------
// JSON Schema generation
// ---------------------------------------------------------------------------

/// The JSON Schema (Draft 2020-12 vocabulary) equivalent of [node].
Map<String, Object?> toJsonSchema(SchemaNode node) {
  final schema = <String, Object?>{};
  final description = node.description;
  switch (node) {
    case NullableNode(:final inner):
      final innerSchema = toJsonSchema(inner);
      final type = innerSchema['type'];
      innerSchema['type'] = type is String ? [type, 'null'] : type;
      if (description != null) {
        innerSchema['description'] = description;
      }
      return innerSchema;

    case ObjectNode(:final properties, :final required):
      schema['type'] = 'object';
      if (description != null) schema['description'] = description;
      schema['properties'] = {
        for (final MapEntry(:key, :value) in properties.entries)
          key: toJsonSchema(value),
      };
      if (required.isNotEmpty) {
        schema['required'] = [
          for (final key in properties.keys)
            if (required.contains(key)) key,
        ];
      }
      schema['additionalProperties'] = false;

    case MapNode(:final keys, :final values, :final minProperties):
      schema['type'] = 'object';
      if (description != null) schema['description'] = description;
      final keySchema = toJsonSchema(keys)..remove('type');
      schema['propertyNames'] = keySchema;
      schema['additionalProperties'] = toJsonSchema(values);
      if (minProperties != null) schema['minProperties'] = minProperties;

    case FreeObjectNode():
      schema['type'] = 'object';
      if (description != null) schema['description'] = description;

    case StringNode(
      values: final allowed,
      :final pattern,
      :final minLength,
      :final maxLength,
      :final format,
    ):
      schema['type'] = 'string';
      if (description != null) schema['description'] = description;
      if (allowed != null) schema['enum'] = allowed;
      if (minLength != null) schema['minLength'] = minLength;
      if (maxLength != null) schema['maxLength'] = maxLength;
      if (pattern != null) schema['pattern'] = pattern;
      if (format != null) schema['format'] = format;

    case IntegerNode(:final minimum, :final maximum):
      schema['type'] = 'integer';
      if (description != null) schema['description'] = description;
      if (minimum != null) schema['minimum'] = minimum;
      if (maximum != null) schema['maximum'] = maximum;

    case BooleanNode():
      schema['type'] = 'boolean';
      if (description != null) schema['description'] = description;

    case ArrayNode(
      :final items,
      :final minItems,
      :final maxItems,
      :final uniqueItems,
    ):
      schema['type'] = 'array';
      if (description != null) schema['description'] = description;
      schema['items'] = toJsonSchema(items);
      if (minItems != null) schema['minItems'] = minItems;
      if (maxItems != null) schema['maxItems'] = maxItems;
      if (uniqueItems) schema['uniqueItems'] = true;
  }
  return schema;
}
