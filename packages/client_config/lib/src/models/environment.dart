import 'package:client_config/src/keys.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'environment.freezed.dart';
part 'environment.g.dart';

/// Data source of a module (ADR-035).
enum DataSourceMode { mock, api }

/// `runtime.environments` (configuration spec §3.4). `demo` is required.
@freezed
abstract class Environments with _$Environments {
  const factory Environments({
    required EnvironmentConfig demo,
    EnvironmentConfig? development,
    EnvironmentConfig? staging,
    EnvironmentConfig? production,
  }) = _Environments;

  factory Environments.fromJson(Map<String, Object?> json) =>
      _$EnvironmentsFromJson(json);
}

/// One environment: default data source, optional API origin and per-module
/// overrides keyed by [ApiModule].
@freezed
abstract class EnvironmentConfig with _$EnvironmentConfig {
  const factory EnvironmentConfig({
    required DataSourceMode dataSource,
    String? apiBaseUrl,
    Map<ApiModule, DataSourceMode>? dataSourceOverrides,
  }) = _EnvironmentConfig;

  factory EnvironmentConfig.fromJson(Map<String, Object?> json) =>
      _$EnvironmentConfigFromJson(json);
}
