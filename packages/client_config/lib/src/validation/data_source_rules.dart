import 'package:client_config/src/keys.dart';
import 'package:client_config/src/models/environment.dart';
import 'package:client_config/src/validation/issue.dart';

/// The effective data source mode of every module, in [ApiModule] order:
/// the module's override if declared, else [dataSource].
Map<ApiModule, DataSourceMode> effectiveModes(
  DataSourceMode dataSource,
  Map<ApiModule, DataSourceMode>? overrides,
) => {
  for (final module in ApiModule.values)
    module: overrides?[module] ?? dataSource,
};

/// Environment and mixed mock/API rules (configuration spec §3.4, ADR-042,
/// mobile_architecture.md §7.4), shared by `client.json` environments and
/// the resolved `runtime.api`.
///
/// - [path] is the environment object (`runtime.environments.staging` or
///   `runtime.api`); [baseUrlKey] is `apiBaseUrl` or `baseUrl`.
/// - [overridesDeclared] is whether overrides are present at all (any
///   override, even `api`, is forbidden in `production` and `demo`).
/// - [unusedBaseUrlIsError]: an unused base URL is a warning in
///   `client.json` (D11) but an error in a resolved runtime config, which
///   never contains one.
void checkDataSourcePolicy({
  required EnvironmentName environment,
  required DataSourceMode dataSource,
  required Map<ApiModule, DataSourceMode>? overrides,
  required bool overridesDeclared,
  required bool hasBaseUrl,
  required String path,
  required String baseUrlKey,
  required bool unusedBaseUrlIsError,
  required List<ConfigIssue> issues,
}) {
  final dataSourcePath = JsonPath.property(path, 'dataSource');
  final overridesPath = JsonPath.property(path, 'dataSourceOverrides');
  // Where to report a mixed-mode problem: the overrides cause it if any.
  final mixPath = overridesDeclared ? overridesPath : dataSourcePath;

  switch (environment) {
    case EnvironmentName.production:
      if (dataSource != DataSourceMode.api) {
        issues.add(
          ConfigIssue.error(
            path: dataSourcePath,
            code: IssueCode.dataSourcePolicy,
            message:
                'The production environment must always use API data '
                'sources (dataSource: api).',
          ),
        );
      }
      if (overridesDeclared) {
        issues.add(
          ConfigIssue.error(
            path: overridesPath,
            code: IssueCode.notAllowed,
            message:
                'dataSourceOverrides are not allowed in production; every '
                'module uses the API.',
          ),
        );
      }
    case EnvironmentName.demo:
      if (dataSource != DataSourceMode.mock) {
        issues.add(
          ConfigIssue.error(
            path: dataSourcePath,
            code: IssueCode.dataSourcePolicy,
            message:
                'The demo environment must use mock data sources '
                '(dataSource: mock).',
          ),
        );
      }
      if (overridesDeclared) {
        issues.add(
          ConfigIssue.error(
            path: overridesPath,
            code: IssueCode.notAllowed,
            message:
                'dataSourceOverrides are not allowed in demo; every module '
                'uses mock data.',
          ),
        );
      }
    case EnvironmentName.development || EnvironmentName.staging:
      break;
  }

  final modes = effectiveModes(dataSource, overrides);
  String list(Iterable<ApiModule> modules) =>
      modules.map((m) => m.key).join(', ');
  List<ApiModule> using(DataSourceMode mode, Iterable<ApiModule> modules) => [
    for (final module in modules)
      if (modes[module] == mode) module,
  ];

  // Identity group: one mode; if mock, everything mock (mock tokens must
  // never reach a real API).
  final identityModes = {for (final m in identityModules) modes[m]};
  if (identityModes.length > 1) {
    issues.add(
      ConfigIssue.error(
        path: mixPath,
        code: IssueCode.mixedModeIdentity,
        message:
            'bootstrap, authentication and profile must use the same data '
            'source mode; mock: ${list(using(DataSourceMode.mock, identityModules))}; '
            'api: ${list(using(DataSourceMode.api, identityModules))}.',
      ),
    );
  } else if (identityModes.single == DataSourceMode.mock) {
    final api = using(DataSourceMode.api, ApiModule.values);
    if (api.isNotEmpty) {
      issues.add(
        ConfigIssue.error(
          path: mixPath,
          code: IssueCode.mixedModeIdentityMock,
          message:
              'With mock authentication every module must be mock: a real '
              'API cannot accept mock tokens, and mock tokens must never '
              'leave the device. Using api: ${list(api)}.',
        ),
      );
    }
  } else if (modes[ApiModule.files] == DataSourceMode.mock) {
    final consumers = using(DataSourceMode.api, fileIdConsumerModules);
    if (consumers.isNotEmpty) {
      issues.add(
        ConfigIssue.error(
          path: overrides?.containsKey(ApiModule.files) ?? false
              ? JsonPath.property(overridesPath, ApiModule.files.key)
              : mixPath,
          code: IssueCode.mixedModeFiles,
          message:
              'files must use the API because ${list(consumers)} use the '
              'API and accept file IDs; mock file IDs must never be sent to '
              'the API.',
        ),
      );
    }
  }

  for (final MapEntry(key: group, value: modules)
      in softDependencyGroups.entries) {
    if ({for (final m in modules) modes[m]}.length > 1) {
      issues.add(
        ConfigIssue.warning(
          path: mixPath,
          code: IssueCode.mixedModeGroupSplit,
          message:
              'The $group group (${list(modules)}) should switch between '
              'mock and API together; mock: '
              '${list(using(DataSourceMode.mock, modules))}. Effects across '
              'the boundary are not simulated.',
        ),
      );
    }
  }

  final anyApi = modes.values.contains(DataSourceMode.api);
  final baseUrlPath = JsonPath.property(path, baseUrlKey);
  if (anyApi && !hasBaseUrl) {
    issues.add(
      ConfigIssue.error(
        path: baseUrlPath,
        code: IssueCode.required,
        message:
            '$baseUrlKey is required because '
            '${list(using(DataSourceMode.api, ApiModule.values))} use the API.',
      ),
    );
  } else if (!anyApi && hasBaseUrl) {
    const message =
        'No module uses the API, so the base URL is unused; it is omitted '
        'from the resolved runtime configuration.';
    issues.add(
      unusedBaseUrlIsError
          ? ConfigIssue.error(
              path: baseUrlPath,
              code: IssueCode.notAllowed,
              message: message,
            )
          : ConfigIssue.warning(
              path: baseUrlPath,
              code: IssueCode.unused,
              message: message,
            ),
    );
  }
}
