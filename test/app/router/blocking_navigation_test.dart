// Blocking states in the router: they override every route, and normal
// navigation (with all its guards) returns afterwards (Step 4 checkpoint 7).
import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/router/app_router.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/shell/blocking_screens.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/app/shell/organization_event_shell.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/blocking_support.dart';
import '../../support/router_configs.dart';

final class _Harness {
  _Harness(this.tester, this.cubit, this.router);

  final WidgetTester tester;
  final BlockingCubit cubit;
  final GoRouter router;

  String get location =>
      router.routerDelegate.currentConfiguration.uri.toString();

  Future<void> go(String location) async {
    router.go(location);
    await tester.pumpAndSettle();
  }

  Future<void> block(BlockingState state) async {
    cubit.block(state);
    await tester.pumpAndSettle();
  }

  Future<void> clear() async {
    cubit.clear();
    await tester.pumpAndSettle();
  }
}

Future<_Harness> _pump(
  WidgetTester tester,
  RuntimeConfig config, {
  String initialLocation = '/',
}) async {
  final cubit = BlockingCubit();
  addTearDown(cubit.close);
  final router = buildAppRouter(
    config: config,
    scope: AppScope.fromRuntimeConfig(config),
    gate: testBlockingGate(cubit),
    initialLocation: initialLocation,
  );
  addTearDown(router.dispose);
  await tester.pumpWidget(MaterialApp.router(routerConfig: router));
  await tester.pumpAndSettle();
  return _Harness(tester, cubit, router);
}

Finder _placeholder(String destination) => find.byWidgetPredicate(
  (widget) =>
      widget is PlaceholderDestinationPage && widget.destination == destination,
);

const _states = <BlockingState>[
  AppDisabled(message: 'Disabled by the operator.'),
  UpdateRequired(storeUrl: 'https://apps.apple.com/app/id0000000000'),
  Maintenance(message: 'Back soon.'),
];

/// The title shown for [state].
String _titleOf(BlockingState state) => switch (state) {
  AppDisabled() => AppDisabledScreen.title,
  UpdateRequired() => UpdateRequiredScreen.title,
  Maintenance() => MaintenanceScreen.title,
  NoBlocking() => throw ArgumentError(state),
};

void _expectBlocked(_Harness h, BlockingState state, {String? reason}) {
  expect(h.location, '/blocked', reason: reason);
  expect(find.text(_titleOf(state)), findsOneWidget, reason: reason);
  expect(find.byType(OrganizationModeShell), findsNothing, reason: reason);
  expect(find.byType(EventModeShell), findsNothing, reason: reason);
  expect(find.byType(OrganizationEventShell), findsNothing, reason: reason);
  expect(find.byType(PlaceholderDestinationPage), findsNothing);
}

