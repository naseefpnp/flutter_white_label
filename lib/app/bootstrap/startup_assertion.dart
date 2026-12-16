import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';

/// The outcome of [checkVariantAgreement].
sealed class StartupAssertionResult {
  const StartupAssertionResult();
}

/// The configuration's effective variant is the compiled variant.
final class StartupAssertionPassed extends StartupAssertionResult {
  const StartupAssertionPassed();
}

/// The configuration does not match the compiled variant.
final class StartupAssertionFailed extends StartupAssertionResult {
  const StartupAssertionFailed(this.failure);

  final ConfigFailure failure;
}

/// The startup assertion (ADR-041; mobile_architecture.md §7.2 control 4;
/// configuration spec §5.3): the variant a validated runtime configuration
/// resolves to must be the variant this binary was compiled as.
///
/// The configuration's variant comes from its effective module modes
/// (`buildVariantOf`), never from the environment name:
/// - [compiled] `production` (`lib/main.dart`) requires every module to use
///   the API; any `mock` module is rejected.
/// - [compiled] `mock` (`lib/main_mock.dart`) requires at least one `mock`
///   module; an all-API configuration belongs to the production variant and
///   is rejected.
///
/// Takes only a [RuntimeConfigLoaded], so an unvalidated configuration
/// cannot reach it. Reads the configuration only.
StartupAssertionResult checkVariantAgreement(
  RuntimeConfigLoaded loaded,
  BuildVariant compiled,
) {
  final config = loaded.config;
  final configured = buildVariantOf(config);
  if (configured == compiled) {
    return const StartupAssertionPassed();
  }
  final mockModules = [
    for (final module in ApiModule.values)
      if (config.runtime.api.modeOf(module) == DataSourceMode.mock) module.key,
  ];
  final reason = switch (compiled) {
    BuildVariant.production =>
      'mock modules are not allowed in the production variant: '
          '${mockModules.join(', ')}',
    BuildVariant.mock =>
      'every module uses the API, so the configuration belongs to the '
          'production variant (lib/main.dart)',
  };
  return StartupAssertionFailed(
    ConfigFailure(
      kind: ConfigFailureKind.variantMismatch,
      summary:
          'This app was compiled as the ${compiled.name} variant, but the '
          'runtime configuration (environment '
          '"${config.environment.key}") resolves to the ${configured.name} '
          'variant: $reason.',
    ),
  );
}
