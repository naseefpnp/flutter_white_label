// Blocking states in the real application, built by both entrypoints'
// build functions (Step 4 checkpoint 7). Tests may import mock-side files
// (ADR-041: test/** is unrestricted).
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/shell/blocking_screens.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/app/shell/organization_event_shell.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/main_mock.dart';
import 'package:get_it/get_it.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

import '../support/platform_support.dart';
import '../support/runtime_config_sources.dart';

enum _Variant { production, mock }

/// Builds the app through [variant]'s real build function and records the
/// service locators it creates.
Future<(Widget, List<GetIt>)> _build(
  WidgetTester tester,
  _Variant variant,
  String text,
) async {
  final created = <GetIt>[];
  GetIt create() {
    final locator = createServiceLocator();
    created.add(locator);
    return locator;
  }

  final bundle = FakeAssetBundle.runtimeConfig(text);
  final app = (await tester.runAsync(
    () => switch (variant) {
      _Variant.production => buildProductionApp(
        platform: testPlatformServices(),
        bundle: bundle,
        createLocator: create,
        logSink: (_) {},
      ),
      _Variant.mock => buildMockApp(
        platform: testPlatformServices(),
        bundle: bundle,
        createLocator: create,
        logSink: (_) {},
      ),
    },
  ))!;
  return (app, created);
}

/// A valid configuration for [variant]: all-API for production, the
/// committed all-mock demo file for mock.
String _configFor(_Variant variant) => switch (variant) {
  _Variant.production => allApiRuntimeConfigText(),
  _Variant.mock => demoRuntimeConfigText(),
};

GoRouter _routerOf(WidgetTester tester) =>
    tester.widget<MaterialApp>(find.byType(MaterialApp)).routerConfig!
        as GoRouter;

String _location(WidgetTester tester) =>
    _routerOf(tester).routerDelegate.currentConfiguration.uri.toString();

Finder get _demoLayer => find.byKey(DemoIndicator.layerKey);

const _states = <BlockingState>[
  AppDisabled(),
  UpdateRequired(storeUrl: 'https://play.google.com/store/apps/details?id=x'),
  Maintenance(),
];

void main() {
  for (final variant in _Variant.values) {
    group('${variant.name} app', () {
      testWidgets('starts unblocked with the registered cubit', (
        tester,
      ) async {
        final (app, created) = await _build(
          tester,
          variant,
          _configFor(variant),
        );
        await tester.pumpWidget(app);
        await tester.pumpAndSettle();

        expect(created, hasLength(1));
        expect(created.single<BlockingCubit>().state, const NoBlocking());
        expect(_location(tester), '/');
        expect(find.byType(OrganizationModeShell), findsOneWidget);
        expect(find.byType(BlockingScreen), findsNothing);
      });

      testWidgets('blocks, switches and restores with one router', (
        tester,
      ) async {
        final (app, created) = await _build(
          tester,
          variant,
          _configFor(variant),
        );
        await tester.pumpWidget(app);
        await tester.pumpAndSettle();
        final cubit = created.single<BlockingCubit>();
        final router = _routerOf(tester);

        router.go('/events/evt-1/sessions');
        await tester.pumpAndSettle();

        for (final state in _states) {
          cubit.block(state);
          await tester.pumpAndSettle();
          expect(_location(tester), '/blocked');
          expect(find.byType(BlockingScreen), findsOneWidget);
          expect(find.byType(OrganizationEventShell), findsNothing);
          expect(identical(_routerOf(tester), router), isTrue);
          // The DEMO indicator only in the mock variant, also while
          // blocked.
          expect(
            _demoLayer,
            variant == _Variant.mock ? findsOneWidget : findsNothing,
          );
        }

        cubit.clear();
        await tester.pumpAndSettle();
        expect(_location(tester), '/events/evt-1/sessions');
        expect(find.byType(OrganizationEventShell), findsOneWidget);
        expect(identical(_routerOf(tester), router), isTrue);
        expect(
          _demoLayer,
          variant == _Variant.mock ? findsOneWidget : findsNothing,
        );
        expect(
          find.byType(DemoIndicator),
          variant == _Variant.mock ? findsOneWidget : findsNothing,
        );
      });

      testWidgets('a disabled feature stays unavailable after release', (
        tester,
      ) async {
        final (app, created) = await _build(
          tester,
          variant,
          _configFor(variant),
        );
        await tester.pumpWidget(app);
        await tester.pumpAndSettle();
        final cubit = created.single<BlockingCubit>()
          ..block(const Maintenance());
        await tester.pumpAndSettle();

        _routerOf(tester).go('/me/cme');
        await tester.pumpAndSettle();
        expect(_location(tester), '/blocked');

        cubit.clear();
        await tester.pumpAndSettle();
        expect(_location(tester), '/me/cme');
        expect(find.text(NotAvailablePage.message), findsOneWidget);
      });

      testWidgets('a startup failure creates no cubit or router', (
        tester,
      ) async {
        // Each variant rejects the other's configuration.
        final wrong = switch (variant) {
          _Variant.production => demoRuntimeConfigText(),
          _Variant.mock => allApiRuntimeConfigText(),
        };
        final (app, created) = await _build(tester, variant, wrong);
        await tester.pumpWidget(app);
        await tester.pumpAndSettle();

        expect(find.byType(ConfigErrorApp), findsOneWidget);
        expect(find.byType(WhiteLabelApp), findsNothing);
        expect(find.byType(Router<Object>), findsNothing);
        expect(find.byType(BlockingScreen), findsNothing);
        expect(created, isEmpty);
      });
    });
  }

  testWidgets('the app does not close the locator-owned cubit', (
    tester,
  ) async {
    final (app, created) = await _build(
      tester,
      _Variant.production,
      allApiRuntimeConfigText(),
    );
    await tester.pumpWidget(app);
    await tester.pumpAndSettle();
    final cubit = created.single<BlockingCubit>();

    await tester.pumpWidget(const SizedBox());
    expect(cubit.isClosed, isFalse);
    // The cubit can still change state with no app listening.
    cubit.block(const Maintenance());
    await tester.pump();
    expect(cubit.state, const Maintenance());

    await created.single.reset();
    expect(cubit.isClosed, isTrue);
  });
}
