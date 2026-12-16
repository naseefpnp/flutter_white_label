import 'package:client_config/src/keys.dart';
import 'package:client_config/src/models/build.dart';
import 'package:client_config/src/models/client.dart';
import 'package:client_config/src/models/environment.dart';
import 'package:client_config/src/models/runtime_config.dart';
import 'package:client_config/src/resolution/defaults.dart';
import 'package:client_config/src/resolution/resolver.dart';
import 'package:client_config/src/result.dart';
import 'package:client_config/src/validated_client_config.dart';
import 'package:client_config/src/validation/issue.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'build_target.freezed.dart';

/// Which program is built (ADR-041, mobile_architecture.md §7.1).
enum BuildVariant {
  /// No mock code in the program; every module uses the API.
  production,

  /// Mock registrations included; at least one module uses mock data.
  mock,
}

/// The Dart entrypoint of a build variant.
enum Entrypoint {
  production('lib/main.dart'),
  mock('lib/main_mock.dart');

  const Entrypoint(this.path);

  /// Path relative to the repository root, as passed to `--target`.
  final String path;
}

/// The store identity a build is installed with.
@freezed
abstract class AppIdentity with _$AppIdentity {
  const factory AppIdentity({
    required String androidApplicationId,
    required String iosBundleId,
    required String displayName,

    /// Whether launcher icons carry the "DEMO" band (demo identity only).
    required bool demoIconBadge,
  }) = _AppIdentity;
}

/// Build values calculated for one environment. Pure data: computing it
/// reads and writes no files; the CLI (Phase 1 step 7) uses it.
@freezed
abstract class BuildTarget with _$BuildTarget {
  const factory BuildTarget({
    required EnvironmentName environment,
    required BuildVariant variant,
    required Entrypoint entrypoint,
    required AppIdentity identity,
    required AppVersion version,
    required String splashBackgroundColor,
  }) = _BuildTarget;
}

/// Rule 1 — effective module modes → variant: every module on the API
/// selects the production variant; any mock module selects the mock
/// variant (C2: based on effective modes, not on the literal declaration).
BuildVariant buildVariantFor(Map<ApiModule, DataSourceMode> modes) =>
    ApiModule.values.every((module) => modes[module] == DataSourceMode.api)
    ? BuildVariant.production
    : BuildVariant.mock;

/// [buildVariantFor] the modes of a resolved runtime configuration.
BuildVariant buildVariantOf(RuntimeConfig config) => buildVariantFor({
  for (final module in ApiModule.values)
    module: config.runtime.api.modeOf(module),
});

/// Rule 2 — variant → entrypoint.
Entrypoint entrypointFor(BuildVariant variant) => switch (variant) {
  BuildVariant.production => Entrypoint.production,
  BuildVariant.mock => Entrypoint.mock,
};

/// Rule 3 — variant → app identity (C1): every mock-variant build uses the
/// demo identity, so a build containing mock code can never replace or
/// update the production app.
AppIdentity appIdentityFor(
  BuildVariant variant,
  ClientInfo client,
  BuildConfig build,
) => switch (variant) {
  BuildVariant.production => AppIdentity(
    androidApplicationId: build.android.applicationId,
    iosBundleId: build.ios.bundleId,
    displayName: client.displayName,
    demoIconBadge: false,
  ),
  BuildVariant.mock => AppIdentity(
    androidApplicationId: demoAndroidApplicationId(build),
    iosBundleId: demoIosBundleId(build),
    displayName: demoDisplayName(client, build),
    demoIconBadge: demoIconBadge(build),
  ),
};

/// Calculates the build values of [environment]: the runtime configuration
/// is resolved first (so the same rules and checks apply), then variant,
/// entrypoint and identity follow from it by the rules above. `production`
/// is additionally required to give the production variant.
ConfigParseResult<BuildTarget> resolveBuildTarget(
  ValidatedClientConfig validated,
  EnvironmentName environment,
) {
  final RuntimeConfig runtimeConfig;
  switch (resolveRuntimeConfig(validated, environment)) {
    case ConfigParseFailure(:final issues):
      return ConfigParseFailure(issues);
    case ConfigParseSuccess(:final value):
      runtimeConfig = value;
  }
  final variant = buildVariantOf(runtimeConfig);
  if (environment == EnvironmentName.production &&
      variant != BuildVariant.production) {
    // Unreachable for a validated configuration; never weakened.
    return ConfigParseFailure([
      const ConfigIssue.error(
        path: 'runtime.environments.production',
        code: IssueCode.dataSourcePolicy,
        message: 'The production environment can only build lib/main.dart.',
      ),
    ]);
  }
  final config = validated.config;
  return ConfigParseSuccess(
    BuildTarget(
      environment: environment,
      variant: variant,
      entrypoint: entrypointFor(variant),
      identity: appIdentityFor(variant, config.client, config.build),
      version: config.build.version,
      splashBackgroundColor: splashBackgroundColor(
        config.build,
        config.runtime.branding,
      ),
    ),
    const [],
  );
}