void main() {
  testWidgets('not blocked: /blocked is not reachable', (tester) async {
    final h = await _pump(tester, sandboxConfig());
    await h.go('/blocked');
    expect(h.location, '/');
    expect(_placeholder('home'), findsOneWidget);
  });

  for (final state in _states) {
    testWidgets('$state overrides every organization route', (tester) async {
      final h = await _pump(tester, sandboxConfig());
      await h.block(state);
      _expectBlocked(h, state);

      for (final location in [
        '/',
        '/events',
        '/me',
        '/me/events',
        '/me/notifications',
        '/membership',
        '/select-event/sessions',
        '/events/evt-1',
        '/events/evt-1/sessions',
        '/events/evt-1/community',
        '/me/cme',
        '/does/not/exist',
        '/events//sessions',
      ]) {
        await h.go(location);
        _expectBlocked(h, state, reason: location);
      }
      expect(tester.takeException(), isNull);
      expect(h.router.canPop(), isFalse);
    });

    testWidgets('$state overrides every event-mode route', (tester) async {
      final config = eventConfig();
      final fixed = config.client.eventId!;
      final h = await _pump(tester, config);
      await h.block(state);

      for (final location in [
        '/',
        '/me',
        '/events/$fixed/speakers',
        '/events/$fixed/register',
        '/events/other/speakers',
        '/events',
      ]) {
        await h.go(location);
        _expectBlocked(h, state, reason: location);
      }
      expect(tester.takeException(), isNull);
    });
  }

  testWidgets('a deep link opened while blocked shows the block', (
    tester,
  ) async {
    final cubit = BlockingCubit()..block(const Maintenance());
    addTearDown(cubit.close);
    final config = sandboxConfig();
    final router = buildAppRouter(
      config: config,
      scope: AppScope.fromRuntimeConfig(config),
      gate: testBlockingGate(cubit),
      initialLocation: '/events/evt-9/speakers',
    );
    addTearDown(router.dispose);
    await tester.pumpWidget(MaterialApp.router(routerConfig: router));
    await tester.pumpAndSettle();
    final h = _Harness(tester, cubit, router);
    _expectBlocked(h, const Maintenance());

    // Released: the deep link opens, as chosen by the user.
    await h.clear();
    expect(h.location, '/events/evt-9/speakers');
    expect(find.byType(OrganizationEventShell), findsOneWidget);
  });

  testWidgets('switching between blocking states updates the screen', (
    tester,
  ) async {
    final h = await _pump(tester, sandboxConfig());
    for (final state in [..._states, ..._states.reversed]) {
      await h.block(state);
      _expectBlocked(h, state);
    }
    // A different message of the same kind is shown too.
    await h.block(const Maintenance(message: 'Later today.'));
    expect(find.text('Later today.'), findsOneWidget);
    expect(find.text('Back soon.'), findsNothing);
  });

  group('returning to NoBlocking', () {
    testWidgets('restores the page the user was on', (tester) async {
      final h = await _pump(tester, sandboxConfig());
      await h.go('/me/notifications');
      await h.block(const AppDisabled());
      await h.clear();
      expect(h.location, '/me/notifications');
      expect(_placeholder('notifications'), findsOneWidget);
      expect(find.byType(OrganizationModeShell), findsOneWidget);
    });

    testWidgets('restores the latest location attempted while blocked', (
      tester,
    ) async {
      final h = await _pump(tester, sandboxConfig());
      await h.block(const Maintenance());
      await h.go('/events');
      await h.go('/membership');
      await h.clear();
      expect(h.location, '/membership');
      expect(_placeholder('membership'), findsOneWidget);
    });

    testWidgets('goes home without a remembered location', (tester) async {
      final h = await _pump(tester, sandboxConfig());
      await h.block(const Maintenance());
      await h.go('/blocked');
      await h.clear();
      expect(h.location, '/');
      expect(_placeholder('home'), findsOneWidget);
    });

    testWidgets('restores organization event context and its scope', (
      tester,
    ) async {
      final h = await _pump(tester, sandboxConfig());
      await h.go('/events/evt-1/speakers');
      await h.block(const UpdateRequired());
      expect(find.byType(EventScopeProvider), findsNothing);
      await h.clear();

      expect(h.location, '/events/evt-1/speakers');
      expect(find.byType(OrganizationEventShell), findsOneWidget);
      expect(
        EventScopeProvider.of(tester.element(_placeholder('speakers'))),
        EventScope('evt-1'),
      );

      // Event navigation keeps working.
      await tester.tap(find.widgetWithText(NavigationDestination, 'Agenda'));
      await tester.pumpAndSettle();
      expect(h.location, '/events/evt-1/sessions');
      await tester.tap(find.byTooltip(ExitEventButton.tooltip));
      await tester.pumpAndSettle();
      expect(h.location, '/events');
    });

    testWidgets('restored locations pass through the normal guards', (
      tester,
    ) async {
      final h = await _pump(tester, sandboxConfig());

      // Disabled feature: still "not available".
      await h.block(const Maintenance());
      await h.go('/me/cme');
      await h.clear();
      expect(h.location, '/me/cme');
      expect(find.text(NotAvailablePage.message), findsOneWidget);

      // Unknown path: still goes home.
      await h.block(const Maintenance());
      await h.go('/does/not/exist');
      await h.clear();
      expect(h.location, '/');

      // Invalid select-event destination: still goes home.
      await h.block(const Maintenance());
      await h.go('/select-event/profile');
      await h.clear();
      expect(h.location, '/');
      expect(tester.takeException(), isNull);
    });

    testWidgets('event mode still refuses other events', (tester) async {
      final config = eventConfig();
      final fixed = config.client.eventId!;
      final h = await _pump(tester, config);

      for (final location in [
        '/events/other/speakers',
        '/events/$fixed',
        '/events',
        '/me/events',
      ]) {
        await h.block(const AppDisabled());
        await h.go(location);
        await h.clear();
        expect(h.location, '/', reason: location);
        expect(find.byType(OrganizationEventShell), findsNothing);
      }

      await h.block(const AppDisabled());
      await h.go('/events/$fixed/speakers');
      await h.clear();
      expect(h.location, '/events/$fixed/speakers');
      expect(
        EventScopeProvider.of(tester.element(_placeholder('speakers'))),
        EventScope(fixed),
      );
      expect(tester.takeException(), isNull);
    });

    testWidgets('normal navigation works again', (tester) async {
      final h = await _pump(tester, sandboxConfig());
      await h.block(const Maintenance());
      await h.clear();

      await tester.tap(find.byTooltip('Open navigation menu'));
      await tester.pumpAndSettle();
      await tester.tap(
        find.widgetWithText(NavigationDrawerDestination, 'Agenda'),
      );
      await tester.pumpAndSettle();
      expect(h.location, '/select-event/sessions');
      expect(find.text(SelectEventFirstPage.message), findsOneWidget);
    });
  });

  testWidgets('repeated blocking and release cycles stay stable', (
    tester,
  ) async {
    final h = await _pump(tester, sandboxConfig());
    for (var i = 0; i < 5; i++) {
      await h.go('/events/evt-$i');
      await h.block(_states[i % _states.length]);
      expect(h.location, '/blocked');
      await h.clear();
      expect(h.location, '/events/evt-$i');
    }
    expect(tester.takeException(), isNull);
  });
}
