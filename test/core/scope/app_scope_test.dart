import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';

import '../../support/runtime_config_sources.dart';

/// [base] with `client` replaced, bypassing validation.
RuntimeConfig _withClient(RuntimeConfig base, ClientInfo client) =>
    base.copyWith(client: client);

void main() {
  test('organization mode: configured organization, no fixed event', () {
    final config = runtimeConfigOf(demoRuntimeConfigText());
    final scope = AppScope.fromRuntimeConfig(config);
    expect(scope, isA<OrganizationAppScope>());
    expect(scope.mode, AppMode.organization);
    expect(scope.organizationId, config.client.organizationId);
    expect(scope.organizationId, '01JF3Q8Z7Y6X5W4V3T2S1RDEV0');
  });

  test('event mode: configured organization and event', () {
    final config = runtimeConfigOf(eventRuntimeConfigText());
    final scope = AppScope.fromRuntimeConfig(config);
    expect(scope, isA<EventAppScope>());
    expect(scope.mode, AppMode.event);
    expect(scope.organizationId, '01JF3Q8Z7Y6X5W4V3T2S1R0QPN');
    expect((scope as EventAppScope).eventId, '01JF3QA1B2C3D4E5F6G7H8J9KM');
    expect(scope.eventId, config.client.eventId);
  });

  group('invalid combinations fail instead of being repaired', () {
    final organization = runtimeConfigOf(demoRuntimeConfigText());
    final event = runtimeConfigOf(eventRuntimeConfigText());

    test('event mode without an event ID', () {
      final config = _withClient(
        event,
        event.client.copyWith(eventId: null),
      );
      expect(
        () => AppScope.fromRuntimeConfig(config),
        throwsA(isA<StateError>()),
      );
    });

    test('organization mode with a fixed event ID', () {
      final config = _withClient(
        organization,
        organization.client.copyWith(eventId: '01JF3QA1B2C3D4E5F6G7H8J9KM'),
      );
      expect(
        () => AppScope.fromRuntimeConfig(config),
        throwsA(isA<StateError>()),
      );
    });

    test('empty identifiers', () {
      expect(
        () => AppScope.fromRuntimeConfig(
          _withClient(
            organization,
            organization.client.copyWith(organizationId: ''),
          ),
        ),
        throwsA(isA<StateError>()),
      );
      expect(
        () => AppScope.fromRuntimeConfig(
          _withClient(event, event.client.copyWith(eventId: '')),
        ),
        throwsA(isA<StateError>()),
      );
      expect(
        () => EventAppScope(organizationId: 'org', eventId: ''),
        throwsA(isA<StateError>()),
      );
      expect(
        () => OrganizationAppScope(organizationId: ''),
        throwsA(isA<StateError>()),
      );
    });
  });

  test('scopes are value objects', () {
    expect(
      EventAppScope(organizationId: 'o', eventId: 'e'),
      EventAppScope(organizationId: 'o', eventId: 'e'),
    );
    expect(
      EventAppScope(organizationId: 'o', eventId: 'e'),
      isNot(EventAppScope(organizationId: 'o', eventId: 'f')),
    );
    expect(
      OrganizationAppScope(organizationId: 'o'),
      OrganizationAppScope(organizationId: 'o'),
    );
  });
}
