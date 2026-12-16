import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';

/// Replaces the single occurrence of [from] in fixture [name]'s source.
String _source(String name, String from, String to) {
  final source = fixtureSource(name);
  expect(from.allMatches(source), hasLength(1), reason: from);
  return source.replaceFirst(from, to);
}

List<(String, String)> _errors(String source) => [
  for (final issue in parseClientConfig(source).errors)
    (issue.path, issue.code),
];

void main() {
  group('integers (JSON Schema Draft 2020-12 semantics)', () {
    for (final literal in ['12', '12.0', '12.00', '1.2e1', '120e-1']) {
      test('buildNumber $literal is accepted and normalized to int 12', () {
        final result = parseClientConfig(
          _source(
            'minimal_event.json',
            '"buildNumber": 1',
            '"buildNumber": $literal',
          ),
        );
        expect(
          result,
          isA<ConfigParseSuccess<ValidatedClientConfig>>(),
          reason: '${result.issues}',
        );
        final config =
            (result as ConfigParseSuccess<ValidatedClientConfig>).value.config;
        final buildNumber = config.build.version.buildNumber;
        expect(buildNumber, 12);
        expect(buildNumber, isA<int>());
        // Serializes back as an integer literal.
        expect(jsonEncode(config.toJson()), contains('"buildNumber":12}'));
      });
    }

    test('font weight 400.0 is accepted and normalized to int', () {
      final result = parseClientConfig(
        _source('spec_example.json', '"weight": 400', '"weight": 400.0'),
      );
      final config =
          (result as ConfigParseSuccess<ValidatedClientConfig>).value.config;
      final weight = config.runtime.branding.typography!.fonts!.first.weight;
      expect(weight, 400);
      expect(weight, isA<int>());
    });

    for (final (literal, code) in [
      ('12.5', IssueCode.type),
      ('1.25e1', IssueCode.type),
      ('0.5', IssueCode.type),
      ('"12"', IssueCode.type),
      ('0', IssueCode.minimum),
      ('0.0', IssueCode.minimum),
      ('-3.0', IssueCode.minimum),
      ('2100000001', IssueCode.maximum),
      ('2100000001.0', IssueCode.maximum),
      ('2.100000001e9', IssueCode.maximum),
      ('1e300', IssueCode.maximum),
    ]) {
      test('buildNumber $literal is rejected ($code)', () {
        expect(
          _errors(
            _source(
              'minimal_event.json',
              '"buildNumber": 1',
              '"buildNumber": $literal',
            ),
          ),
          [('build.version.buildNumber', code)],
        );
      });
    }

    test('range limits are inclusive for integral doubles', () {
      expect(
        _errors(
          _source(
            'minimal_event.json',
            '"buildNumber": 1',
            '"buildNumber": 1.0',
          ),
        ),
        isEmpty,
      );
      expect(
        _errors(
          _source(
            'minimal_event.json',
            '"buildNumber": 1',
            '"buildNumber": 2100000000.0',
          ),
        ),
        isEmpty,
      );
    });

    for (final (literal, code) in [
      ('99.0', IssueCode.minimum),
      ('1000.0', IssueCode.maximum),
      ('400.5', IssueCode.type),
    ]) {
      test('font weight $literal is rejected ($code)', () {
        expect(
          _errors(
            _source('spec_example.json', '"weight": 400', '"weight": $literal'),
          ),
          [('runtime.branding.typography.fonts[0].weight', code)],
        );
      });
    }
  });
}
