import 'dart:convert';
import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:json_schema/json_schema.dart';
import 'package:test/test.dart';

import 'support/cases.dart';
import 'support/fixtures.dart';

const _schemaPath = '../../schemas/client-config/1.0.json';

void main() {
  late JsonSchema schema;

  setUpAll(() {
    schema = JsonSchema.create(
      jsonDecode(File(_schemaPath).readAsStringSync()) as Object,
    );
  });

  // Strict: validates exactly like default tooling (formats not asserted).
  bool schemaAccepts(Object? instance) => schema.validate(instance).isValid;

  group('committed schema', () {
    test('equals the generator output', () {
      expect(
        File(_schemaPath).readAsStringSync(),
        encodeClientConfigJsonSchema(),
        reason: 'Regenerate: dart run tool/generate_json_schema.dart',
      );
    });

    test('declares and is parsed as Draft 2020-12', () {
      final raw = jsonDecode(
        File(_schemaPath).readAsStringSync(),
      ) as Map<String, Object?>;
      expect(raw[r'$schema'], 'https://json-schema.org/draft/2020-12/schema');
      expect(schema.schemaVersion, SchemaVersion.draft2020_12);
    });

    test('every format annotation is backed by a pattern', () {
      final raw = jsonDecode(File(_schemaPath).readAsStringSync()) as Object;
      var formats = 0;
      void walk(Object? node, String at) {
        if (node is Map<String, Object?>) {
          if (node.containsKey('format') && node['format'] is String) {
            formats += 1;
            expect(node['pattern'], isA<String>(), reason: at);
          }
          node.forEach((k, v) => walk(v, '$at/$k'));
        } else if (node is List<Object?>) {
          for (var i = 0; i < node.length; i++) {
            walk(node[i], '$at/$i');
          }
        }
      }

      walk(raw, '#');
      expect(formats, greaterThan(0));
    });

    test('objects reject unknown properties everywhere', () {
      final raw = jsonDecode(File(_schemaPath).readAsStringSync()) as Object;
      void walk(Object? node, String at) {
        if (node is Map<String, Object?>) {
          if (node['type'] == 'object' && node.containsKey('properties')) {
            expect(node['additionalProperties'], false, reason: at);
          }
          node.forEach((k, v) => walk(v, '$at/$k'));
        } else if (node is List<Object?>) {
          for (final v in node) {
            walk(v, at);
          }
        }
      }

      walk(raw, '#');
    });

    test('override keys are exactly the 14 API module keys', () {
      final raw = jsonDecode(
        File(_schemaPath).readAsStringSync(),
      ) as Map<String, Object?>;
      Object? at(Object? node, List<String> path) => path.fold(
        node,
        (n, k) => (n! as Map<String, Object?>)[k],
      );
      final overrides = at(raw, [
        'properties',
        'runtime',
        'properties',
        'environments',
        'properties',
        'development',
        'properties',
        'dataSourceOverrides',
      ]);
      expect(
        at(overrides, ['propertyNames', 'enum']),
        ApiModule.values.map((m) => m.key).toList(),
      );
    });
  });

  group('agreement with the Dart validator', () {
    for (final name in validFixtures) {
      test('$name is accepted by both', () {
        expect(
          schemaAccepts(fixture(name)),
          isTrue,
          reason: '${schema.validate(fixture(name)).errors}',
        );
        expect(validateClientConfigStructure(fixture(name)), isEmpty);
      });
    }

    for (final c in invalidCases.where((c) => c.schemaRejects)) {
      test('structural: ${c.name} is rejected by both', () {
        final json = c.build();
        expect(schemaAccepts(json), isFalse);
        expect(
          validateClientConfigStructure(json).any((i) => i.isError),
          isTrue,
        );
      });
    }

    // Content rules are Dart-only by design (configuration spec §1.1): the
    // JSON Schema cannot inspect key names or values inside free-form
    // workflow params. Listed explicitly so the gap stays visible.
    for (final c in invalidCases.where((c) => !c.schemaRejects)) {
      test('Dart-only: ${c.name} passes the schema, fails Dart', () {
        final json = c.build();
        expect(schemaAccepts(json), isTrue);
        expect(
          validateClientConfigStructure(json).map((i) => i.code),
          contains(c.code),
        );
      });
    }
  });

  group('format validation', () {
    test('Draft 2020-12 does not assert "format" by default', () {
      final emailOnly = JsonSchema.create({
        r'$schema': 'https://json-schema.org/draft/2020-12/schema',
        'type': 'string',
        'format': 'email',
      });
      expect(emailOnly.validate('not-an-email').isValid, isTrue);
      expect(
        emailOnly.validate('not-an-email', validateFormats: true).isValid,
        isFalse,
      );
    });

    final formatCases = <String, (String, Object?)>{
      'email': ('runtime.links.supportEmail', 'not-an-email'),
      'uri (scheme)': ('runtime.links.termsUrl', 'example.com/terms'),
      'uri (whitespace)': ('runtime.links.privacyPolicyUrl', 'https://a b.com'),
      'color': ('runtime.branding.colors.light.primary', '#12345'),
      'ulid': ('client.organizationId', '01JF3Q8Z7Y6X5W4V3T2S1R0QP'),
      'semver': ('build.version.name', '1.0.0-beta'),
      'locale': ('runtime.localization.defaultLocale', 'e'),
      'asset': ('runtime.branding.logo.primary', 'branding/logo.png'),
    };
    formatCases.forEach((label, entry) {
      final (path, value) = entry;
      test('$label is enforced without validateFormats', () {
        final json = fixture('minimal_event.json');
        mutate(json, path, value);
        expect(schema.validate(json).isValid, isFalse);
        expect(schema.validate(json, validateFormats: false).isValid, isFalse);
        expect(
          validateClientConfigStructure(json).map((i) => (i.path, i.code)),
          [(path, IssueCode.pattern)],
        );
      });
    });

    // Draft 2020-12: a number with a zero fractional part is an integer.
    // Both validators agree, including the range limits.
    final integerCases = <(String, Object?, bool)>[
      ('build.version.buildNumber', 12, true),
      ('build.version.buildNumber', 12.0, true),
      ('build.version.buildNumber', 2100000000.0, true),
      ('build.version.buildNumber', 12.5, false),
      ('build.version.buildNumber', 12.000000000000002, false),
      ('build.version.buildNumber', 0.0, false),
      ('build.version.buildNumber', -1.0, false),
      ('build.version.buildNumber', 2100000001.0, false),
      ('build.version.buildNumber', 1e300, false),
    ];
    for (final (path, value, valid) in integerCases) {
      test('integer $value at $path: ${valid ? 'accepted' : 'rejected'} '
          'by both', () {
        final json = fixture('minimal_event.json');
        mutate(json, path, value);
        expect(schemaAccepts(json), valid);
        expect(
          validateClientConfigStructure(json).any((i) => i.isError),
          !valid,
        );
      });
    }
  });
}
