import 'package:client_config/src/keys.dart';
import 'package:client_config/src/models/client_config.dart';
import 'package:client_config/src/models/environment.dart';
import 'package:client_config/src/models/runtime_config.dart';
import 'package:client_config/src/resolution/defaults.dart';
import 'package:client_config/src/result.dart';
import 'package:client_config/src/runtime_config_io.dart';
import 'package:client_config/src/validated_client_config.dart';
import 'package:client_config/src/validation/data_source_rules.dart';
import 'package:client_config/src/validation/issue.dart';

/// The declared configuration of [environment], or null.
EnvironmentConfig? environmentConfig(
  ClientConfig config,
  EnvironmentName environment,
) {
  final environments = config.runtime.environments;
  return switch (environment) {
    EnvironmentName.demo => environments.demo,
    EnvironmentName.development => environments.development,
    EnvironmentName.staging => environments.staging,
    EnvironmentName.production => environments.production,
  };
}

/// Resolves the runtime configuration of one [environment] (ADR-028,
/// configuration spec §3.4 and §5).
///
/// Only a [ValidatedClientConfig] is accepted. The result contains the
/// selected environment only (as `runtime.api`), never `build` or other
/// environments, with every default applied; derived color roles are not
/// added (D7). An unused base URL is omitted (D11). Overrides are kept as
/// declared, in [ApiModule] order. The input is never modified.
///
/// The result is checked with [validateRuntimeConfig] before it is
/// returned, so a resolved configuration always passes the same checks the
/// app applies; if it did not, a failure is returned, never a partial
/// configuration. Identical inputs always give an equal result.
ConfigParseResult<RuntimeConfig> resolveRuntimeConfig(
  ValidatedClientConfig validated,
  EnvironmentName environment,
) {
  final config = validated.config;
  final selected = environmentConfig(config, environment);
  if (selected == null) {
    return ConfigParseFailure([
      ConfigIssue.error(
        path: 'runtime.environments.${environment.key}',
        code: IssueCode.environmentNotDeclared,
        message:
            'Environment "${environment.key}" is not declared in this '
            'configuration.',
      ),
    ]);
  }

  final declared = selected.dataSourceOverrides ?? const {};
  final overrides = {
    for (final module in ApiModule.values) module: ?declared[module],
  };
  final usesApi = effectiveModes(
    selected.dataSource,
    overrides,
  ).values.contains(DataSourceMode.api);

  final runtime = config.runtime;
  final resolved = RuntimeConfig(
    schemaVersion: config.schemaVersion,
    environment: environment,
    client: config.client,
    runtime: RuntimeSection(
      api: ApiSettings(
        dataSource: selected.dataSource,
        baseUrl: usesApi ? selected.apiBaseUrl : null,
        dataSourceOverrides: overrides,
      ),
      branding: resolveBranding(runtime.branding),
      localization: runtime.localization,
      auth: resolveAuth(runtime.auth),
      features: resolveFeatures(runtime.features, config.client.mode),
      navigation: runtime.navigation,
      workflows: resolveWorkflows(runtime.workflows),
      links: runtime.links,
    ),
  );

  return switch (validateRuntimeConfig(resolved)) {
    final ConfigParseSuccess<RuntimeConfig> success => success,
    ConfigParseFailure(:final issues) => ConfigParseFailure([
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message:
            'The resolved runtime configuration for "${environment.key}" '
            'failed validation; nothing was produced.',
      ),
      ...issues,
    ]),
  };
}
