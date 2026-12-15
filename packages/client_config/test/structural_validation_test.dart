import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/cases.dart';
import 'support/fixtures.dart';

void main() {
  group('valid fixtures', () {
    for (final name in validFixtures) {
      test('$name has no errors', () {
        final issues = validateClientConfigStructure(fixture(name));
        expect(issues.where((i) => i.isError), isEmpty, reason: '$issues');
      });
    }
  });

  group('invalid documents', () {
    for (final c in invalidCases) {
      test('${c.name} -> ${c.code} at ${c.errorPath}', () {
        final issues = validateClientConfigStructure(c.build());
        final errors = issues.where((i) => i.isError).toList();
        expect(
          errors.map((i) => (i.path, i.code)),
          contains((c.errorPath, c.code)),
          reason: '$errors',
        );
        // Each case changes exactly one thing, so exactly one error.
        expect(errors, hasLength(1), reason: '$errors');
      });
    }
  });

  group('document shape', () {
    test('a non-object root is a type error at the root', () {
      for (final value in <Object?>[null, 42, 'x', <Object?>[]]) {
        final issues = validateClientConfigStructure(value);
        expect(issues.single.path, '');
        expect(issues.single.code, IssueCode.type);
      }
    });

    test('a missing object reports only the object, not its children', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'client', remove);
      final issues = validateClientConfigStructure(json);
      expect(issues.map((i) => (i.path, i.code)), [
        ('client', IssueCode.required),
      ]);
    });

    test('unsupported schemaVersion stops validation with one issue', () {
      final json = fixture('minimal_event.json')
        ..['schemaVersion'] = '1.1'
        ..['client'] = 'broken';
      final issues = validateClientConfigStructure(json);
      expect(issues.single.code, IssueCode.unsupportedSchemaVersion);
      expect(issues.single.path, 'schemaVersion');
    });

    test(r'$schema editor hint is allowed at the root', () {
      final json = fixture('minimal_event.json')
        ..[r'$schema'] = '../../schemas/client-config/1.0.json';
      expect(validateClientConfigStructure(json), isEmpty);
    });

    test('dark colors may be null', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'runtime.branding.colors.dark', null);
      expect(validateClientConfigStructure(json), isEmpty);
    });

    test('length limits count characters, not UTF-16 code units', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'client.displayName', '🎉' * 30);
      expect(validateClientConfigStructure(json), isEmpty);
      mutate(json, 'client.displayName', '🎉' * 31);
      expect(
        validateClientConfigStructure(json).single.code,
        IssueCode.maxLength,
      );
    });

    test('non-identifier keys use bracket notation in paths', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'client', {
        ...(json['client']! as Map<String, Object?>),
        'my key': 1,
      });
      final issue = validateClientConfigStructure(json).single;
      expect(issue.path, 'client["my key"]');
      expect(issue.toString(), contains('client["my key"]'));
    });
  });

  group('all errors are collected', () {
    test('several independent errors are reported in document order', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'client.mode', 'app');
      mutate(json, 'build.version.buildNumber', 0);
      mutate(json, 'runtime.navigation.items[1].icon', 'Person');
      mutate(json, 'runtime.links.supportEmail', 'nope');
      final issues = validateClientConfigStructure(json);
      expect(issues.map((i) => (i.path, i.code)), [
        ('client.mode', IssueCode.enumValue),
        ('build.version.buildNumber', IssueCode.minimum),
        ('runtime.navigation.items[1].icon', IssueCode.pattern),
        ('runtime.links.supportEmail', IssueCode.pattern),
      ]);
    });

    test('a string can fail several rules at once', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'build.demo', {'displayName': ''});
      mutate(json, 'runtime.navigation.items', [
        for (var i = 0; i < 13; i++)
          {
            'destination': 'home',
            'label': {'en': 'x'},
            'icon': 'home',
          },
      ]);
      final codes = validateClientConfigStructure(json).map((i) => i.code);
      expect(codes, containsAll([IssueCode.minLength, IssueCode.maxItems]));
    });
  });

  group('content rules', () {
    test('forbidden key replaces the unknown-property error', () {
      final json = fixture('minimal_event.json')..['password'] = 'x';
      final issues = validateClientConfigStructure(json);
      expect(issues.map((i) => i.code), [IssueCode.forbiddenKey]);
    });

    test('forbidden key fragments are matched after normalization', () {
      for (final key in [
        'Password',
        'API_KEY',
        'api-key',
        'private.key',
        'accessToken',
        'keyStorePath',
        'cert.p12',
        'signingConfig',
        'clientSecret',
      ]) {
        final json = fixture('minimal_event.json');
        mutate(json, 'runtime.workflows.dashboard.params', {key: 'x'});
        final issues = validateClientConfigStructure(json);
        expect(issues.map((i) => i.code), [
          IssueCode.forbiddenKey,
        ], reason: key);
      }
    });

    test('http:// in a structural URL is reported once, as a pattern', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'runtime.links.termsUrl', 'http://example.com');
      expect(
        validateClientConfigStructure(json).map((i) => i.code),
        [IssueCode.pattern],
      );
    });

    test('private key material is a warning', () {
      final json = fixture('minimal_event.json');
      mutate(
        json,
        'runtime.workflows.dashboard.params.note',
        '-----BEGIN PRIVATE KEY-----MIIE',
      );
      final issue = validateClientConfigStructure(json).single;
      expect(issue.severity, IssueSeverity.warning);
      expect(issue.code, IssueCode.possibleCredential);
      expect(issue.path, 'runtime.workflows.dashboard.params.note');
    });

    test('long high-entropy strings are a warning', () {
      final json = fixture('minimal_event.json');
      mutate(
        json,
        'runtime.workflows.dashboard.params.value',
        'aK9#xQ2!mZ7pL4vR8tW1nB6cY3hJ5dF0',
      );
      final issue = validateClientConfigStructure(json).single;
      expect(issue.code, IssueCode.possibleCredential);
      expect(issue.isError, isFalse);
    });

    test('ordinary values do not trigger the credential heuristic', () {
      for (final name in validFixtures) {
        expect(
          validateClientConfigStructure(fixture(name)),
          isEmpty,
          reason: name,
        );
      }
      final json = fixture('minimal_event.json');
      mutate(
        json,
        'runtime.workflows.dashboard.params.text',
        'A long sentence with spaces is not a credential at all.',
      );
      mutate(
        json,
        'runtime.workflows.dashboard.params.ulid',
        '01JF3Q8Z7Y6X5W4V3T2S1R0QPN',
      );
      expect(validateClientConfigStructure(json), isEmpty);
    });

    test('identifiers outside the recommended rule are warnings', () {
      final json = fixture('minimal_organization.json');
      mutate(json, 'build.android.applicationId', 'com.Acme.my_app');
      mutate(json, 'build.ios.bundleId', 'com.acme.my-app');
      mutate(json, 'build.demo.androidApplicationId', 'com.acme.App.demo');
      mutate(json, 'build.demo.iosBundleId', 'com.acme.App-demo');
      final issues = validateClientConfigStructure(json);
      expect(issues.every((i) => !i.isError), isTrue, reason: '$issues');
      expect(issues.map((i) => (i.path, i.code)), [
        ('build.android.applicationId', IssueCode.notRecommended),
        ('build.ios.bundleId', IssueCode.notRecommended),
        ('build.demo.androidApplicationId', IssueCode.notRecommended),
        ('build.demo.iosBundleId', IssueCode.notRecommended),
      ]);
    });

    test('invalid identifiers get the error, not also the warning', () {
      final json = fixture('minimal_event.json');
      mutate(json, 'build.android.applicationId', 'Acme');
      expect(
        validateClientConfigStructure(json).map((i) => i.code),
        [IssueCode.pattern],
      );
    });
  });

  test('validation is deterministic for identical input', () {
    for (final c in invalidCases) {
      final first = validateClientConfigStructure(c.build());
      final second = validateClientConfigStructure(c.build());
      expect(second, first, reason: c.name);
    }
  });
}
