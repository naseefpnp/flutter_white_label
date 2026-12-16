import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

/// The spec example with nested maps and lists in workflow parameters.
Map<String, Object?> _withNestedParams() {
  final json = fixture('spec_example.json');
  mutate(json, 'runtime.workflows.dashboard.params', {
    'showCountdown': true,
    'sections': ['hero', 'announcements'],
    'layout': {
      'columns': 2,
      'tiles': [
        {
          'id': 'agenda',
          'tags': <Object?>['a'],
        },
      ],
    },
  });
  return json;
}

Map<String, Object?> _params(ValidatedClientConfig validated) =>
    validated.config.runtime.workflows.dashboard.params;

final Matcher _throwsUnsupported = throwsA(isA<UnsupportedError>());

void main() {
  group('the validated configuration is independent of the input (D1)', () {
    test('mutating the original input after parsing changes nothing', () {
      final json = _withNestedParams();
      final validated = validatedJson(json);
      final snapshot = jsonEncode(validated.config.toJson());

      final params =
          ((json['runtime']! as Map<String, Object?>)['workflows']!
                  as Map<String, Object?>)['dashboard']!
              as Map<String, Object?>;
      (params['params']! as Map<String, Object?>)['apiKey'] = 'secret';
      mutate(json, 'runtime.workflows.dashboard.params.sections[0]', 'x');
      mutate(json, 'runtime.workflows.dashboard.params.layout.columns', 9);
      mutate(json, 'runtime.navigation.items[0].label.en', 'Changed');
      mutate(json, 'runtime.localization.supportedLocales', ['ar']);
      mutate(json, 'runtime.auth.realms', <Object?>[]);

      expect(jsonEncode(validated.config.toJson()), snapshot);
      expect(validated, validatedJson(_withNestedParams()));
    });

    test('nested maps cannot be modified through the configuration', () {
      final validated = validatedJson(_withNestedParams());
      final layout = _params(validated)['layout']! as Map<String, Object?>;
      final tile =
          (layout['tiles']! as List<Object?>).single! as Map<String, Object?>;
      expect(() => layout['columns'] = 3, _throwsUnsupported);
      expect(() => layout.remove('columns'), _throwsUnsupported);
      expect(() => tile['id'] = 'other', _throwsUnsupported);
      expect(layout['columns'], 2);
    });

    test('nested lists cannot be modified through the configuration', () {
      final validated = validatedJson(_withNestedParams());
      final params = _params(validated);
      final sections = params['sections']! as List<Object?>;
      final tags =
          (((params['layout']! as Map<String, Object?>)['tiles']!
                          as List<Object?>)
                      .single!
                  as Map<String, Object?>)['tags']!
              as List<Object?>;
      expect(
        () => sections.add('http://insecure.example.com'),
        _throwsUnsupported,
      );
      expect(() => sections[0] = 'x', _throwsUnsupported);
      expect(() => tags.add('b'), _throwsUnsupported);
      expect(sections, ['hero', 'announcements']);
    });

    test('typed collections of the configuration are unmodifiable', () {
      final config = validatedJson(_withNestedParams()).config;
      final runtime = config.runtime;
      expect(
        () => runtime.workflows.dashboard.params['x'] = 1,
        _throwsUnsupported,
      );
      expect(() => runtime.navigation.items.removeLast(), _throwsUnsupported);
      expect(
        () => runtime.navigation.items.first.label['en'] = 'x',
        _throwsUnsupported,
      );
      expect(
        () => runtime.localization.supportedLocales.add('fr'),
        _throwsUnsupported,
      );
      expect(() => runtime.auth.realms.clear(), _throwsUnsupported);
    });

    test('the resolved configuration is unaffected by input mutation', () {
      final json = _withNestedParams();
      final validated = validatedJson(json);
      mutate(json, 'runtime.workflows.dashboard.params.sections', [
        'http://insecure.example.com',
      ]);
      mutate(json, 'runtime.workflows.dashboard.params.layout', remove);

      for (final env in EnvironmentName.values) {
        final resolved = successValue(resolveRuntimeConfig(validated, env));
        final fresh = successValue(
          resolveRuntimeConfig(validatedJson(_withNestedParams()), env),
        );
        expect(resolved, fresh);
        expect(encodeRuntimeConfig(resolved), encodeRuntimeConfig(fresh));
        final params = resolved.runtime.workflows.dashboard.params;
        expect(params['sections'], ['hero', 'announcements']);
        expect(
          () => (params['sections']! as List<Object?>).add('x'),
          _throwsUnsupported,
        );
        expect(
          () => (params['layout']! as Map<String, Object?>)['columns'] = 1,
          _throwsUnsupported,
        );
      }
    });

    test('validate() does not retain the caller\'s nested collections', () {
      final sections = <Object?>['hero'];
      final original = validatedJson(fixture('spec_example.json')).config;
      final config = original.copyWith(
        runtime: original.runtime.copyWith(
          workflows: original.runtime.workflows.copyWith(
            dashboard: WorkflowSelection(
              id: 'dashboard.event_standard',
              params: {'sections': sections},
            ),
          ),
        ),
      );
      final validated = successValue(ValidatedClientConfig.validate(config));
      expect(validated.config, config);

      sections.add('http://insecure.example.com');
      expect(_params(validated)['sections'], ['hero']);
      expect(
        () => (_params(validated)['sections']! as List<Object?>).add('x'),
        _throwsUnsupported,
      );
    });

    test('parsed runtime configurations are independent of the input', () {
      final resolved = successValue(
        resolveRuntimeConfig(
          validatedJson(_withNestedParams()),
          EnvironmentName.production,
        ),
      );
      final json =
          jsonDecode(encodeRuntimeConfig(resolved)) as Map<String, Object?>;
      final parsed = successValue(parseRuntimeConfigJson(json));
      mutate(json, 'runtime.workflows.dashboard.params.sections[0]', 'x');
      mutate(json, 'runtime.api.baseUrl', 'https://other.example.com');
      expect(parsed, resolved);
      expect(
        () =>
            (parsed.runtime.workflows.dashboard.params['sections']!
                    as List<Object?>)
                .add('x'),
        _throwsUnsupported,
      );
    });
  });

  test('a map without String keys gets a clear error message', () {
    final json = fixture('minimal_organization.json');
    mutate(json, 'runtime.auth.realmLabels.global', <dynamic, dynamic>{
      'en-GB': 'Platform account',
    });
    final result = parseClientConfigJson(json);
    expect(errorsOf(result), [('runtime.auth.realmLabels.global', 'type')]);
    final message = result.errors.single.message;
    expect(message, contains('without String keys'));
    expect(message, contains('Map<String, Object?>'));
    expect(message, isNot(contains('found an object')));
  });
}
