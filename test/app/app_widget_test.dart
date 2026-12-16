// Application integration: the router inside WhiteLabelApp, both variants.
// Tests may import mock-side files (ADR-041: test/** is unrestricted).
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/app/shell/organization_event_shell.dart';
import 'package:flutter_white_label/main_mock.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../support/platform_support.dart';
import '../support/router_configs.dart';
import '../support/runtime_config_sources.dart';

Future<Widget> _production(WidgetTester tester, String text) async =>
    (await tester.runAsync(
      () => buildProductionApp(
        platform: testPlatformServices(),
        bundle: FakeAssetBundle.runtimeConfig(text),
        logSink: (_) {},
      ),
    ))!;

Future<Widget> _mock(WidgetTester tester, String text) async =>
    (await tester.runAsync(
      () => buildMockApp(
        platform: testPlatformServices(),
        bundle: FakeAssetBundle.runtimeConfig(text),
        logSink: (_) {},
      ),
    ))!;

Finder get _demoLayer => find.byKey(DemoIndicator.layerKey);

Future<void> _openDrawerItem(WidgetTester tester, String label) async {
  await tester.tap(find.byTooltip('Open navigation menu'));
  await tester.pumpAndSettle();
  await tester.tap(find.widgetWithText(NavigationDrawerDestination, label));
  await tester.pumpAndSettle();
}

void main() {
  testWidgets('production: MaterialApp.router with the configured shell', (
    tester,
  ) async {
    await tester.pumpWidget(
      await _production(tester, allApiRuntimeConfigText()),
    );
    await tester.pumpAndSettle();

    final app = tester.widget<MaterialApp>(find.byType(MaterialApp));
    expect(app.routerConfig, isA<GoRouter>());
    expect(app.home, isNull);
    expect(find.byType(OrganizationModeShell), findsOneWidget);
    expect(find.widgetWithText(AppBar, 'Dev Sandbox'), findsOneWidget);
    expect(find.byType(DemoIndicator), findsNothing);
    expect(_demoLayer, findsNothing);

    await _openDrawerItem(tester, 'Agenda');
    expect(find.text(SelectEventFirstPage.message), findsOneWidget);
    expect(find.byType(DemoIndicator), findsNothing);
  });

  testWidgets('mock: the DEMO indicator stays across routed navigation', (
    tester,
  ) async {
    await tester.pumpWidget(await _mock(tester, demoRuntimeConfigText()));
    await tester.pumpAndSettle();

    expect(
      tester.widget<MaterialApp>(find.byType(MaterialApp)).routerConfig,
      isA<GoRouter>(),
    );
    expect(_demoLayer, findsOneWidget);

    for (final label in ['Agenda', 'Membership', 'Profile', 'Home']) {
      await _openDrawerItem(tester, label);
      expect(_demoLayer, findsOneWidget, reason: label);
    }

    // A deep link to a disabled feature, outside the shell.
    GoRouter.of(tester.element(find.byType(OrganizationModeShell)))
        .go('/me/cme');
    await tester.pumpAndSettle();
    expect(find.text(NotAvailablePage.message), findsOneWidget);
    expect(_demoLayer, findsOneWidget);
  });

  testWidgets('mock: the DEMO indicator stays through the event context', (
    tester,
  ) async {
    await tester.pumpWidget(await _mock(tester, demoRuntimeConfigText()));
    await tester.pumpAndSettle();
    final router = GoRouter.of(
      tester.element(find.byType(OrganizationModeShell)),
    );

    router.go('/events/evt-1');
    await tester.pumpAndSettle();
    expect(find.byType(OrganizationEventShell), findsOneWidget);
    expect(_demoLayer, findsOneWidget);

    for (final label in ['Agenda', 'Speakers', 'Register', 'Overview']) {
      await tester.tap(find.widgetWithText(NavigationDestination, label));
      await tester.pumpAndSettle();
      expect(_demoLayer, findsOneWidget, reason: label);
    }

    router.go('/events/evt-1/community');
    await tester.pumpAndSettle();
    expect(find.text(NotAvailablePage.message), findsOneWidget);
    expect(_demoLayer, findsOneWidget);

    await tester.tap(find.byTooltip(ExitEventButton.tooltip));
    await tester.pumpAndSettle();
    expect(find.byType(OrganizationModeShell), findsOneWidget);
    expect(_demoLayer, findsOneWidget);
  });

  testWidgets('production: the event context has no DEMO indicator', (
    tester,
  ) async {
    await tester.pumpWidget(
      await _production(tester, allApiRuntimeConfigText()),
    );
    await tester.pumpAndSettle();
    GoRouter.of(
      tester.element(find.byType(OrganizationModeShell)),
    ).go('/events/evt-1/sessions');
    await tester.pumpAndSettle();

    expect(find.byType(OrganizationEventShell), findsOneWidget);
    expect(find.byType(DemoIndicator), findsNothing);
    expect(_demoLayer, findsNothing);
  });

  testWidgets('production startup failure still shows the error app', (
    tester,
  ) async {
    // The committed development file is all-mock: rejected by production.
    await tester.pumpWidget(await _production(tester, demoRuntimeConfigText()));
    await tester.pumpAndSettle();
    expect(find.byType(ConfigErrorApp), findsOneWidget);
    expect(find.byType(WhiteLabelApp), findsNothing);
    expect(find.byType(Router<Object>), findsNothing);
  });

  testWidgets('mock startup failure still shows the error app', (
    tester,
  ) async {
    await tester.pumpWidget(await _mock(tester, '{"schemaVersion": "1.0"}'));
    await tester.pumpAndSettle();
    expect(find.byType(ConfigErrorApp), findsOneWidget);
    expect(find.byType(WhiteLabelApp), findsNothing);
    expect(find.byType(Router<Object>), findsNothing);
  });

  testWidgets('the router survives rebuilds and is disposed with the app', (
    tester,
  ) async {
    final locator = createServiceLocator();
    registerFoundationServices(locator, eventConfig());
    final app = WhiteLabelApp(locator: locator);

    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
    expect(find.byType(EventModeShell), findsOneWidget);
    await tester.tap(find.widgetWithText(NavigationDestination, 'Speakers'));
    await tester.pumpAndSettle();
    final router = GoRouter.of(tester.element(find.byType(EventModeShell)));

    // Rebuilding the app keeps the same router and location.
    await tester.pumpWidget(WhiteLabelApp(locator: locator));
    await tester.pumpAndSettle();
    expect(
      GoRouter.of(tester.element(find.byType(EventModeShell))),
      same(router),
    );
    expect(
      router.routerDelegate.currentConfiguration.uri.path,
      endsWith('/speakers'),
    );

    await tester.pumpWidget(const SizedBox());
    expect(
      () => router.routeInformationProvider.addListener(() {}),
      throwsFlutterError,
    );
  });
}
