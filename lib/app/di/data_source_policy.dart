import 'package:client_config/client_config.dart';

/// Which data source each API module uses (mobile_architecture.md §7.3).
///
/// Built once at startup from the validated runtime configuration: every
/// mode is the module's effective mode, `runtime.api.modeOf` (its override,
/// else `runtime.api.dataSource`). Nothing is configured separately and
/// nothing is inferred from the environment name. Immutable.
final class DataSourcePolicy {
  DataSourcePolicy._(this._modes)
    : mockModules = List.unmodifiable([
        for (final module in ApiModule.values)
          if (_modes[module] == DataSourceMode.mock) module,
      ]);

  /// The policy of [config].
  ///
  /// Defense in depth for the identity group (ADR-042, mobile_architecture.md
  /// §7.4), which `client_config` validation already enforces: `bootstrap`,
  /// `authentication` and `profile` share one mode, and if that mode is
  /// `mock` every module is `mock`, so mock identity or session state is
  /// never paired with a real API module. A configuration that breaks this
  /// can only come from code that skipped validation; it throws a
  /// [StateError] and is never repaired.
  factory DataSourcePolicy.fromRuntimeConfig(RuntimeConfig config) {
    final api = config.runtime.api;
    final modes = Map<ApiModule, DataSourceMode>.unmodifiable({
      for (final module in ApiModule.values) module: api.modeOf(module),
    });
    _assertIdentityGroup(modes);
    return DataSourcePolicy._(modes);
  }

  final Map<ApiModule, DataSourceMode> _modes;

  /// Modules that use mock data, in [ApiModule] order.
  final List<ApiModule> mockModules;

  /// The effective mode of [module].
  DataSourceMode modeOf(ApiModule module) => _modes[module]!;

  bool isApi(ApiModule module) => modeOf(module) == DataSourceMode.api;

  bool isMock(ApiModule module) => modeOf(module) == DataSourceMode.mock;

  bool get usesAnyMock => mockModules.isNotEmpty;

  bool get usesAnyApi => mockModules.length < ApiModule.values.length;

  static void _assertIdentityGroup(Map<ApiModule, DataSourceMode> modes) {
    final identity = {for (final module in identityModules) modes[module]};
    if (identity.length > 1) {
      throw StateError(
        'Invalid data source policy: the identity modules '
        '(${identityModules.map((m) => m.key).join(', ')}) must share one '
        'mode, found ${_describe(modes, identityModules)}.',
      );
    }
    final apiModules = [
      for (final module in ApiModule.values)
        if (modes[module] == DataSourceMode.api) module,
    ];
    if (identity.single == DataSourceMode.mock && apiModules.isNotEmpty) {
      throw StateError(
        'Invalid data source policy: mock identity cannot be combined with '
        'API modules (${apiModules.map((m) => m.key).join(', ')}); mock '
        'session state must never reach the real API.',
      );
    }
  }

  static String _describe(
    Map<ApiModule, DataSourceMode> modes,
    List<ApiModule> modules,
  ) => modules.map((m) => '${m.key}: ${modes[m]!.name}').join(', ');

  @override
  String toString() =>
      'DataSourcePolicy(mock: ${mockModules.map((m) => m.key).join(', ')})';
}
