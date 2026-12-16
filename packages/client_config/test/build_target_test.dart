import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

BuildTarget _target(Map<String, Object?> json, EnvironmentName env) =>
    successValue(resolveBuildTarget(validatedJson(json), env));

void main() {
  const spec = 'spec_example.json';

  group('spec example environments', () {
    final production = AppIdentity(
      androidApplicationId: 'com.acme.summit2027',
      iosBundleId: 'com.acme.summit2027',
      displayName: 'Acme Summit 2027',
      demoIconBadge: false,
    );
    final demo = AppIdentity(
      androidApplicationId: 'com.acme.summit2027.demo',
      iosBundleId: 'com.acme.summit2027.demo',
      displayName: 'Acme Summit 2027 Demo',
      demoIconBadge: true,
    );
    // Expected entrypoints are literal paths, not derived from the variant.
    final expected = {
      EnvironmentName.demo: (BuildVariant.mock, 'lib/main_mock.dart', demo),
      // Mixed environment: mock variant, so demo identity (C1).
      EnvironmentName.development: (
        BuildVariant.mock,
        'lib/main_mock.dart',
        demo,
      ),
      EnvironmentName.staging: (
        BuildVariant.production,
        'lib/main.dart',
        production,
      ),
      EnvironmentName.production: (
        BuildVariant.production,
        'lib/main.dart',
        production,
      ),
    };
    expected.forEach((env, value) {
      final (variant, entrypoint, identity) = value;
      test(env.key, () {
        final target = _target(fixture(spec), env);
        expect(target.environment, env);
        expect(target.variant, variant);
        expect(target.entrypoint.path, entrypoint);
        expect(target.identity, identity);
        expect(
          target.version,
          const AppVersion(name: '1.2.0', buildNumber: 12),
        );
        expect(target.splashBackgroundColor, '#0B3D91');
      });
    });
  });

  test('staging with every module on the API uses the production identity '
      '(D4: it can replace the installed production app)', () {
    final json = fixture(spec);
    final staging = validatedJson(json);
    final modes = effectiveModes(
      DataSourceMode.api,
      staging.config.runtime.environments.staging!.dataSourceOverrides,
    );
    expect(modes, hasLength(14));
    expect(modes.values, everyElement(DataSourceMode.api));

    final target = _target(json, EnvironmentName.staging);
    expect(target.variant, BuildVariant.production);
    expect(target.entrypoint.path, 'lib/main.dart');
    // Literally the production identifiers from `build`, not `.demo`.
    expect(target.identity.androidApplicationId, 'com.acme.summit2027');
    expect(target.identity.iosBundleId, 'com.acme.summit2027');
    expect(target.identity.displayName, 'Acme Summit 2027');
    expect(target.identity.demoIconBadge, isFalse);
    final production = successValue(
      resolveBuildTarget(staging, EnvironmentName.production),
    );
    expect(target.identity, production.identity);
  });

  test('entrypoint paths', () {
    expect(entrypointFor(BuildVariant.production).path, 'lib/main.dart');
    expect(entrypointFor(BuildVariant.mock).path, 'lib/main_mock.dart');
  });

  test('variant follows effective modes, not the declared default (C2)', () {
    final json = fixture(spec);
    mutate(json, 'runtime.environments.development', {
      'dataSource': 'mock',
      'apiBaseUrl': 'https://api.dev.example-platform.com',
      'dataSourceOverrides': {
        for (final module in ApiModule.values) module.key: 'api',
      },
    });
    final target = _target(json, EnvironmentName.development);
    expect(target.variant, BuildVariant.production);
    expect(target.entrypoint, Entrypoint.production);
    expect(target.identity.androidApplicationId, 'com.acme.summit2027');
    // The requested overrides are kept as declared in the runtime config.
    final runtime = successValue(
      resolveRuntimeConfig(validatedJson(json), EnvironmentName.development),
    );
    expect(runtime.runtime.api.dataSource, DataSourceMode.mock);
    expect(runtime.runtime.api.dataSourceOverrides, hasLength(14));
    expect(buildVariantOf(runtime), BuildVariant.production);
  });

  test('one mock module selects the mock variant and demo identity', () {
    final json = fixture(spec);
    mutate(json, 'runtime.environments.staging.dataSourceOverrides', {
      'notifications': 'mock',
    });
    final target = _target(json, EnvironmentName.staging);
    expect(target.environment, EnvironmentName.staging);
    expect(target.variant, BuildVariant.mock);
    expect(target.entrypoint, Entrypoint.mock);
    expect(target.identity.androidApplicationId, 'com.acme.summit2027.demo');
  });

  test('explicit demo identity and splash color are used', () {
    final json = fixture(spec);
    mutate(json, 'build.demo', {
      'androidApplicationId': 'com.acme.preview',
      'iosBundleId': 'com.acme.preview.ios',
      'displayName': 'Acme Preview',
      'iconBadge': false,
    });
    final target = _target(json, EnvironmentName.demo);
    expect(
      target.identity,
      const AppIdentity(
        androidApplicationId: 'com.acme.preview',
        iosBundleId: 'com.acme.preview.ios',
        displayName: 'Acme Preview',
        demoIconBadge: false,
      ),
    );
    final production = _target(json, EnvironmentName.production);
    expect(production.identity.displayName, 'Acme Summit 2027');
    expect(production.splashBackgroundColor, '#0B3D91');
  });

  test('splash color defaults to the light primary color', () {
    final json = fixture('minimal_event.json');
    expect(
      _target(json, EnvironmentName.demo).splashBackgroundColor,
      '#0B3D91',
    );
    mutate(json, 'build.splash', {'backgroundColor': '#000000'});
    expect(
      _target(json, EnvironmentName.demo).splashBackgroundColor,
      '#000000',
    );
  });

  test('undeclared environment fails', () {
    final result = resolveBuildTarget(
      validatedFixture('minimal_event.json'),
      EnvironmentName.staging,
    );
    expect(errorsOf(result), [
      ('runtime.environments.staging', IssueCode.environmentNotDeclared),
    ]);
  });

  test('build targets are deterministic', () {
    for (final env in EnvironmentName.values) {
      expect(
        resolveBuildTarget(validatedFixture(spec), env).issues,
        resolveBuildTarget(validatedFixture(spec), env).issues,
      );
      expect(_target(fixture(spec), env), _target(fixture(spec), env));
    }
  });

  test('variant, entrypoint and identity rules in isolation', () {
    final allApi = {for (final m in ApiModule.values) m: DataSourceMode.api};
    expect(buildVariantFor(allApi), BuildVariant.production);
    expect(
      buildVariantFor({...allApi, ApiModule.files: DataSourceMode.mock}),
      BuildVariant.mock,
    );
    expect(buildVariantFor(const {}), BuildVariant.mock);
    final config = validatedFixture(spec).config;
    expect(
      appIdentityFor(
        BuildVariant.mock,
        config.client,
        config.build,
      ).displayName,
      'Acme Summit 2027 Demo',
    );
  });
}
