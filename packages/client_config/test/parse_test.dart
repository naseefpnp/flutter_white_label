import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';

ClientConfig _parse(String name) {
  final result = parseClientConfig(fixtureSource(name));
  return switch (result) {
    ConfigParseSuccess(:final value) => value,
    ConfigParseFailure(:final issues) => fail('$name: $issues'),
  };
}

void main() {
  test('invalid JSON is reported at the root', () {
    final result = parseClientConfig('{"schemaVersion": ');
    expect(result, isA<ConfigParseFailure<ClientConfig>>());
    expect(result.issues.single.code, IssueCode.invalidJson);
    expect(result.issues.single.path, '');
  });

  test('structural errors produce a failure listing every issue', () {
    final json = fixture('minimal_event.json');
    mutate(json, 'client.mode', 'app');
    mutate(json, 'runtime.links.termsUrl', remove);
    final result = parseClientConfigJson(json);
    expect(result, isA<ConfigParseFailure<ClientConfig>>());
    expect(result.errors, hasLength(2));
  });

  test('warnings do not fail parsing', () {
    final json = fixture('minimal_event.json');
    mutate(json, 'build.android.applicationId', 'com.acme.My_App');
    final result = parseClientConfigJson(json);
    expect(result, isA<ConfigParseSuccess<ClientConfig>>());
    expect(result.warnings.single.code, IssueCode.notRecommended);
    expect(result.errors, isEmpty);
  });

  test('issues lists are unmodifiable', () {
    final result = parseClientConfig('[');
    expect(
      () => result.issues.add(result.issues.first),
      throwsUnsupportedError,
    );
  });

  group('models', () {
    test('spec example maps to typed values', () {
      final config = _parse('spec_example.json');
      expect(config.schemaVersion, '1.0');
      expect(config.client.mode, AppMode.event);
      expect(config.client.eventId, '01JF3QA1B2C3D4E5F6G7H8J9KM');
      expect(config.build.version.buildNumber, 12);
      final development = config.runtime.environments.development!;
      expect(development.dataSource, DataSourceMode.api);
      expect(development.dataSourceOverrides, {
        ApiModule.community: DataSourceMode.mock,
        ApiModule.cme: DataSourceMode.mock,
      });
      expect(config.runtime.branding.colors.dark, isNull);
      expect(config.runtime.branding.typography!.scale, TypeScale.standard);
      expect(config.runtime.branding.shape!.cornerRadius, CornerRadius.medium);
      expect(config.runtime.features!.sessions!.options!.showTracks, isTrue);
      expect(config.runtime.navigation.style, NavigationStyle.bottomTabs);
      expect(config.runtime.navigation.items[1].label, {'en': 'Agenda'});
      expect(config.runtime.workflows.dashboard.params['sections'], [
        'hero',
        'announcements',
        'nextSessions',
        'quickLinks',
      ]);
      expect(config.runtime.workflows.custom, isEmpty);
    });

    test('organization fixture maps to typed values', () {
      final config = _parse('minimal_organization.json');
      expect(config.client.mode, AppMode.organization);
      expect(config.client.eventId, isNull);
      expect(config.build.demo!.iconBadge, isFalse);
      expect(config.runtime.auth.realms, [Realm.global, Realm.organization]);
      expect(config.runtime.navigation.eventShell!.items, hasLength(2));
      expect(
        config.runtime.features!.eventDirectory!.options!.showPastEvents,
        isFalse,
      );
      expect(config.runtime.branding.colors.dark!.surface, '#121212');
    });

    test('models are value types', () {
      expect(_parse('spec_example.json'), _parse('spec_example.json'));
      expect(
        _parse('spec_example.json').hashCode,
        _parse('spec_example.json').hashCode,
      );
    });

    for (final name in validFixtures) {
      test('$name round-trips through toJson and still validates', () {
        final config = _parse(name);
        final encoded = jsonEncode(config.toJson());
        final reparsed = parseClientConfig(encoded);
        expect(
          reparsed,
          isA<ConfigParseSuccess<ClientConfig>>(),
          reason: '${reparsed.issues}',
        );
        expect((reparsed as ConfigParseSuccess<ClientConfig>).value, config);
        expect(reparsed.issues, isEmpty);
      });
    }
  });

  test('parsing is deterministic for identical input', () {
    for (final name in validFixtures) {
      final a = parseClientConfig(fixtureSource(name));
      final b = parseClientConfig(fixtureSource(name));
      expect(
        (a as ConfigParseSuccess<ClientConfig>).value,
        (b as ConfigParseSuccess<ClientConfig>).value,
      );
      expect(jsonEncode(a.value.toJson()), jsonEncode(b.value.toJson()));
    }
  });
}
