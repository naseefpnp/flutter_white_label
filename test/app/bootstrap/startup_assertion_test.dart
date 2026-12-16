import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/bootstrap/startup_assertion.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';

import '../../support/runtime_config_sources.dart';

RuntimeConfigLoaded _loaded(String text) => switch (parseLoadedRuntimeConfig(
  text,
)) {
  final RuntimeConfigLoaded loaded => loaded,
  RuntimeConfigLoadFailed(:final failure) => fail('${failure.diagnostics}'),
};

ConfigFailure _failureOf(StartupAssertionResult result) => switch (result) {
  StartupAssertionFailed(:final failure) => failure,
  StartupAssertionPassed() => fail('Expected the assertion to fail.'),
};

void main() {
  group('production variant (lib/main.dart)', () {
    const compiled = BuildVariant.production;

    test('accepts a valid all-API configuration', () {
      expect(
        checkVariantAgreement(_loaded(allApiRuntimeConfigText()), compiled),
        isA<StartupAssertionPassed>(),
      );
    });

    test('rejects the committed all-mock demo configuration', () {
      final failure = _failureOf(
        checkVariantAgreement(_loaded(demoRuntimeConfigText()), compiled),
      );
      expect(failure.kind, ConfigFailureKind.variantMismatch);
      expect(failure.summary, contains('production variant'));
      expect(failure.summary, contains('"demo"'));
      // Lists the offending modules.
      for (final module in ApiModule.values) {
        expect(failure.summary, contains(module.key));
      }
    });

    test('rejects a configuration with a single mock module', () {
      final failure = _failureOf(
        checkVariantAgreement(_loaded(mixedRuntimeConfigText()), compiled),
      );
      expect(failure.kind, ConfigFailureKind.variantMismatch);
      expect(failure.summary, contains('community'));
      expect(failure.summary, isNot(contains('bootstrap')));
    });
  });

  group('mock variant (lib/main_mock.dart)', () {
    const compiled = BuildVariant.mock;

    test('accepts the committed all-mock demo configuration', () {
      expect(
        checkVariantAgreement(_loaded(demoRuntimeConfigText()), compiled),
        isA<StartupAssertionPassed>(),
      );
    });

    test('accepts a mixed configuration (mock variant)', () {
      expect(
        checkVariantAgreement(_loaded(mixedRuntimeConfigText()), compiled),
        isA<StartupAssertionPassed>(),
      );
    });

    test('rejects a valid all-API configuration', () {
      final failure = _failureOf(
        checkVariantAgreement(_loaded(allApiRuntimeConfigText()), compiled),
      );
      expect(failure.kind, ConfigFailureKind.variantMismatch);
      expect(failure.summary, contains('lib/main.dart'));
      expect(failure.summary, contains('"staging"'));
    });
  });

  test('uses effective modes, not the environment name or default', () {
    // `development` with `dataSource: mock` and every module overridden to
    // `api` is the production variant.
    final loaded = _loaded(allApiByOverridesRuntimeConfigText());
    expect(loaded.config.environment, EnvironmentName.development);
    expect(loaded.config.runtime.api.dataSource, DataSourceMode.mock);
    expect(
      checkVariantAgreement(loaded, BuildVariant.production),
      isA<StartupAssertionPassed>(),
    );
    expect(
      checkVariantAgreement(loaded, BuildVariant.mock),
      isA<StartupAssertionFailed>(),
    );
  });

  test('invalid configuration never reaches the assertion', () {
    // The assertion takes a RuntimeConfigLoaded, which only successful
    // validation produces.
    for (final text in ['{', '{}', demoRuntimeConfigText().substring(1)]) {
      expect(parseLoadedRuntimeConfig(text), isA<RuntimeConfigLoadFailed>());
    }
  });

  test('the configuration is not modified', () {
    final loaded = _loaded(demoRuntimeConfigText());
    final before = encodeRuntimeConfig(loaded.config);
    checkVariantAgreement(loaded, BuildVariant.production);
    checkVariantAgreement(loaded, BuildVariant.mock);
    expect(encodeRuntimeConfig(loaded.config), before);
  });
}
