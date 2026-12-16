import 'package:client_config/client_config.dart';
import 'package:client_config/src/validation/data_source_rules.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

const _api = DataSourceMode.api;
const _mock = DataSourceMode.mock;

List<ConfigIssue> _check(
  EnvironmentName environment,
  DataSourceMode dataSource, {
  Map<ApiModule, DataSourceMode>? overrides,
  bool hasBaseUrl = true,
}) {
  final issues = <ConfigIssue>[];
  checkDataSourcePolicy(
    environment: environment,
    dataSource: dataSource,
    overrides: overrides,
    overridesDeclared: overrides != null,
    hasBaseUrl: hasBaseUrl,
    path: 'env',
    baseUrlKey: 'apiBaseUrl',
    unusedBaseUrlIsError: false,
    issues: issues,
  );
  return issues;
}

Set<String> _errorCodes(List<ConfigIssue> issues) => {
  for (final issue in issues)
    if (issue.isError) issue.code,
};

void main() {
  group('mixed mock/API rules, all 2^14 module combinations', () {
    // Independent oracle of ADR-042 / mobile_architecture.md §7.4. Module
    // keys and groups are written out literally from the documents (not
    // taken from `identityModules`, `softDependencyGroups` or the file-ID
    // consumer list in the implementation), and each rule is evaluated on
    // its own, without the implementation's reporting order.
    DataSourceMode modeOf(Map<ApiModule, DataSourceMode> modes, String key) =>
        modes[ApiModule.values.singleWhere((m) => m.key == key)]!;
    const identity = ['bootstrap', 'authentication', 'profile'];
    const fileIdConsumers = ['profile', 'registration', 'community'];
    const softGroups = [
      ['organizations', 'events'],
      ['sessions', 'speakers'],
      ['registration', 'certificates', 'cme'],
    ];

    /// The ADR-042 error rules [modes] violates, by issue code.
    Set<String> violatedRules(Map<ApiModule, DataSourceMode> modes) {
      final identityModes = {for (final k in identity) modeOf(modes, k)};
      final anyApi = modes.values.contains(_api);
      return {
        // Identity group uses one mode.
        if (identityModes.length > 1) IssueCode.mixedModeIdentity,
        // Mock identity implies every module is mock.
        if (identityModes.length == 1 &&
            identityModes.single == _mock &&
            anyApi)
          IssueCode.mixedModeIdentityMock,
        // files is api whenever an api module accepts file IDs.
        if (modeOf(modes, 'files') == _mock &&
            fileIdConsumers.any((k) => modeOf(modes, k) == _api))
          IssueCode.mixedModeFiles,
      };
    }

    test('errors, warnings, variant and base URL requirement', () {
      final modules = ApiModule.values;
      expect(modules, hasLength(14));
      var valid = 0;
      for (var bits = 0; bits < 1 << modules.length; bits++) {
        final modes = {
          for (final (i, m) in modules.indexed)
            m: bits & (1 << i) != 0 ? _api : _mock,
        };
        final anyApi = modes.values.contains(_api);
        final issues = _check(
          EnvironmentName.development,
          _mock,
          overrides: modes,
          hasBaseUrl: anyApi,
        );
        final violated = violatedRules(modes);
        final reported = _errorCodes(issues);
        // Valid exactly when no rule is violated; every reported error
        // names a violated rule (the implementation may report the most
        // fundamental violation only).
        expect(reported.isEmpty, violated.isEmpty, reason: '$modes');
        expect(violated.containsAll(reported), isTrue, reason: '$modes');
        if (violated.isEmpty) valid += 1;

        final splits = softGroups
            .where(
              (group) => {for (final k in group) modeOf(modes, k)}.length > 1,
            )
            .length;
        expect(
          issues.where((i) => i.code == IssueCode.mixedModeGroupSplit),
          hasLength(splits),
        );
        expect(
          buildVariantFor(modes),
          anyApi && !modes.values.contains(_mock)
              ? BuildVariant.production
              : BuildVariant.mock,
        );

        // Without a base URL, any API module also requires one.
        final noUrl = _check(
          EnvironmentName.development,
          _mock,
          overrides: modes,
          hasBaseUrl: false,
        );
        expect(
          noUrl.any(
            (i) => i.code == IssueCode.required && i.path == 'env.apiBaseUrl',
          ),
          anyApi,
        );
      }
      // Derived by hand: all mock (1), or identity, and therefore files
      // (profile accepts file IDs), on the API with the other 10 modules
      // free (2^10 = 1024).
      expect(valid, 1025);
    });

    test('a split identity group is reported as such', () {
      // Pins the reporting choice separately from the validity oracle.
      final issues = _check(
        EnvironmentName.development,
        _api,
        overrides: {ApiModule.bootstrap: _mock, ApiModule.files: _mock},
      );
      expect(_errorCodes(issues), {IssueCode.mixedModeIdentity});
    });
  });

  group('identity and token isolation', () {
    test('mock identity with any API module is rejected', () {
      final issues = _check(
        EnvironmentName.staging,
        _mock,
        overrides: {ApiModule.sessions: _api},
      );
      final issue = issues.singleWhere((i) => i.isError);
      expect(issue.code, IssueCode.mixedModeIdentityMock);
      expect(issue.path, 'env.dataSourceOverrides');
      expect(issue.message, contains('sessions'));
      expect(issue.message, contains('mock tokens'));
    });

    test('identity modules with different modes are rejected', () {
      for (final module in identityModules) {
        final issues = _check(
          EnvironmentName.development,
          _api,
          overrides: {module: _mock},
        );
        expect(_errorCodes(issues), {
          IssueCode.mixedModeIdentity,
        }, reason: '$module');
      }
    });

    test('real identity with attached mock modules is allowed', () {
      final issues = _check(
        EnvironmentName.development,
        _api,
        overrides: {
          ApiModule.community: _mock,
          ApiModule.cme: _mock,
          ApiModule.sessions: _mock,
          ApiModule.speakers: _mock,
        },
      );
      expect(_errorCodes(issues), isEmpty);
    });
  });

  group('files', () {
    for (final consumer in fileIdConsumerModules) {
      test('mock files with $consumer on the API is rejected', () {
        final issues = _check(
          EnvironmentName.development,
          _mock,
          overrides: {
            for (final m in identityModules) m: _api,
            consumer: _api,
          },
        );
        expect(_errorCodes(issues), {IssueCode.mixedModeFiles});
      });
    }

    test('the issue points at the files override when declared', () {
      final issues = _check(
        EnvironmentName.development,
        _api,
        overrides: {ApiModule.files: _mock},
      );
      expect(
        issues.singleWhere((i) => i.isError).path,
        'env.dataSourceOverrides.files',
      );
    });

    test('real identity always requires files on the API, because '
        'profile (identity group) consumes file IDs', () {
      final issues = _check(
        EnvironmentName.development,
        _api,
        overrides: {
          ApiModule.files: _mock,
          ApiModule.registration: _mock,
          ApiModule.community: _mock,
        },
      );
      expect(_errorCodes(issues), {IssueCode.mixedModeFiles});
      expect(issues.firstWhere((i) => i.isError).message, contains('profile'));
    });

    test('mock files with everything mock is allowed', () {
      expect(
        _errorCodes(
          _check(EnvironmentName.development, _mock, hasBaseUrl: false),
        ),
        isEmpty,
      );
    });
  });

  group('soft groups warn but do not fail', () {
    final cases = {
      'context': {ApiModule.events: _mock},
      'program': {ApiModule.speakers: _mock},
      'participation': {ApiModule.cme: _mock},
    };
    cases.forEach((group, overrides) {
      test('$group split', () {
        final issues = _check(
          EnvironmentName.development,
          _api,
          overrides: overrides,
        );
        expect(_errorCodes(issues), isEmpty);
        final warning = issues.single;
        expect(warning.code, IssueCode.mixedModeGroupSplit);
        expect(warning.isError, isFalse);
        expect(warning.message, contains(group));
      });
    });

    test('independent modules may switch alone', () {
      for (final module in [
        ApiModule.notifications,
        ApiModule.membership,
        ApiModule.community,
      ]) {
        expect(
          _check(EnvironmentName.development, _api, overrides: {module: _mock}),
          isEmpty,
          reason: '$module',
        );
      }
    });
  });

  group('production restrictions', () {
    test('api without overrides is valid', () {
      expect(_check(EnvironmentName.production, _api), isEmpty);
    });

    test('mock data source is rejected', () {
      final issues = _check(
        EnvironmentName.production,
        _mock,
        hasBaseUrl: false,
      );
      expect(_errorCodes(issues), {IssueCode.dataSourcePolicy});
      expect(issues.single.path, 'env.dataSource');
    });

    test('any override is rejected, including api values and an empty map', () {
      for (final overrides in [
        {ApiModule.community: _mock},
        {ApiModule.community: _api},
        <ApiModule, DataSourceMode>{},
      ]) {
        final issues = _check(
          EnvironmentName.production,
          _api,
          overrides: overrides,
        );
        expect(
          issues.where((i) => i.isError).map((i) => (i.path, i.code)),
          contains(('env.dataSourceOverrides', IssueCode.notAllowed)),
          reason: '$overrides',
        );
      }
    });

    test('a mock override in production reports policy and mixing', () {
      final issues = _check(
        EnvironmentName.production,
        _api,
        overrides: {ApiModule.authentication: _mock},
      );
      expect(_errorCodes(issues), {
        IssueCode.notAllowed,
        IssueCode.mixedModeIdentity,
      });
    });

    test('production without a base URL is rejected', () {
      final issues = _check(
        EnvironmentName.production,
        _api,
        hasBaseUrl: false,
      );
      expect(issues.single.code, IssueCode.required);
      expect(issues.single.path, 'env.apiBaseUrl');
    });
  });

  group('demo restrictions', () {
    test('mock without overrides is valid', () {
      expect(_check(EnvironmentName.demo, _mock, hasBaseUrl: false), isEmpty);
    });

    test('api data source is rejected', () {
      expect(_errorCodes(_check(EnvironmentName.demo, _api)), {
        IssueCode.dataSourcePolicy,
      });
    });

    test('any override is rejected', () {
      for (final overrides in [
        {ApiModule.community: _mock},
        <ApiModule, DataSourceMode>{},
      ]) {
        expect(
          _errorCodes(
            _check(
              EnvironmentName.demo,
              _mock,
              overrides: overrides,
              hasBaseUrl: false,
            ),
          ),
          {IssueCode.notAllowed},
        );
      }
    });

    test('an unused base URL in demo is only a warning', () {
      final issues = _check(EnvironmentName.demo, _mock);
      expect(issues.single.code, IssueCode.unused);
      expect(issues.single.isError, isFalse);
    });
  });

  group('every declared environment is validated', () {
    test('an invalid environment fails even if never selected', () {
      final json = fixture('spec_example.json');
      mutate(json, 'runtime.environments.development.dataSourceOverrides', {
        'authentication': 'mock',
      });
      expect(errorsOf(parseClientConfigJson(json)), [
        (
          'runtime.environments.development.dataSourceOverrides',
          IssueCode.mixedModeIdentity,
        ),
      ]);
    });
  });

  test('effectiveModes applies overrides over the default in module order', () {
    final modes = effectiveModes(_api, {
      ApiModule.files: _mock,
      ApiModule.bootstrap: _mock,
    });
    expect(modes.keys, ApiModule.values);
    expect(modes[ApiModule.bootstrap], _mock);
    expect(modes[ApiModule.files], _mock);
    expect(modes[ApiModule.events], _api);
  });
}
