import 'dart:convert';
import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

RuntimeConfig _resolve(Map<String, Object?> json, EnvironmentName env) =>
    successValue(resolveRuntimeConfig(validatedJson(json), env));

RuntimeConfig _resolveFixture(String name, EnvironmentName env) =>
    _resolve(fixture(name), env);

void main() {
  group('golden runtime configurations', () {
    for (final (name, envs) in [
      ('spec_example', EnvironmentName.values),
      ('minimal_event', [EnvironmentName.demo]),
      (
        'minimal_organization',
        [EnvironmentName.demo, EnvironmentName.production],
      ),
    ]) {
      for (final env in envs) {
        test('$name ${env.key}', () {
          final golden = File(
            'test/goldens/$name.${env.key}.runtime_config.json',
          ).readAsStringSync();
          expect(
            encodeRuntimeConfig(_resolveFixture('$name.json', env)),
            golden,
          );
        });
      }
    }
  });

  group('defaults', () {
    test('event mode: unlisted features are disabled with default options', () {
      final features = _resolveFixture(
        'minimal_event.json',
        EnvironmentName.demo,
      ).runtime.features;
      for (final key in FeatureKey.values) {
        expect(features.isEnabled(key), isFalse, reason: key.key);
      }
      expect(features.sessions.options.showTracks, isTrue);
      expect(features.sessions.options.personalSchedule, isTrue);
      expect(features.cme.options.showTranscript, isFalse);
      expect(features.notifications.options.inbox, isTrue);
      expect(features.eventDirectory.options.showPastEvents, isTrue);
    });

    test('organization mode: eventDirectory and myEvents default to on', () {
      final json = fixture('minimal_organization.json');
      mutate(json, 'runtime.features.eventDirectory', remove);
      mutate(json, 'runtime.features.myEvents', remove);
      final features = _resolve(json, EnvironmentName.demo).runtime.features;
      expect(features.eventDirectory.enabled, isTrue);
      expect(features.myEvents.enabled, isTrue);
      expect(features.community.enabled, isFalse);
    });

    test('explicit values take precedence over defaults', () {
      final json = fixture('minimal_organization.json');
      mutate(json, 'runtime.features.eventDirectory', {
        'enabled': false,
        'options': {'showPastEvents': false},
      });
      mutate(json, 'runtime.features.myEvents', {'enabled': false});
      mutate(json, 'runtime.navigation.items', [
        {
          'destination': 'home',
          'label': {'en-GB': 'Home'},
          'icon': 'home',
        },
      ]);
      mutate(json, 'runtime.features.sessions', {
        'enabled': true,
        'options': {'showTracks': false},
      });
      mutate(json, 'runtime.auth.allowAnonymousBrowsing', true);
      mutate(json, 'runtime.branding.shape', {'cornerRadius': 'none'});
      mutate(json, 'runtime.branding.typography', {'scale': 'large'});
      mutate(json, 'runtime.branding.logo.onPrimary', 'assets/branding/w.png');
      final runtime = _resolve(json, EnvironmentName.demo).runtime;
      expect(runtime.features.eventDirectory.enabled, isFalse);
      expect(runtime.features.eventDirectory.options.showPastEvents, isFalse);
      expect(runtime.features.myEvents.enabled, isFalse);
      expect(runtime.features.sessions.options.showTracks, isFalse);
      expect(runtime.features.sessions.options.personalSchedule, isTrue);
      expect(runtime.auth.allowAnonymousBrowsing, isTrue);
      expect(runtime.branding.shape.cornerRadius, CornerRadius.none);
      expect(runtime.branding.typography.scale, TypeScale.large);
      expect(runtime.branding.logo.onPrimary, 'assets/branding/w.png');
    });

    test('branding defaults; colors stay as declared (D7)', () {
      final branding = _resolveFixture(
        'minimal_event.json',
        EnvironmentName.demo,
      ).runtime.branding;
      expect(branding.logo.onPrimary, branding.logo.primary);
      expect(branding.typography.fontFamily, isNull);
      expect(branding.typography.fonts, isEmpty);
      expect(branding.typography.scale, Defaults.typeScale);
      expect(branding.shape.cornerRadius, Defaults.cornerRadius);
      expect(
        branding.colors.light,
        const ColorRoles(primary: '#0B3D91', onPrimary: '#FFFFFF'),
      );
      expect(branding.colors.dark, isNull);
    });

    test('auth and workflow defaults', () {
      final runtime = _resolveFixture(
        'minimal_event.json',
        EnvironmentName.demo,
      ).runtime;
      expect(runtime.auth.allowAnonymousBrowsing, isFalse);
      expect(runtime.auth.realmLabels, isNull);
      expect(runtime.workflows.custom, isEmpty);
      expect(runtime.workflows.registration, isNull);
    });
  });

  group('environment resolution', () {
    test('only the selected environment is included', () {
      for (final env in EnvironmentName.values) {
        final text = encodeRuntimeConfig(
          _resolveFixture('spec_example.json', env),
        );
        expect(jsonDecode(text), isNot(contains('build')));
        expect(text, isNot(contains('environments')));
        expect(text, isNot(contains('applicationId')));
        final urls = {
          EnvironmentName.development: 'api.dev.',
          EnvironmentName.staging: 'api.staging.',
          EnvironmentName.production: '//api.example-platform.com',
        };
        urls.forEach((other, url) {
          expect(text.contains(url), other == env, reason: '$env $url');
        });
      }
    });

    test('demo resolves to mock without base URL or overrides', () {
      final api = _resolveFixture(
        'spec_example.json',
        EnvironmentName.demo,
      ).runtime.api;
      expect(api.dataSource, DataSourceMode.mock);
      expect(api.baseUrl, isNull);
      expect(api.dataSourceOverrides, isEmpty);
    });

    test('an unused base URL is omitted (D11)', () {
      final json = fixture('spec_example.json');
      mutate(json, 'runtime.environments.development', {
        'dataSource': 'mock',
        'apiBaseUrl': 'https://api.dev.example-platform.com',
      });
      final api = _resolve(json, EnvironmentName.development).runtime.api;
      expect(api.baseUrl, isNull);
    });

    test('overrides are kept as declared, in ApiModule order', () {
      final json = fixture('spec_example.json');
      mutate(json, 'runtime.environments.development.dataSourceOverrides', {
        'files': 'api',
        'cme': 'mock',
        'community': 'mock',
      });
      final api = _resolve(json, EnvironmentName.development).runtime.api;
      expect(api.dataSourceOverrides.keys, [
        ApiModule.community,
        ApiModule.cme,
        ApiModule.files,
      ]);
      // A redundant `api` override is not removed (no silent changes).
      expect(api.dataSourceOverrides[ApiModule.files], DataSourceMode.api);
      expect(api.modeOf(ApiModule.cme), DataSourceMode.mock);
      expect(api.modeOf(ApiModule.events), DataSourceMode.api);
    });

    test('an undeclared environment fails without a value', () {
      final result = resolveRuntimeConfig(
        validatedFixture('minimal_event.json'),
        EnvironmentName.production,
      );
      expect(result, isA<ConfigParseFailure<RuntimeConfig>>());
      expect(errorsOf(result), [
        ('runtime.environments.production', IssueCode.environmentNotDeclared),
      ]);
    });

    test('resolution warnings are those of the selected environment', () {
      final validated = validatedFixture('spec_example.json');
      expect(
        warningsOf(
          resolveRuntimeConfig(validated, EnvironmentName.development),
        ),
        [('runtime.api.dataSourceOverrides', IssueCode.mixedModeGroupSplit)],
      );
      expect(
        resolveRuntimeConfig(validated, EnvironmentName.staging).issues,
        isEmpty,
      );
    });

    test('every resolved configuration passes runtime validation', () {
      for (final name in validFixtures) {
        final validated = validatedFixture(name);
        for (final env in EnvironmentName.values) {
          final result = resolveRuntimeConfig(validated, env);
          if (result case ConfigParseSuccess(:final value)) {
            expect(
              validateRuntimeConfig(value),
              isA<ConfigParseSuccess<RuntimeConfig>>(),
            );
            expect(
              parseRuntimeConfig(encodeRuntimeConfig(value)),
              isA<ConfigParseSuccess<RuntimeConfig>>(),
            );
          }
        }
      }
    });
  });

  group('determinism and immutability', () {
    test('identical inputs give byte-identical output', () {
      for (final env in EnvironmentName.values) {
        final a = encodeRuntimeConfig(
          _resolveFixture('spec_example.json', env),
        );
        final b = encodeRuntimeConfig(
          _resolveFixture('spec_example.json', env),
        );
        expect(a, b);
      }
    });

    test('override declaration order does not change the output', () {
      final first = fixture('spec_example.json');
      mutate(first, 'runtime.environments.development.dataSourceOverrides', {
        'cme': 'mock',
        'community': 'mock',
        'notifications': 'mock',
      });
      final second = fixture('spec_example.json');
      mutate(second, 'runtime.environments.development.dataSourceOverrides', {
        'notifications': 'mock',
        'community': 'mock',
        'cme': 'mock',
      });
      expect(
        encodeRuntimeConfig(_resolve(first, EnvironmentName.development)),
        encodeRuntimeConfig(_resolve(second, EnvironmentName.development)),
      );
    });

    test('free-form key order does not change the output (D2)', () {
      // realmLabels.global and nested workflow params, written in two key
      // orders; equal as JSON values.
      Map<String, Object?> variant({required bool reversed}) {
        Map<String, Object?> ordered(List<MapEntry<String, Object?>> e) =>
            Map.fromEntries(reversed ? e.reversed : e);
        final json = fixture('spec_example.json');
        mutate(
          json,
          'runtime.auth.realmLabels',
          ordered([
            MapEntry(
              'global',
              ordered([
                const MapEntry('en', 'Platform account'),
                const MapEntry('ar', 'حساب المنصة'),
              ]),
            ),
            MapEntry('organization', ordered([const MapEntry('en', 'Member')])),
          ]),
        );
        mutate(
          json,
          'runtime.workflows.dashboard.params',
          ordered([
            const MapEntry('showCountdown', true),
            const MapEntry('sections', ['hero', 'announcements']),
            MapEntry(
              'layout',
              ordered([
                const MapEntry('columns', 2),
                MapEntry('tiles', [
                  ordered([
                    const MapEntry('id', 'agenda'),
                    const MapEntry('size', 'large'),
                  ]),
                ]),
              ]),
            ),
          ]),
        );
        return json;
      }

      for (final env in EnvironmentName.values) {
        final a = encodeRuntimeConfig(_resolve(variant(reversed: false), env));
        final b = encodeRuntimeConfig(_resolve(variant(reversed: true), env));
        expect(a, b, reason: env.key);
        final decoded = jsonDecode(a) as Map<String, Object?>;
        final runtime = decoded['runtime']! as Map<String, Object?>;
        final global =
            ((runtime['auth']! as Map<String, Object?>)['realmLabels']!
                    as Map<String, Object?>)['global']!
                as Map<String, Object?>;
        expect(global.keys, ['ar', 'en']);
        final params =
            ((runtime['workflows']! as Map<String, Object?>)['dashboard']!
                    as Map<String, Object?>)['params']!
                as Map<String, Object?>;
        expect(params.keys, ['layout', 'sections', 'showCountdown']);
        final layout = params['layout']! as Map<String, Object?>;
        expect(layout.keys, ['columns', 'tiles']);
        // Arrays keep their order; nested objects inside them are sorted.
        expect(params['sections'], ['hero', 'announcements']);
        final tile = (layout['tiles']! as List<Object?>).single!;
        expect((tile as Map<String, Object?>).keys, ['id', 'size']);
      }
    });

    test('API module maps keep ApiModule order, not alphabetical order', () {
      final json = fixture('spec_example.json');
      mutate(json, 'runtime.environments.development.dataSourceOverrides', {
        'notifications': 'mock',
        'cme': 'mock',
        'community': 'mock',
      });
      final text = encodeRuntimeConfig(
        _resolve(json, EnvironmentName.development),
      );
      final api =
          ((jsonDecode(text) as Map<String, Object?>)['runtime']!
                  as Map<String, Object?>)['api']!
              as Map<String, Object?>;
      expect((api['dataSourceOverrides']! as Map<String, Object?>).keys, [
        'community',
        'cme',
        'notifications',
      ]);
      // Re-encoding a parsed file reproduces it byte for byte.
      expect(encodeRuntimeConfig(successValue(parseRuntimeConfig(text))), text);
    });

    test('resolution never modifies the validated configuration', () {
      final validated = validatedFixture('minimal_organization.json');
      final before = jsonEncode(validated.config.toJson());
      final copy = validatedFixture('minimal_organization.json');
      for (final env in EnvironmentName.values) {
        resolveRuntimeConfig(validated, env);
        resolveBuildTarget(validated, env);
      }
      expect(jsonEncode(validated.config.toJson()), before);
      expect(validated, copy);
    });

    test('model collections cannot be modified', () {
      final validated = validatedFixture('minimal_event.json');
      expect(
        () => validated.config.runtime.navigation.items.clear(),
        throwsUnsupportedError,
      );
      expect(validated.warnings.clear, throwsUnsupportedError);
      final resolved = _resolveFixture(
        'minimal_event.json',
        EnvironmentName.demo,
      );
      expect(
        () => resolved.runtime.api.dataSourceOverrides[ApiModule.files] =
            DataSourceMode.api,
        throwsUnsupportedError,
      );
    });
  });
}
