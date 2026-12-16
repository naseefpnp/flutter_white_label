import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/app/router/route_guards.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';

import '../../support/router_configs.dart';

RouteGuards _guards(RuntimeConfig config) => RouteGuards(
  features: config.runtime.features,
  scope: AppScope.fromRuntimeConfig(config),
);

DestinationRoute _route(String destination) => destinationRouteOf(destination)!;

void main() {
  test('NoAuthGuard allows every location', () {
    const guard = NoAuthGuard();
    expect(guard.redirect(Uri.parse('/')), isNull);
    expect(guard.redirect(Uri.parse('/me/certificates')), isNull);
    expect(_guards(sandboxConfig()).authGuard, isA<NoAuthGuard>());
  });

  group('organization mode', () {
    final guards = _guards(sandboxConfig());

    test('feature access follows features', () {
      expect(guards.accessOf(_route('sessions')), DestinationAccess.allowed);
      expect(guards.accessOf(_route('home')), DestinationAccess.allowed);
      expect(guards.accessOf(_route('profile')), DestinationAccess.allowed);
      expect(
        guards.accessOf(_route('cme')),
        DestinationAccess.featureDisabled,
      );
    });

    test('organization-only destinations are allowed', () {
      expect(guards.modeRedirect(_route('eventDirectory')), isNull);
      expect(guards.modeRedirect(_route('myEvents')), isNull);
    });

    test('the event in the route is accepted as an opaque ID', () {
      for (final id in [
        '01JF3QA1B2C3D4E5F6G7H8J9KM',
        'evt-42',
        'lowercase',
        'not a ULID',
      ]) {
        expect(guards.eventRedirect(id, isEventHome: false), isNull);
        expect(guards.eventRedirect(id, isEventHome: true), isNull);
      }
    });

    test('a missing or empty event ID redirects home', () {
      for (final isEventHome in [false, true]) {
        expect(guards.eventRedirect(null, isEventHome: isEventHome), '/');
        expect(guards.eventRedirect('', isEventHome: isEventHome), '/');
      }
    });

    test('select-event is valid only for event destinations', () {
      expect(guards.selectEventRedirect('sessions'), isNull);
      expect(guards.selectEventRedirect('speakers'), isNull);
      expect(guards.selectEventRedirect('profile'), '/');
      expect(guards.selectEventRedirect('unknown'), '/');
      expect(guards.selectEventRedirect(null), '/');
    });
  });

  group('event mode', () {
    final config = eventConfig();
    final guards = _guards(config);
    final fixed = config.client.eventId!;

    test('organization-only destinations redirect home', () {
      expect(guards.modeRedirect(_route('eventDirectory')), '/');
      expect(guards.modeRedirect(_route('myEvents')), '/');
      expect(guards.modeRedirect(_route('profile')), isNull);
    });

    test('only the fixed event ID is accepted', () {
      expect(guards.eventRedirect(fixed, isEventHome: false), isNull);
      expect(guards.eventRedirect('other', isEventHome: false), '/');
      expect(guards.eventRedirect(null, isEventHome: false), '/');
      expect(guards.eventRedirect('', isEventHome: false), '/');
    });

    test("the fixed event's home is / itself", () {
      expect(guards.eventRedirect(fixed, isEventHome: true), '/');
    });

    test('select-event does not exist', () {
      expect(guards.selectEventRedirect('sessions'), '/');
    });
  });
}
