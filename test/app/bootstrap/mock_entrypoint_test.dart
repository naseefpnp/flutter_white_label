// The mock variant (lib/main_mock.dart). Tests may import mock-side files
// (ADR-041: test/** is unrestricted).
import 'dart:async';

import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/main_mock.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/platform_support.dart';
import '../../support/runtime_config_sources.dart';

Future<Widget> _mockApp(WidgetTester tester, String text) async =>
    (await tester.runAsync(
      () => buildMockApp(
        platform: testPlatformServices(),
        bundle: FakeAssetBundle.runtimeConfig(text),
        logSink: (_) {},
      ),
    ))!;

void _expectIndicator(WidgetTester tester) {
  expect(find.byType(DemoIndicator), findsOneWidget);
  // Only the demo banner (debug builds also show Flutter's DEBUG banner).
  final banner = tester.widget<Banner>(
    find.descendant(
      of: find.byKey(DemoIndicator.layerKey),
      matching: find.byType(Banner),
    ),
  );
  expect(banner.message, DemoIndicator.label);
}

void main() {
  test('the committed demo configuration reaches the application', () async {
    final created = <GetIt>[];
    final app = await buildMockApp(
      platform: testPlatformServices(),
      bundle: FakeAssetBundle.runtimeConfig(demoRuntimeConfigText()),
      createLocator: () {
        final locator = GetIt.asNewInstance();
        created.add(locator);
        return locator;
      },
    );
    expect(app, isA<WhiteLabelApp>());
    expect((app as WhiteLabelApp).showDemoIndicator, isTrue);
    expect(created, hasLength(1));
    expect(app.locator.get<RuntimeConfig>().environment, EnvironmentName.demo);
  });

  test('a mixed configuration reaches the application', () async {
    final app = await buildMockApp(
      platform: testPlatformServices(),
      bundle: FakeAssetBundle.runtimeConfig(mixedRuntimeConfigText()),
    );
    expect(app, isA<WhiteLabelApp>());
  });

  test('an all-API configuration is rejected', () async {
    final created = <GetIt>[];
    final logged = <String>[];
    final app = await buildMockApp(
      platform: testPlatformServices(),
      bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
      createLocator: () {
        final locator = GetIt.asNewInstance();
        created.add(locator);
        return locator;
      },
      logSink: logged.add,
    );
    expect(app, isA<ConfigErrorApp>());
    final error = app as ConfigErrorApp;
    expect(error.failure.kind, ConfigFailureKind.variantMismatch);
    // Mock builds always show details.
    expect(error.showDetails, isTrue);
    expect(created, isEmpty);
    expect(logged, isNotEmpty);
  });

  test('an invalid configuration is rejected before any locator', () async {
    final created = <GetIt>[];
    final app = await buildMockApp(
      platform: testPlatformServices(),
      bundle: FakeAssetBundle.runtimeConfig('{'),
      createLocator: () {
        final locator = GetIt.asNewInstance();
        created.add(locator);
        return locator;
      },
      logSink: (_) {},
    );
    expect(app, isA<ConfigErrorApp>());
    expect(created, isEmpty);
  });

  group('DEMO indicator', () {
    testWidgets('is visible and announced', (tester) async {
      final handle = tester.ensureSemantics();
      await tester.pumpWidget(await _mockApp(tester, demoRuntimeConfigText()));
      _expectIndicator(tester);
      expect(
        find.bySemanticsLabel(DemoIndicator.semanticsLabel),
        findsOneWidget,
      );
      handle.dispose();
    });

    testWidgets('stays through navigation, dialogs and taps', (tester) async {
      await tester.pumpWidget(await _mockApp(tester, demoRuntimeConfigText()));
      // The root navigator (the router's shell adds nested ones).
      final navigator = tester.state<NavigatorState>(
        find.byType(Navigator).first,
      );

      unawaited(
        navigator.push(
          MaterialPageRoute<void>(
            builder: (_) => const Scaffold(body: Text('second page')),
          ),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('second page'), findsOneWidget);
      _expectIndicator(tester);

      unawaited(
        showDialog<void>(
          context: navigator.context,
          builder: (_) => const AlertDialog(content: Text('dialog')),
        ),
      );
      await tester.pumpAndSettle();
      expect(find.text('dialog'), findsOneWidget);
      _expectIndicator(tester);

      // Dismiss the dialog by tapping outside it, then go back.
      await tester.tapAt(const Offset(5, 5));
      await tester.pumpAndSettle();
      navigator.pop();
      await tester.pumpAndSettle();
      expect(find.text('second page'), findsNothing);
      _expectIndicator(tester);

      // The navigator cannot pop it: it is above the root route.
      expect(navigator.canPop(), isFalse);

      // Tapping the indicator does nothing to it (the tap passes through to
      // whatever is underneath, here the drawer button).
      await tester.tapAt(const Offset(20, 20));
      await tester.pumpAndSettle();
      _expectIndicator(tester);
    });

    testWidgets('does not block content underneath', (tester) async {
      await tester.pumpWidget(await _mockApp(tester, demoRuntimeConfigText()));
      expect(
        tester
            .widget<IgnorePointer>(find.byKey(DemoIndicator.layerKey))
            .ignoring,
        isTrue,
      );
    });
  });
}
