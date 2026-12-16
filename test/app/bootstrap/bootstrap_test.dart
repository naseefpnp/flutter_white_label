import 'dart:convert';
import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/app/di/data_source_policy.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:get_it/get_it.dart';
import 'package:material_ui/material_ui.dart';

import '../../support/platform_support.dart';
import '../../support/runtime_config_sources.dart';

/// Counts service locators created by startup.
final class _LocatorFactory {
  final List<GetIt> created = [];

  GetIt call() {
    final locator = GetIt.asNewInstance();
    created.add(locator);
    return locator;
  }
}

final _bom = [0xEF, 0xBB, 0xBF];

/// Bundles that must stop startup, for any variant.
Map<String, AssetBundle Function()> _failingBundles() {
  final demo = demoRuntimeConfigText();
  return {
    'missing asset': () => FakeAssetBundle({}),
    'read error': () => ThrowingAssetBundle(StateError('disk')),
    'invalid JSON': () => FakeAssetBundle.runtimeConfig('{"schema'),
    'duplicate keys': () => FakeAssetBundle.runtimeConfig(
      demo.replaceFirst(
        '"environment": "demo",',
        '"environment": "demo", "environment": "demo",',
      ),
    ),
    'byte-order mark': () => FakeAssetBundle({
      runtimeConfigAssetKey: [..._bom, ...utf8.encode(demo)],
    }),
  };
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('startUp', () {
    test('success: one locator with the foundation services', () async {
      final factory = _LocatorFactory();
      final outcome = await startUp(
        platform: testPlatformServices(),
        compiled: BuildVariant.production,
        bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
        createLocator: factory.call,
      );
      final locator = (outcome as StartupReady).locator;
      expect(factory.created, [locator]);
      expect(locator.get<RuntimeConfig>().environment, EnvironmentName.staging);
      expect(locator.get<DataSourcePolicy>().usesAnyMock, isFalse);
      expect(locator.get<AppScope>(), isA<OrganizationAppScope>());
    });

    for (final compiled in BuildVariant.values) {
      _failingBundles().forEach((name, bundle) {
        test(
          '${compiled.name}, $name: no service locator is created',
          () async {
            final factory = _LocatorFactory();
            final outcome = await startUp(
              platform: testPlatformServices(),
              compiled: compiled,
              bundle: bundle(),
              createLocator: factory.call,
            );
            expect(outcome, isA<StartupFailed>());
            expect(factory.created, isEmpty);
          },
        );
      });
    }

    test('variant mismatch: no service locator is created', () async {
      for (final (compiled, text) in [
        (BuildVariant.production, demoRuntimeConfigText()),
        (BuildVariant.production, mixedRuntimeConfigText()),
        (BuildVariant.mock, allApiRuntimeConfigText()),
      ]) {
        final factory = _LocatorFactory();
        final outcome = await startUp(
          platform: testPlatformServices(),
          compiled: compiled,
          bundle: FakeAssetBundle.runtimeConfig(text),
          createLocator: factory.call,
        );
        expect(
          (outcome as StartupFailed).failure.kind,
          ConfigFailureKind.variantMismatch,
        );
        expect(factory.created, isEmpty);
      }
    });
  });

  test('buildFoundation turns a registration error into a failure', () {
    final config = runtimeConfigOf(demoRuntimeConfigText());
    final locator = GetIt.asNewInstance()..registerSingleton(config);
    final outcome = buildFoundation(config, createLocator: () => locator);
    expect(
      (outcome as StartupFailed).failure.kind,
      ConfigFailureKind.unexpected,
    );
  });

  group('production variant', () {
    test('a valid all-API configuration reaches the application', () async {
      final app = await buildProductionApp(
        platform: testPlatformServices(),
        bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
      );
      expect(app, isA<WhiteLabelApp>());
      final whiteLabel = app as WhiteLabelApp;
      expect(whiteLabel.showDemoIndicator, isFalse);
      // Foundation plus the API network services (step 5): nothing mock.
      expect(whiteLabel.locator.isRegistered<RuntimeConfig>(), isTrue);
      expect(whiteLabel.locator.isRegistered<Dio>(), isTrue);
      expect(whiteLabel.locator.get<DataSourcePolicy>().usesAnyMock, isFalse);
    });

    test('the committed demo file shows the error app', () async {
      final factory = _LocatorFactory();
      final logged = <String>[];
      final app = await buildProductionApp(
        platform: testPlatformServices(),
        bundle: FakeAssetBundle.runtimeConfig(demoRuntimeConfigText()),
        createLocator: factory.call,
        logSink: logged.add,
      );
      expect(app, isA<ConfigErrorApp>());
      expect(
        (app as ConfigErrorApp).failure.kind,
        ConfigFailureKind.variantMismatch,
      );
      expect(factory.created, isEmpty);
      // Tests are debug builds: details are logged and shown.
      expect(app.showDetails, isTrue);
      expect(logged.first, contains('production variant'));
      expect(logged, contains(app.failure.summary));
    });

    _failingBundles().forEach((name, bundle) {
      test('$name: error app, no locator, no application widget', () async {
        final factory = _LocatorFactory();
        final app = await buildProductionApp(
          platform: testPlatformServices(),
          bundle: bundle(),
          createLocator: factory.call,
          logSink: (_) {},
        );
        expect(app, isA<ConfigErrorApp>());
        expect(app, isNot(isA<WhiteLabelApp>()));
        expect(factory.created, isEmpty);
      });
    });

    testWidgets('the error app renders', (tester) async {
      final app = await tester.runAsync(
        () => buildProductionApp(
          platform: testPlatformServices(),
          bundle: FakeAssetBundle.runtimeConfig('{'),
          logSink: (_) {},
        ),
      );
      await tester.pumpWidget(app!);
      expect(find.text(ConfigErrorApp.title), findsOneWidget);
      expect(find.byType(WhiteLabelApp), findsNothing);
    });

    testWidgets('the application has no demo indicator', (tester) async {
      final app = await tester.runAsync(
        () => buildProductionApp(
          platform: testPlatformServices(),
          bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
        ),
      );
      await tester.pumpWidget(app!);
      expect(find.text('Dev Sandbox'), findsOneWidget);
      expect(find.byType(DemoIndicator), findsNothing);
      expect(find.byKey(DemoIndicator.layerKey), findsNothing);
      expect(
        find.byWidgetPredicate(
          (w) => w is Banner && w.message == DemoIndicator.label,
        ),
        findsNothing,
      );
    });
  });

  group('logging', () {
    final failure = ConfigFailure(
      kind: ConfigFailureKind.invalidConfiguration,
      summary: 'summary',
    );

    test('logs diagnostics where details are allowed', () {
      for (final compiled in BuildVariant.values) {
        // Tests run as debug builds, so both variants log.
        final logged = <String>[];
        logStartupFailure(failure, compiled, sink: logged.add);
        expect(logged, hasLength(2));
        expect(logged.last, 'summary');
      }
    });

    test('the production path has no mock registration seam', () {
      final source = File('lib/app/bootstrap/bootstrap.dart')
          .readAsStringSync();
      expect(source, isNot(contains('registerMockServices')));
      expect(source, isNot(contains('showDemoIndicator: true')));
    });
  });
}
