import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/app_router.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/router/route_guards.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/blocking_support.dart';
import '../../support/router_configs.dart';

Future<GoRouter> _pump(
  WidgetTester tester,
  RuntimeConfig config, {
  String initialLocation = '/',
  AuthGuard authGuard = const NoAuthGuard(),
}) async {
  final router = buildAppRouter(
    config: config,
    scope: AppScope.fromRuntimeConfig(config),
    gate: testBlockingGate(),
    initialLocation: initialLocation,
    authGuard: authGuard,
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return router;
}

String _location(GoRouter router) =>
    router.routerDelegate.currentConfiguration.uri.toString();

Future<void> _go(WidgetTester tester, GoRouter router, String location) async {
  router.go(location);
  await tester.pumpAndSettle();
}

Finder _placeholder(String destination) => find.byWidgetPredicate(
  (widget) =>
      widget is PlaceholderDestinationPage && widget.destination == destination,
);

Future<void> _openDrawer(WidgetTester tester) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
}

List<String> _drawerLabels(WidgetTester tester) => [
  for (final destination in tester.widgetList<NavigationDrawerDestination>(
    find.byType(NavigationDrawerDestination),
  ))
    (destination.label as Text).data!,
];

final class _RecordingAuthGuard implements AuthGuard {
  final seen = <String>[];

  @override
  String? redirect(Uri location) {
    seen.add(location.path);
    return location.path == '/me' ? '/' : null;
  }
}

/// English framework strings for any locale, so a test can run with a
/// locale Flutter's default localizations do not support.
final class _AnyLocaleDelegate<T> extends LocalizationsDelegate<T> {
  const _AnyLocaleDelegate(this._load);

  final Future<T> Function(Locale) _load;

  @override
  bool isSupported(Locale locale) => true;

  @override
  Future<T> load(Locale locale) => _load(locale);

  @override
  bool shouldReload(_AnyLocaleDelegate<T> old) => false;
}

