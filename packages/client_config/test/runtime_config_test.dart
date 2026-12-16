import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

/// A decoded resolved configuration of [fixtureName] for [env].
Map<String, Object?> _runtimeJson(
  String fixtureName,
  EnvironmentName env,
) => jsonDecode(
  encodeRuntimeConfig(
    successValue(resolveRuntimeConfig(validatedFixture(fixtureName), env)),
  ),
) as Map<String, Object?>;

List<(String, String)> _errors(Map<String, Object?> json) =>
    errorsOf(parseRuntimeConfig(jsonEncode(json)));

void main() {
  const org = 'minimal_organization.json';
  const spec = 'spec_example.json';

  test('round-trip: parse(encode(config)) == config', () {
    final config = successValue(
      resolveRuntimeConfig(
        validatedFixture(spec),
        EnvironmentName.development,
      ),
    );
    final parsed = successValue(
      parseRuntimeConfig(encodeRuntimeConfig(config)),
    );
    expect(parsed, config);
  });

  group('structural rules of the resolved form', () {
    final cases = <(String, String, Object?, String, String)>[
      // (name, path to change, value, error path, code)
      (
        'build section',
        'build',
        <String, Object?>{},
        'build',
        IssueCode.unknownProperty,
      ),
      (
        'environments section',
        'runtime.environments',
        <String, Object?>{},
        'runtime.environments',
        IssueCode.unknownProperty,
      ),
      (
        'unknown api property',
        'runtime.api.token',
        'x',
        'runtime.api.token',
        IssueCode.forbiddenKey,
      ),
      (
        'missing environment',
        'environment',
        remove,
        'environment',
        IssueCode.required,
      ),
      (
        'unknown environment',
        'environment',
        'qa',
        'environment',
        IssueCode.enumValue,
      ),
      (
        'missing overrides object',
        'runtime.api.dataSourceOverrides',
        remove,
        'runtime.api.dataSourceOverrides',
        IssueCode.required,
      ),
      (
        'missing defaulted feature',
        'runtime.features.myEvents',
        remove,
        'runtime.features.myEvents',
        IssueCode.required,
      ),
      (
        'missing defaulted option',
        'runtime.features.sessions.options.showTracks',
        remove,
        'runtime.features.sessions.options.showTracks',
        IssueCode.required,
      ),
      (
        'options on an option-less feature',
        'runtime.features.speakers.options',
        <String, Object?>{},
        'runtime.features.speakers.options',
        IssueCode.unknownProperty,
      ),
      (
        'missing allowAnonymousBrowsing',
        'runtime.auth.allowAnonymousBrowsing',
        remove,
        'runtime.auth.allowAnonymousBrowsing',
        IssueCode.required,
      ),
      (
        'missing logo.onPrimary',
        'runtime.branding.logo.onPrimary',
        remove,
        'runtime.branding.logo.onPrimary',
        IssueCode.required,
      ),
      (
        'missing typography scale',
        'runtime.branding.typography.scale',
        remove,
        'runtime.branding.typography.scale',
        IssueCode.required,
      ),
      (
        'missing shape',
        'runtime.branding.shape',
        remove,
        'runtime.branding.shape',
        IssueCode.required,
      ),
      (
        'missing custom workflows',
        'runtime.workflows.custom',
        remove,
        'runtime.workflows.custom',
        IssueCode.required,
      ),
      (
        'apiBaseUrl instead of baseUrl',
        'runtime.api.apiBaseUrl',
        'https://x.example.com',
        'runtime.api.apiBaseUrl',
        IssueCode.unknownProperty,
      ),
      (
        'unsupported schema version',
        'schemaVersion',
        '2.0',
        'schemaVersion',
        IssueCode.unsupportedSchemaVersion,
      ),
    ];
    for (final (name, path, value, errorPath, code) in cases) {
      test(name, () {
        final json = _runtimeJson(spec, EnvironmentName.staging);
        mutate(json, path, value);
        expect(_errors(json), [(errorPath, code)]);
      });
    }

    test('duplicate keys are rejected', () {
      final text =
          encodeRuntimeConfig(
            successValue(
              resolveRuntimeConfig(
                validatedFixture(spec),
                EnvironmentName.demo,
              ),
            ),
          ).replaceFirst(
            '"environment": "demo",',
            '"environment": "demo", "environment": "production",',
          );
      expect(errorsOf(parseRuntimeConfig(text)), [
        ('environment', IssueCode.duplicateKey),
      ]);
    });

    test('invalid JSON is reported', () {
      expect(errorsOf(parseRuntimeConfig('{')), [('', IssueCode.invalidJson)]);
    });
  });

  group('production safety cannot be bypassed in a runtime config', () {
    Map<String, Object?> production() =>
        _runtimeJson(org, EnvironmentName.production);

    test('valid production config', () {
      expect(_errors(production()), isEmpty);
    });

    test('mock data source', () {
      final json = production();
      mutate(json, 'runtime.api', {
        'dataSource': 'mock',
        'dataSourceOverrides': <String, Object?>{},
      });
      expect(_errors(json), [
        ('runtime.api.dataSource', IssueCode.dataSourcePolicy),
      ]);
    });

    test('any override', () {
      final json = production();
      mutate(json, 'runtime.api.dataSourceOverrides', {'community': 'api'});
      expect(_errors(json), [
        ('runtime.api.dataSourceOverrides', IssueCode.notAllowed),
      ]);
    });

    test('a mock override', () {
      final json = production();
      mutate(json, 'runtime.api.dataSourceOverrides', {'cme': 'mock'});
      expect(
        _errors(json),
        contains(('runtime.api.dataSourceOverrides', IssueCode.notAllowed)),
      );
    });

    test('missing base URL', () {
      final json = production();
      mutate(json, 'runtime.api.baseUrl', remove);
      expect(_errors(json), [('runtime.api.baseUrl', IssueCode.required)]);
    });

    test('a demo environment relabelled as production is still checked', () {
      final json = _runtimeJson(org, EnvironmentName.demo);
      mutate(json, 'environment', 'production');
      expect(
        _errors(json),
        contains(('runtime.api.dataSource', IssueCode.dataSourcePolicy)),
      );
    });

    test('validateRuntimeConfig applies the same rules to typed values', () {
      final config = successValue(
        resolveRuntimeConfig(
          validatedFixture(org),
          EnvironmentName.production,
        ),
      );
      final tampered = config.copyWith(
        runtime: config.runtime.copyWith(
          api: config.runtime.api.copyWith(
            dataSourceOverrides: {ApiModule.community: DataSourceMode.mock},
          ),
        ),
      );
      expect(
        errorsOf(validateRuntimeConfig(tampered)),
        contains(('runtime.api.dataSourceOverrides', IssueCode.notAllowed)),
      );
    });
  });

  group('semantic rules of the resolved form', () {
    test('mixed-mode rules apply', () {
      final json = _runtimeJson(spec, EnvironmentName.development);
      mutate(json, 'runtime.api.dataSourceOverrides', {'profile': 'mock'});
      expect(_errors(json), [
        ('runtime.api.dataSourceOverrides', IssueCode.mixedModeIdentity),
      ]);
    });

    test('demo must be mock without overrides', () {
      final json = _runtimeJson(spec, EnvironmentName.demo);
      mutate(json, 'runtime.api.dataSourceOverrides', {'cme': 'mock'});
      expect(_errors(json), [
        ('runtime.api.dataSourceOverrides', IssueCode.notAllowed),
      ]);
    });

    test('an unused base URL is an error in the resolved form', () {
      final json = _runtimeJson(spec, EnvironmentName.demo);
      mutate(json, 'runtime.api.baseUrl', 'https://api.example-platform.com');
      expect(_errors(json), [('runtime.api.baseUrl', IssueCode.notAllowed)]);
    });

    test('a navigation destination of a disabled feature', () {
      final json = _runtimeJson(spec, EnvironmentName.staging);
      mutate(json, 'runtime.features.sessions.enabled', false);
      expect(_errors(json), [
        ('runtime.navigation.items[1].destination', IssueCode.featureDisabled),
      ]);
    });

    test('organization-only feature enabled in event mode', () {
      final json = _runtimeJson(spec, EnvironmentName.staging);
      mutate(json, 'runtime.features.myEvents.enabled', true);
      expect(_errors(json), [
        ('runtime.features.myEvents.enabled', IssueCode.notAllowed),
      ]);
    });

    test('cme transcript enabled in event mode', () {
      final json = _runtimeJson(spec, EnvironmentName.staging);
      mutate(json, 'runtime.features.cme.options.showTranscript', true);
      expect(_errors(json), [
        ('runtime.features.cme.options.showTranscript', IssueCode.notAllowed),
      ]);
    });

    test('event mode without eventId', () {
      final json = _runtimeJson(spec, EnvironmentName.staging);
      mutate(json, 'client.eventId', remove);
      expect(_errors(json), [('client.eventId', IssueCode.required)]);
    });

    test('localization and workflow rules apply', () {
      final json = _runtimeJson(spec, EnvironmentName.staging);
      mutate(json, 'runtime.localization.defaultLocale', 'de');
      mutate(json, 'runtime.localization.supportedLocales', ['de', 'en']);
      mutate(json, 'runtime.workflows.registration', remove);
      final errors = _errors(json);
      expect(
        errors,
        contains(('runtime.workflows.registration', IssueCode.required)),
      );
      expect(
        errors,
        contains((
          'runtime.navigation.items[0].label',
          IssueCode.missingDefaultLocale,
        )),
      );
    });
  });
}
