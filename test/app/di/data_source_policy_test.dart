import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/di/data_source_policy.dart';

import '../../support/runtime_config_sources.dart';

const _api = DataSourceMode.api;
const _mock = DataSourceMode.mock;

/// [base] with `runtime.api` replaced, bypassing validation (as only code
/// that skipped the configuration gate could).
RuntimeConfig _withApi(
  RuntimeConfig base,
  DataSourceMode dataSource,
  Map<ApiModule, DataSourceMode> overrides,
) => base.copyWith(
  runtime: base.runtime.copyWith(
    api: ApiSettings(
      dataSource: dataSource,
      baseUrl: 'https://api.example-platform.com',
      dataSourceOverrides: overrides,
    ),
  ),
);

void main() {
  test('all-API configuration', () {
    final policy = DataSourcePolicy.fromRuntimeConfig(
      runtimeConfigOf(allApiRuntimeConfigText()),
    );
    for (final module in ApiModule.values) {
      expect(policy.modeOf(module), _api);
      expect(policy.isApi(module), isTrue);
      expect(policy.isMock(module), isFalse);
    }
    expect(policy.usesAnyApi, isTrue);
    expect(policy.usesAnyMock, isFalse);
    expect(policy.mockModules, isEmpty);
  });

  test('all-mock configuration (committed demo file)', () {
    final policy = DataSourcePolicy.fromRuntimeConfig(
      runtimeConfigOf(demoRuntimeConfigText()),
    );
    for (final module in ApiModule.values) {
      expect(policy.isMock(module), isTrue);
      expect(policy.isApi(module), isFalse);
    }
    expect(policy.usesAnyApi, isFalse);
    expect(policy.usesAnyMock, isTrue);
    expect(policy.mockModules, ApiModule.values);
  });

  test('mixed configuration: per-module lookup', () {
    final policy = DataSourcePolicy.fromRuntimeConfig(
      runtimeConfigOf(mixedRuntimeConfigText()),
    );
    expect(policy.mockModules, [ApiModule.community]);
    expect(policy.modeOf(ApiModule.community), _mock);
    expect(policy.isMock(ApiModule.community), isTrue);
    for (final module in ApiModule.values) {
      if (module != ApiModule.community) {
        expect(policy.modeOf(module), _api, reason: module.key);
      }
    }
    expect(policy.usesAnyApi, isTrue);
    expect(policy.usesAnyMock, isTrue);
  });

  test('modes are the effective modes, not the declared default', () {
    // dataSource: mock, every module overridden to api.
    final config = runtimeConfigOf(allApiByOverridesRuntimeConfigText());
    expect(config.runtime.api.dataSource, _mock);
    final policy = DataSourcePolicy.fromRuntimeConfig(config);
    expect(policy.usesAnyMock, isFalse);
    for (final module in ApiModule.values) {
      expect(policy.modeOf(module), config.runtime.api.modeOf(module));
    }
  });

  group('identity-group defense (ADR-042)', () {
    final base = runtimeConfigOf(allApiRuntimeConfigText());

    for (final identity in identityModules) {
      test('a split identity group fails (${identity.key} mock)', () {
        expect(
          () => DataSourcePolicy.fromRuntimeConfig(
            _withApi(base, _api, {identity: _mock, ApiModule.files: _api}),
          ),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'message',
              contains('must share one mode'),
            ),
          ),
        );
      });
    }

    test('mock identity with any API module fails', () {
      for (final module in ApiModule.values) {
        if (identityModules.contains(module)) continue;
        expect(
          () => DataSourcePolicy.fromRuntimeConfig(
            _withApi(base, _mock, {module: _api}),
          ),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'message',
              allOf(contains('mock identity'), contains(module.key)),
            ),
          ),
          reason: module.key,
        );
      }
    });

    test('real identity with mocked modules is allowed', () {
      final policy = DataSourcePolicy.fromRuntimeConfig(
        _withApi(base, _api, {ApiModule.sessions: _mock}),
      );
      expect(policy.mockModules, [ApiModule.sessions]);
    });
  });

  test('the policy is immutable', () {
    final policy = DataSourcePolicy.fromRuntimeConfig(
      runtimeConfigOf(mixedRuntimeConfigText()),
    );
    expect(() => policy.mockModules.add(ApiModule.cme), throwsUnsupportedError);
    expect(policy.mockModules.clear, throwsUnsupportedError);
    expect(policy.mockModules, [ApiModule.community]);
  });
}