void main() {
  group('organization mode (development sample)', () {
    testWidgets('shows the organization shell with configured items', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());

      expect(_location(router), '/');
      expect(find.byType(OrganizationModeShell), findsOneWidget);
      expect(find.byType(EventModeShell), findsNothing);
      expect(find.widgetWithText(AppBar, 'Dev Sandbox'), findsOneWidget);
      expect(_placeholder('home'), findsOneWidget);

      await _openDrawer(tester);
      expect(_drawerLabels(tester), [
        'Home',
        'Events',
        'My events',
        'Agenda',
        'Membership',
        'Notifications',
        'Profile',
      ]);
      expect(find.byType(NavigationBar), findsNothing);
    });

    testWidgets('drawer items open their destinations', (tester) async {
      final router = await _pump(tester, sandboxConfig());

      for (final (label, location, destination) in [
        ('Events', '/events', 'eventDirectory'),
        ('My events', '/me/events', 'myEvents'),
        ('Membership', '/membership', 'membership'),
        ('Notifications', '/me/notifications', 'notifications'),
        ('Profile', '/me', 'profile'),
        ('Home', '/', 'home'),
      ]) {
        await _openDrawer(tester);
        await tester.tap(
          find.widgetWithText(NavigationDrawerDestination, label),
        );
        await tester.pumpAndSettle();
        expect(_location(router), location, reason: label);
        expect(_placeholder(destination), findsOneWidget, reason: label);
      }
    });

    testWidgets('an event destination asks for an event first', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());

      await _openDrawer(tester);
      await tester.tap(
        find.widgetWithText(NavigationDrawerDestination, 'Agenda'),
      );
      await tester.pumpAndSettle();

      expect(_location(router), '/select-event/sessions');
      expect(find.text(SelectEventFirstPage.message), findsOneWidget);
      expect(_placeholder('sessions'), findsNothing);

      await tester.tap(find.text('Browse events'));
      await tester.pumpAndSettle();
      expect(_location(router), '/events');
      expect(_placeholder('eventDirectory'), findsOneWidget);
    });

    testWidgets('event destinations outside navigation also need an event', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());

      await _go(tester, router, '/select-event/speakers');
      expect(find.text(SelectEventFirstPage.message), findsOneWidget);

      // Disabled feature: not available rather than "select an event".
      await _go(tester, router, '/select-event/community');
      expect(find.text(NotAvailablePage.message), findsOneWidget);

      for (final location in ['/select-event/profile', '/select-event/x']) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
      }
    });

    testWidgets('direct URLs to disabled features show "not available"', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());

      for (final location in ['/me/cme', '/me/certificates']) {
        await _go(tester, router, location);
        expect(_location(router), location);
        expect(find.text(NotAvailablePage.message), findsOneWidget);
      }
    });

    testWidgets('enabled destinations outside navigation stay reachable', (
      tester,
    ) async {
      final config = withRuntime(
        sandboxConfig(),
        items: [item('home', 'Home'), item('profile', 'Profile')],
      );
      final router = await _pump(tester, config);

      await _go(tester, router, '/membership');
      expect(_placeholder('membership'), findsOneWidget);
    });

    testWidgets('unknown paths go home', (tester) async {
      final router = await _pump(tester, sandboxConfig());

      for (final location in ['/nope', '/me/unknown', '/events/a/b/c']) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
      }
    });

    testWidgets('a disabled destination is left out of navigation', (
      tester,
    ) async {
      final base = sandboxConfig();
      final config = withRuntime(
        base,
        features: base.runtime.features.copyWith(
          membership: const RuntimeToggleFeature(enabled: false),
        ),
      );
      final router = await _pump(tester, config);

      await _openDrawer(tester);
      expect(_drawerLabels(tester), isNot(contains('Membership')));
      expect(_drawerLabels(tester), hasLength(6));

      await _go(tester, router, '/membership');
      expect(find.text(NotAvailablePage.message), findsOneWidget);
    });

    testWidgets('unknown and duplicate destinations are left out', (
      tester,
    ) async {
      final config = withRuntime(
        sandboxConfig(),
        items: [
          item('home', 'Home'),
          item('workflow:custom', 'Custom'),
          item('somethingElse', 'Other'),
          item('profile', 'Profile'),
          item('profile', 'Profile again'),
        ],
      );
      await _pump(tester, config);

      await _openDrawer(tester);
      expect(_drawerLabels(tester), ['Home', 'Profile']);
    });

    testWidgets('without event directory there is no browse button', (
      tester,
    ) async {
      final base = sandboxConfig();
      final config = withRuntime(
        base,
        features: base.runtime.features.copyWith(
          eventDirectory: base.runtime.features.eventDirectory.copyWith(
            enabled: false,
          ),
        ),
      );
      final router = await _pump(tester, config);

      await _go(tester, router, '/select-event/sessions');
      expect(find.text(SelectEventFirstPage.message), findsOneWidget);
      expect(find.text('Browse events'), findsNothing);
    });

    testWidgets('the auth guard is consulted for every navigation', (
      tester,
    ) async {
      final guard = _RecordingAuthGuard();
      final router = await _pump(tester, sandboxConfig(), authGuard: guard);

      await _go(tester, router, '/membership');
      expect(_location(router), '/membership');
      await _go(tester, router, '/me');
      expect(_location(router), '/');
      expect(guard.seen, containsAll(['/', '/membership', '/me']));
    });

    testWidgets('builds at a deep-linked initial location', (tester) async {
      final router = await _pump(
        tester,
        sandboxConfig(),
        initialLocation: '/me/notifications',
      );
      expect(_location(router), '/me/notifications');
      expect(_placeholder('notifications'), findsOneWidget);
    });
  });

  group('event mode', () {
    testWidgets('shows the event shell with configured tabs', (tester) async {
      final config = eventConfig();
      final router = await _pump(tester, config);

      expect(find.byType(EventModeShell), findsOneWidget);
      expect(find.byType(OrganizationModeShell), findsNothing);
      expect(
        find.widgetWithText(AppBar, config.client.displayName),
        findsOneWidget,
      );
      final tabs = tester.widgetList<NavigationDestination>(
        find.byType(NavigationDestination),
      );
      expect(tabs.map((tab) => tab.label), ['Home', 'Speakers', 'Me']);

      await tester.tap(find.widgetWithText(NavigationDestination, 'Speakers'));
      await tester.pumpAndSettle();
      expect(
        _location(router),
        '/events/${config.client.eventId}/speakers',
      );
      expect(_placeholder('speakers'), findsOneWidget);

      await tester.tap(find.widgetWithText(NavigationDestination, 'Me'));
      await tester.pumpAndSettle();
      expect(_location(router), '/me');
    });

    testWidgets('the fixed event is the only valid event', (tester) async {
      final config = eventConfig();
      final fixed = config.client.eventId!;
      final router = await _pump(tester, config);

      await _go(tester, router, '/events/$fixed/sessions');
      expect(_location(router), '/events/$fixed/sessions');
      expect(_placeholder('sessions'), findsOneWidget);

      for (final location in [
        '/events/01JF3Q8Z7Y6X5W4V3T2S1RDEV0/sessions',
        '/events/other/speakers',
        '/events/$fixed',
      ]) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
      }
    });

    testWidgets('organization-only routes and select-event redirect home', (
      tester,
    ) async {
      final router = await _pump(tester, eventConfig());

      for (final location in [
        '/events',
        '/me/events',
        '/select-event/sessions',
      ]) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
      }
    });

    testWidgets('disabled event features show "not available"', (
      tester,
    ) async {
      final config = eventConfig();
      final router = await _pump(tester, config);

      await _go(tester, router, '/events/${config.client.eventId}/register');
      expect(find.text(NotAvailablePage.message), findsOneWidget);
    });

    testWidgets('organization-only items are left out of navigation', (
      tester,
    ) async {
      await _pump(
        tester,
        eventConfig(
          items: [
            item('home', 'Home'),
            item('eventDirectory', 'Events'),
            item('myEvents', 'Mine'),
            item('profile', 'Me'),
          ],
        ),
      );
      final tabs = tester.widgetList<NavigationDestination>(
        find.byType(NavigationDestination),
      );
      expect(tabs.map((tab) => tab.label), ['Home', 'Me']);
    });

    testWidgets('a single tab item shows a single page', (tester) async {
      await _pump(tester, eventConfig(items: [item('home', 'Home')]));
      expect(find.byType(NavigationBar), findsNothing);
      expect(_placeholder('home'), findsOneWidget);
    });
  });

  testWidgets('labels use the exact locale, then the default locale', (
    tester,
  ) async {
    final config = eventConfig(
      items: [
        NavigationItemConfig(
          destination: 'home',
          label: const {'en': 'Home', 'fr': 'Accueil'},
          icon: 'home',
        ),
        item('profile', 'Me'),
      ],
    );
    final router = buildAppRouter(
      config: config,
      scope: AppScope.fromRuntimeConfig(config),
      gate: testBlockingGate(),
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(
      MaterialApp.router(
        routerConfig: router,
        builder: (context, child) => Localizations.override(
          context: context,
          locale: const Locale('fr'),
          delegates: const [
            _AnyLocaleDelegate<MaterialLocalizations>(
              DefaultMaterialLocalizations.load,
            ),
          ],
          child: child,
        ),
      ),
    );
    await tester.pumpAndSettle();
    final tabs = tester.widgetList<NavigationDestination>(
      find.byType(NavigationDestination),
    );
    expect(tabs.map((tab) => tab.label), ['Accueil', 'Me']);
  });
}
