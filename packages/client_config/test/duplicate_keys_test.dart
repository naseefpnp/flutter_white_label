import 'package:client_config/client_config.dart';
import 'package:client_config/src/validation/duplicate_keys.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';

/// Replaces the single occurrence of [from] in fixture [name]'s source.
String _source(String name, String from, String to) {
  final source = fixtureSource(name);
  expect(from.allMatches(source), hasLength(1), reason: from);
  return source.replaceFirst(from, to);
}

List<(String, String)> _issues(
  ConfigParseResult<ValidatedClientConfig> result,
) => [
  for (final issue in result.issues) (issue.path, issue.code),
];

void main() {
  group('parseClientConfig rejects duplicate keys', () {
    test('root level', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"schemaVersion": "1.0",',
          '"schemaVersion": "1.0", "schemaVersion": "1.0",',
        ),
      );
      expect(result, isA<ConfigParseFailure<ValidatedClientConfig>>());
      expect(_issues(result), [('schemaVersion', IssueCode.duplicateKey)]);
      expect(result.issues.single.isError, isTrue);
      expect(result.issues.single.message, contains('"schemaVersion"'));
      expect(result.issues.single.message, contains('2 times'));
    });

    test('nested object', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"mode": "event",',
          '"mode": "event", "mode": "organization",',
        ),
      );
      expect(_issues(result), [('client.mode', IssueCode.duplicateKey)]);
    });

    test('deeply nested object', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"light": { "primary": "#0B3D91",',
          '"light": { "primary": "#0B3D91", "primary": "#000000",',
        ),
      );
      expect(_issues(result), [
        ('runtime.branding.colors.light.primary', IssueCode.duplicateKey),
      ]);
    });

    test('object inside an array', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"label": { "en": "Me" }, "icon": "person"',
          '"label": { "en": "Me" }, "icon": "person", "icon": "account"',
        ),
      );
      expect(_issues(result), [
        ('runtime.navigation.items[1].icon', IssueCode.duplicateKey),
      ]);
    });

    test('object nested in an object inside an array', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"label": { "en": "Home" }',
          '"label": { "en": "Home", "en": "Start" }',
        ),
      );
      expect(_issues(result), [
        ('runtime.navigation.items[0].label.en', IssueCode.duplicateKey),
      ]);
    });

    test('free-form workflow params', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"id": "dashboard.event_standard", "params": {}',
          '"id": "dashboard.event_standard", '
              '"params": { "rows": [ { "a": 1, "a": 1 } ] }',
        ),
      );
      expect(_issues(result), [
        (
          'runtime.workflows.dashboard.params.rows[0].a',
          IssueCode.duplicateKey,
        ),
      ]);
    });

    test('identical duplicate values are still an error', () {
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"displayName": "Minimal Event",',
          '"displayName": "Minimal Event", "displayName": "Minimal Event",',
        ),
      );
      expect(_issues(result), [('client.displayName', IssueCode.duplicateKey)]);
    });

    test('no value is selected: the document is not interpreted', () {
      // The last value would be structurally invalid and the first valid;
      // neither is chosen, only the duplicate is reported.
      final result = parseClientConfig(
        _source(
          'minimal_event.json',
          '"mode": "event",',
          '"mode": "event", "mode": "app",',
        ),
      );
      expect(result, isA<ConfigParseFailure<ValidatedClientConfig>>());
      expect(_issues(result), [('client.mode', IssueCode.duplicateKey)]);
    });

    test('all duplicates are reported in document order', () {
      var source = _source(
        'minimal_event.json',
        '"schemaVersion": "1.0",',
        '"schemaVersion": "1.0", "schemaVersion": "1.0",',
      );
      source = source
          .replaceFirst('"mode": "event",', '"mode": "event", "mode": "event",')
          .replaceFirst(
            '"label": { "en": "Me" }',
            '"label": { "en": "Me", "en": "Me" }',
          );
      expect(_issues(parseClientConfig(source)), [
        ('schemaVersion', IssueCode.duplicateKey),
        ('client.mode', IssueCode.duplicateKey),
        ('runtime.navigation.items[1].label.en', IssueCode.duplicateKey),
      ]);
    });

    test('valid fixtures have no duplicates', () {
      for (final name in validFixtures) {
        expect(findDuplicateKeys(fixtureSource(name)), isEmpty, reason: name);
      }
    });

    test('invalid JSON is still reported as invalid-json first', () {
      final result = parseClientConfig('{"a": 1, "a": ');
      expect(_issues(result), [('', IssueCode.invalidJson)]);
    });
  });

  group('findDuplicateKeys', () {
    List<(String, String)> scan(String source) => [
      for (final issue in findDuplicateKeys(source)) (issue.path, issue.code),
    ];

    test('keys are compared after decoding escapes', () {
      expect(scan(r'{"id": 1, "id": 2}'), [('id', IssueCode.duplicateKey)]);
    });

    test('a key repeated three times is one issue with the count', () {
      final issues = findDuplicateKeys('{"a": 1, "a": 2, "a": 3}');
      expect(issues, hasLength(1));
      expect(issues.single.message, contains('3 times'));
    });

    test('the same key in different objects is not a duplicate', () {
      expect(
        scan('{"a": {"x": 1}, "b": {"x": 2}, "c": [{"x": 1}, {"x": 2}]}'),
        isEmpty,
      );
    });

    test('a key and a string value with the same text are not duplicates', () {
      expect(scan('{"a": "a", "b": ["a", "a"]}'), isEmpty);
    });

    test('JSON text inside string values is not scanned', () {
      expect(
        scan(r'{"note": "{\"a\": 1, \"a\": 2}", "other": "x\\"}'),
        isEmpty,
      );
    });

    test('array indices are tracked across nested arrays and objects', () {
      expect(
        scan(
          '[[], [{"k": 1}, {"k": 1, "k": 2}], {"z": [0, {"q": 1, "q": 1}]}]',
        ),
        [
          ('[1][1].k', IssueCode.duplicateKey),
          ('[2].z[1].q', IssueCode.duplicateKey),
        ],
      );
    });

    test('non-identifier keys use bracket notation', () {
      expect(scan('{"o": {"my key": 1, "my key": 2}}'), [
        ('o["my key"]', IssueCode.duplicateKey),
      ]);
    });

    test('scalars and empty containers at the root', () {
      for (final source in ['1', '"x"', 'null', '[]', '{}', ' { } ']) {
        expect(scan(source), isEmpty, reason: source);
      }
    });

    test('deep nesting does not overflow the stack', () {
      const depth = 100000;
      final source = '${'[' * depth}{"a": 1, "a": 2}${']' * depth}';
      final issues = findDuplicateKeys(source);
      expect(issues.single.code, IssueCode.duplicateKey);
      expect(issues.single.path, '${'[0]' * depth}.a');
    });

    test('the scan is deterministic', () {
      const source = '{"b": 1, "a": 1, "b": 2, "a": 2}';
      expect(findDuplicateKeys(source), findDuplicateKeys(source));
      expect(scan(source), [
        ('b', IssueCode.duplicateKey),
        ('a', IssueCode.duplicateKey),
      ]);
    });
  });
}
