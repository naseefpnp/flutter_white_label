import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';

import '../../support/router_configs.dart';

void main() {
  test('every fixed destination has exactly one route', () {
    expect(
      destinationRoutes.map((route) => route.destination),
      unorderedEquals(fixedNavigationDestinations),
    );
  });

  test('route paths are distinct', () {
    final patterns = destinationRoutes.map(AppPaths.patternOf).toList();
    expect(patterns.toSet(), hasLength(patterns.length));
  });

  test('features and mode restrictions come from client_config', () {
    for (final route in destinationRoutes) {
      expect(route.feature, featureForDestination[route.destination]);
      expect(
        route.organizationOnly,
        organizationOnlyDestinations.contains(route.destination),
      );
    }
  });

  test('unknown and workflow destinations have no route', () {
    expect(destinationRouteOf('workflow:anything'), isNull);
    expect(destinationRouteOf('nope'), isNull);
    expect(destinationRouteOf('home')?.segment, '/');
  });

  group('locationOf', () {
    final sessions = destinationRouteOf('sessions')!;
    final profile = destinationRouteOf('profile')!;

    test('event mode puts event destinations under the fixed event', () {
      final scope = AppScope.fromRuntimeConfig(eventConfig());
      final eventId = (scope as EventAppScope).eventId;
      expect(
        AppPaths.locationOf(sessions, scope),
        '/events/$eventId/sessions',
      );
      expect(AppPaths.locationOf(profile, scope), '/me');
    });

    test('organization mode never chooses an event', () {
      final scope = AppScope.fromRuntimeConfig(sandboxConfig());
      expect(
        AppPaths.locationOf(sessions, scope),
        '/select-event/sessions',
      );
      expect(AppPaths.locationOf(profile, scope), '/me');
    });
  });

  group('event-context locations (organization mode)', () {
    String at(String destination, String eventId) =>
        AppPaths.eventContextLocationOf(
          destinationRouteOf(destination)!,
          eventId,
        );

    test('home is the event home; event destinations are under it', () {
      expect(at('home', 'evt-42'), '/events/evt-42');
      expect(at('sessions', 'evt-42'), '/events/evt-42/sessions');
      expect(at('speakers', 'evt-42'), '/events/evt-42/speakers');
      expect(at('registration', 'evt-42'), '/events/evt-42/register');
      expect(at('community', 'evt-42'), '/events/evt-42/community');
    });

    test('app and account destinations leave the event', () {
      expect(at('profile', 'evt-42'), '/me');
      expect(at('notifications', 'evt-42'), '/me/notifications');
      expect(at('eventDirectory', 'evt-42'), '/events');
      expect(at('membership', 'evt-42'), '/membership');
    });

    test('the opaque ID is encoded as one path segment, not parsed', () {
      expect(at('home', 'a b/c'), '/events/a%20b%2Fc');
      expect(AppPaths.eventHomeOf('x?y'), '/events/x%3Fy');
    });

    test('only home and event destinations are event context', () {
      expect(
        destinationRoutes
            .where(AppPaths.isEventContext)
            .map((r) => r.destination),
        unorderedEquals([
          'home',
          'sessions',
          'speakers',
          'registration',
          'community',
        ]),
      );
    });
  });
}
