// Organization mode: the nested event context under /events/:eventId
// (Step 4 checkpoint 6).
import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/app_router.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/app/shell/organization_event_shell.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/blocking_support.dart';
import '../../support/router_configs.dart';

Future<GoRouter> _pump(
  WidgetTester tester,
  RuntimeConfig config, {
  String initialLocation = '/',
}) async {
  final router = buildAppRouter(
    config: config,
    scope: AppScope.fromRuntimeConfig(config),
    gate: testBlockingGate(),
    initialLocation: initialLocation,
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

/// The event scope seen by the current placeholder page, or null.
EventScope? _scopeOf(WidgetTester tester, String destination) =>
    EventScopeProvider.maybeOf(tester.element(_placeholder(destination)));

List<String> _tabLabels(WidgetTester tester) => [
  for (final tab in tester.widgetList<NavigationDestination>(
    find.byType(NavigationDestination),
  ))
    tab.label,
];

int _selectedTab(WidgetTester tester) =>
    tester.widget<NavigationBar>(find.byType(NavigationBar)).selectedIndex;

Future<void> _tapTab(WidgetTester tester, String label) async {
  await tester.tap(find.widgetWithText(NavigationDestination, label));
  await tester.pumpAndSettle();
}

Future<void> _exit(WidgetTester tester) async {
  await tester.tap(find.byTooltip(ExitEventButton.tooltip));
  await tester.pumpAndSettle();
}

RuntimeConfig _withFeatures(
  RuntimeConfig config,
  RuntimeFeatures Function(RuntimeFeatures) change,
) => withRuntime(config, features: change(config.runtime.features));

NavigationShell _tabs(List<NavigationItemConfig> items) =>
    NavigationShell(style: NavigationStyle.bottomTabs, items: items);

const _eventA = 'evt-A';
const _eventB = 'evt-B';

void main() {
  group('event shell from navigation.eventShell', () {
    testWidgets('entering an event shows its configured tabs', (tester) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA');

      expect(_location(router), '/events/$_eventA');
      expect(find.byType(OrganizationEventShell), findsOneWidget);
      expect(find.byType(OrganizationModeShell), findsNothing);
      expect(find.widgetWithText(AppBar, 'Dev Sandbox'), findsOneWidget);
      expect(_tabLabels(tester), [
        'Overview',
        'Agenda',
        'Speakers',
        'Register',
      ]);
      expect(_selectedTab(tester), 0);
      expect(_placeholder('home'), findsOneWidget);
      expect(_scopeOf(tester, 'home'), EventScope(_eventA));
    });

    testWidgets('tabs open destinations of the same event and follow the URL', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA');

      for (final (label, location, destination, index) in [
        ('Agenda', '/events/$_eventA/sessions', 'sessions', 1),
        ('Speakers', '/events/$_eventA/speakers', 'speakers', 2),
        ('Register', '/events/$_eventA/register', 'registration', 3),
        ('Overview', '/events/$_eventA', 'home', 0),
      ]) {
        await _tapTab(tester, label);
        expect(_location(router), location, reason: label);
        expect(_selectedTab(tester), index, reason: label);
        expect(_scopeOf(tester, destination), EventScope(_eventA));
      }

      // A direct URL selects its tab too.
      await _go(tester, router, '/events/$_eventA/speakers');
      expect(_selectedTab(tester), 2);
    });

    testWidgets('placeholder pages say the event is not loaded or verified', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA/sessions');
      expect(
        find.text(PlaceholderDestinationPage.eventNotice(_eventA)),
        findsOneWidget,
      );
    });

    testWidgets('moving from event A to event B shows nothing of A', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA/sessions');
      expect(_scopeOf(tester, 'sessions'), EventScope(_eventA));

      await _go(tester, router, '/events/$_eventB/sessions');
      expect(_scopeOf(tester, 'sessions'), EventScope(_eventB));
      expect(
        find.text(PlaceholderDestinationPage.eventNotice(_eventA)),
        findsNothing,
      );
      expect(
        find.text(PlaceholderDestinationPage.eventNotice(_eventB)),
        findsOneWidget,
      );

      // Tabs now open event B's pages, never a remembered page of A.
      for (final (label, location) in [
        ('Speakers', '/events/$_eventB/speakers'),
        ('Overview', '/events/$_eventB'),
        ('Agenda', '/events/$_eventB/sessions'),
      ]) {
        await _tapTab(tester, label);
        expect(_location(router), location, reason: label);
        expect(find.textContaining(_eventA), findsNothing, reason: label);
      }

      // go() replaces the stack: nothing of A can be popped back to.
      expect(router.canPop(), isFalse);
    });

    testWidgets('the shell can use the drawer style', (tester) async {
      final base = sandboxConfig();
      final config = withEventShell(
        base,
        NavigationShell(
          style: NavigationStyle.drawer,
          items: base.runtime.navigation.eventShell!.items,
        ),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');

      expect(find.byTooltip(ExitEventButton.tooltip), findsOneWidget);
      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(NavigationDrawerDestination, 'Agenda'),
      );
      await tester.pumpAndSettle();
      expect(_location(router), '/events/$_eventA/sessions');
    });
  });

  group('leaving the event', () {
    testWidgets('goes to the event directory when it is enabled', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA/speakers');

      await _exit(tester);
      expect(_location(router), '/events');
      expect(find.byType(OrganizationModeShell), findsOneWidget);
      expect(_placeholder('eventDirectory'), findsOneWidget);
      expect(_scopeOf(tester, 'eventDirectory'), isNull);
      expect(router.canPop(), isFalse);
    });

    testWidgets('goes home when the event directory is disabled', (
      tester,
    ) async {
      final config = _withFeatures(
        sandboxConfig(),
        (features) => features.copyWith(
          eventDirectory: features.eventDirectory.copyWith(enabled: false),
        ),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');

      await _exit(tester);
      expect(_location(router), '/');
      expect(_placeholder('home'), findsOneWidget);
      expect(_scopeOf(tester, 'home'), isNull);
    });

    testWidgets('standalone event pages can be left too', (tester) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA/community');
      await _exit(tester);
      expect(_location(router), '/events');
    });
  });

  group('event IDs', () {
    testWidgets('opaque IDs are accepted without format checks', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());

      for (final id in [
        '01JF3QA1B2C3D4E5F6G7H8J9KM',
        'lowercase-id',
        '42',
        'not a ULID or UUID',
      ]) {
        await _go(tester, router, '${AppPaths.eventHomeOf(id)}/sessions');
        expect(_placeholder('sessions'), findsOneWidget, reason: id);
        expect(_scopeOf(tester, 'sessions'), EventScope(id), reason: id);
      }
    });

    testWidgets('a missing or empty ID never opens an event', (tester) async {
      final router = await _pump(tester, sandboxConfig());

      await _go(tester, router, '/events//sessions');
      expect(_location(router), '/');
      expect(find.byType(OrganizationEventShell), findsNothing);

      // "/events" itself is the event directory, not an event.
      await _go(tester, router, '/events');
      expect(_placeholder('eventDirectory'), findsOneWidget);
      expect(find.byType(OrganizationEventShell), findsNothing);
    });

    testWidgets('unknown paths under an event go home', (tester) async {
      final router = await _pump(tester, sandboxConfig());
      for (final location in [
        '/events/$_eventA/nope',
        '/events/$_eventA/sessions/extra',
      ]) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
      }
    });
  });

  group('destinations', () {
    testWidgets('a disabled feature is left out and blocked by URL', (
      tester,
    ) async {
      final config = _withFeatures(
        sandboxConfig(),
        (features) => features.copyWith(
          speakers: const RuntimeToggleFeature(enabled: false),
        ),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');
      expect(_tabLabels(tester), ['Overview', 'Agenda', 'Register']);

      await _go(tester, router, '/events/$_eventA/speakers');
      expect(find.text(NotAvailablePage.message), findsOneWidget);
      expect(_placeholder('speakers'), findsNothing);
    });

    testWidgets('a disabled feature outside the shell is blocked by URL', (
      tester,
    ) async {
      final router = await _pump(tester, sandboxConfig());
      await _go(tester, router, '/events/$_eventA/community');
      expect(find.text(NotAvailablePage.message), findsOneWidget);
      expect(find.byType(StandaloneEventPage), findsOneWidget);
    });

    testWidgets('unknown, workflow and duplicate items are left out', (
      tester,
    ) async {
      final config = withEventShell(
        sandboxConfig(),
        _tabs([
          item('home', 'Overview'),
          item('workflow:custom', 'Custom'),
          item('somethingElse', 'Other'),
          item('sessions', 'Agenda'),
          item('sessions', 'Agenda again'),
        ]),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');
      expect(_tabLabels(tester), ['Overview', 'Agenda']);
    });

    testWidgets('event destinations that are not items are standalone', (
      tester,
    ) async {
      final config = withEventShell(
        sandboxConfig(),
        _tabs([item('home', 'Overview'), item('sessions', 'Agenda')]),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA/speakers');

      expect(find.byType(OrganizationEventShell), findsNothing);
      expect(find.byType(StandaloneEventPage), findsOneWidget);
      expect(find.byTooltip(ExitEventButton.tooltip), findsOneWidget);
      expect(_scopeOf(tester, 'speakers'), EventScope(_eventA));
    });

    testWidgets('an event home that is not an item is standalone', (
      tester,
    ) async {
      final config = withEventShell(
        sandboxConfig(),
        _tabs([item('sessions', 'Agenda'), item('speakers', 'Speakers')]),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');
      expect(find.byType(StandaloneEventPage), findsOneWidget);
      expect(_scopeOf(tester, 'home'), EventScope(_eventA));

      await _go(tester, router, '/events/$_eventA/speakers');
      expect(find.byType(OrganizationEventShell), findsOneWidget);
      expect(_selectedTab(tester), 1);
    });

    testWidgets('app and account items leave the event', (tester) async {
      final config = withEventShell(
        sandboxConfig(),
        _tabs([
          item('home', 'Overview'),
          item('sessions', 'Agenda'),
          item('notifications', 'Alerts'),
          item('profile', 'Me'),
        ]),
      );
      final router = await _pump(tester, config);
      await _go(tester, router, '/events/$_eventA');
      expect(_tabLabels(tester), ['Overview', 'Agenda', 'Alerts', 'Me']);

      await _tapTab(tester, 'Me');
      expect(_location(router), '/me');
      expect(find.byType(OrganizationModeShell), findsOneWidget);
      expect(_scopeOf(tester, 'profile'), isNull);

      await _go(tester, router, '/events/$_eventA');
      await _tapTab(tester, 'Alerts');
      expect(_location(router), '/me/notifications');
      expect(_scopeOf(tester, 'notifications'), isNull);
    });
  });

  group('without navigation.eventShell', () {
    testWidgets('event pages are standalone with an exit action', (
      tester,
    ) async {
      final config = withEventShell(sandboxConfig(), null);
      final router = await _pump(tester, config);

      await _go(tester, router, '/events/$_eventA');
      expect(find.byType(OrganizationEventShell), findsNothing);
      expect(find.byType(NavigationBar), findsNothing);
      expect(find.widgetWithText(AppBar, 'Event'), findsOneWidget);
      expect(_scopeOf(tester, 'home'), EventScope(_eventA));

      // Title from the top-level navigation label.
      await _go(tester, router, '/events/$_eventA/sessions');
      expect(find.widgetWithText(AppBar, 'Agenda'), findsOneWidget);
      expect(_scopeOf(tester, 'sessions'), EventScope(_eventA));

      await _exit(tester);
      expect(_location(router), '/events');
    });
  });

  group('no automatic event selection', () {
    testWidgets('organization navigation never opens an event', (tester) async {
      final router = await _pump(tester, sandboxConfig());
      final eventPath = RegExp(r'^/events/.');

      expect(_location(router), '/');
      expect(find.byType(EventScopeProvider), findsNothing);

      for (final label in [
        'Events',
        'My events',
        'Agenda',
        'Membership',
        'Notifications',
        'Profile',
        'Home',
      ]) {
        await tester.tap(find.byTooltip('Open navigation menu'));
        await tester.pumpAndSettle();
        await tester.tap(
          find.widgetWithText(NavigationDrawerDestination, label),
        );
        await tester.pumpAndSettle();
        expect(_location(router), isNot(matches(eventPath)), reason: label);
        expect(find.byType(EventScopeProvider), findsNothing, reason: label);
      }

      // "Select an event first" offers only the directory.
      await _go(tester, router, '/select-event/sessions');
      await tester.tap(find.text(SelectEventFirstPage.browseLabel));
      await tester.pumpAndSettle();
      expect(_location(router), '/events');
      expect(find.byType(EventScopeProvider), findsNothing);
    });
  });

  group('event mode is unchanged', () {
    testWidgets('pages of the fixed event get its scope', (tester) async {
      final config = eventConfig();
      final fixed = EventScope(config.client.eventId!);
      final router = await _pump(tester, config);

      expect(_scopeOf(tester, 'home'), fixed);
      await _go(tester, router, '/events/${fixed.eventId}/speakers');
      expect(_scopeOf(tester, 'speakers'), fixed);
      await _go(tester, router, '/events/${fixed.eventId}/sessions');
      expect(_scopeOf(tester, 'sessions'), fixed);
      await _go(tester, router, '/me');
      expect(_scopeOf(tester, 'profile'), isNull);
    });

    testWidgets('no other event can be opened', (tester) async {
      final config = eventConfig();
      final router = await _pump(tester, config);

      for (final location in [
        '/events/$_eventA',
        '/events/$_eventA/speakers',
        '/events/${config.client.eventId}',
        '/events//speakers',
      ]) {
        await _go(tester, router, location);
        expect(_location(router), '/', reason: location);
        expect(find.byType(OrganizationEventShell), findsNothing);
      }
    });
  });
}
