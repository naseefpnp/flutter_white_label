import 'package:client_config/src/keys.dart';
import 'package:client_config/src/models/branding.dart';
import 'package:client_config/src/models/client.dart';
import 'package:client_config/src/models/environment.dart';
import 'package:client_config/src/models/navigation.dart';
import 'package:client_config/src/models/runtime.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'runtime_config.freezed.dart';
part 'runtime_config.g.dart';

/// The resolved runtime configuration bundled into the app as
/// `assets/generated/runtime_config.json` (ADR-028).
///
/// Produced only by `resolveRuntimeConfig` from a validated configuration
/// for one environment, or read back with `parseRuntimeConfig`. Contains the
/// selected environment only and never the `build` section. Every documented
/// default is applied, so the app does not reimplement defaults; derived
/// color roles are deliberately not filled in (D7).
@freezed
abstract class RuntimeConfig with _$RuntimeConfig {
  const factory RuntimeConfig({
    required String schemaVersion,
    required EnvironmentName environment,
    required ClientInfo client,
    required RuntimeSection runtime,
  }) = _RuntimeConfig;

  factory RuntimeConfig.fromJson(Map<String, Object?> json) =>
      _$RuntimeConfigFromJson(json);
}

/// The resolved `runtime` section.
@freezed
abstract class RuntimeSection with _$RuntimeSection {
  const factory RuntimeSection({
    required ApiSettings api,
    required RuntimeBranding branding,
    required LocalizationConfig localization,
    required RuntimeAuth auth,
    required RuntimeFeatures features,
    required NavigationConfig navigation,
    required RuntimeWorkflows workflows,
    required LegalLinks links,
  }) = _RuntimeSection;

  factory RuntimeSection.fromJson(Map<String, Object?> json) =>
      _$RuntimeSectionFromJson(json);
}

/// The data source policy of the selected environment (`runtime.api`).
@freezed
abstract class ApiSettings with _$ApiSettings {
  const factory ApiSettings({
    required DataSourceMode dataSource,

    /// Present exactly when at least one module uses the API.
    String? baseUrl,

    /// The overrides as declared, in [ApiModule] order; empty when none.
    required Map<ApiModule, DataSourceMode> dataSourceOverrides,
  }) = _ApiSettings;

  const ApiSettings._();

  factory ApiSettings.fromJson(Map<String, Object?> json) =>
      _$ApiSettingsFromJson(json);

  /// The effective mode of [module]: its override, else [dataSource].
  DataSourceMode modeOf(ApiModule module) =>
      dataSourceOverrides[module] ?? dataSource;
}

@freezed
abstract class RuntimeBranding with _$RuntimeBranding {
  const factory RuntimeBranding({
    /// As declared: missing roles are derived by the design system (D7).
    required BrandColors colors,
    required RuntimeLogo logo,
    required RuntimeTypography typography,
    required RuntimeShape shape,
  }) = _RuntimeBranding;

  factory RuntimeBranding.fromJson(Map<String, Object?> json) =>
      _$RuntimeBrandingFromJson(json);
}

@freezed
abstract class RuntimeLogo with _$RuntimeLogo {
  const factory RuntimeLogo({
    required String primary,
    required String onPrimary,
  }) = _RuntimeLogo;

  factory RuntimeLogo.fromJson(Map<String, Object?> json) =>
      _$RuntimeLogoFromJson(json);
}

@freezed
abstract class RuntimeTypography with _$RuntimeTypography {
  const factory RuntimeTypography({
    /// Absent: the platform font is used.
    String? fontFamily,
    required List<BrandFont> fonts,
    required TypeScale scale,
  }) = _RuntimeTypography;

  factory RuntimeTypography.fromJson(Map<String, Object?> json) =>
      _$RuntimeTypographyFromJson(json);
}

@freezed
abstract class RuntimeShape with _$RuntimeShape {
  const factory RuntimeShape({required CornerRadius cornerRadius}) =
      _RuntimeShape;

  factory RuntimeShape.fromJson(Map<String, Object?> json) =>
      _$RuntimeShapeFromJson(json);
}

@freezed
abstract class RuntimeAuth with _$RuntimeAuth {
  const factory RuntimeAuth({
    required List<Realm> realms,
    required bool allowAnonymousBrowsing,
    RealmLabels? realmLabels,
  }) = _RuntimeAuth;

  factory RuntimeAuth.fromJson(Map<String, Object?> json) =>
      _$RuntimeAuthFromJson(json);
}

/// Every feature key, with its resolved state and options.
@freezed
abstract class RuntimeFeatures with _$RuntimeFeatures {
  const factory RuntimeFeatures({
    required RuntimeSessionsFeature sessions,
    required RuntimeToggleFeature speakers,
    required RuntimeToggleFeature registration,
    required RuntimeToggleFeature community,
    required RuntimeToggleFeature membership,
    required RuntimeCmeFeature cme,
    required RuntimeToggleFeature certificates,
    required RuntimeNotificationsFeature notifications,
    required RuntimeEventDirectoryFeature eventDirectory,
    required RuntimeToggleFeature myEvents,
  }) = _RuntimeFeatures;

  const RuntimeFeatures._();

  factory RuntimeFeatures.fromJson(Map<String, Object?> json) =>
      _$RuntimeFeaturesFromJson(json);

  bool isEnabled(FeatureKey key) => switch (key) {
    FeatureKey.sessions => sessions.enabled,
    FeatureKey.speakers => speakers.enabled,
    FeatureKey.registration => registration.enabled,
    FeatureKey.community => community.enabled,
    FeatureKey.membership => membership.enabled,
    FeatureKey.cme => cme.enabled,
    FeatureKey.certificates => certificates.enabled,
    FeatureKey.notifications => notifications.enabled,
    FeatureKey.eventDirectory => eventDirectory.enabled,
    FeatureKey.myEvents => myEvents.enabled,
  };
}

@freezed
abstract class RuntimeToggleFeature with _$RuntimeToggleFeature {
  const factory RuntimeToggleFeature({required bool enabled}) =
      _RuntimeToggleFeature;

  factory RuntimeToggleFeature.fromJson(Map<String, Object?> json) =>
      _$RuntimeToggleFeatureFromJson(json);
}

@freezed
abstract class RuntimeSessionsFeature with _$RuntimeSessionsFeature {
  const factory RuntimeSessionsFeature({
    required bool enabled,
    required RuntimeSessionsOptions options,
  }) = _RuntimeSessionsFeature;

  factory RuntimeSessionsFeature.fromJson(Map<String, Object?> json) =>
      _$RuntimeSessionsFeatureFromJson(json);
}

@freezed
abstract class RuntimeSessionsOptions with _$RuntimeSessionsOptions {
  const factory RuntimeSessionsOptions({
    required bool showTracks,
    required bool personalSchedule,
  }) = _RuntimeSessionsOptions;

  factory RuntimeSessionsOptions.fromJson(Map<String, Object?> json) =>
      _$RuntimeSessionsOptionsFromJson(json);
}

@freezed
abstract class RuntimeCmeFeature with _$RuntimeCmeFeature {
  const factory RuntimeCmeFeature({
    required bool enabled,
    required RuntimeCmeOptions options,
  }) = _RuntimeCmeFeature;

  factory RuntimeCmeFeature.fromJson(Map<String, Object?> json) =>
      _$RuntimeCmeFeatureFromJson(json);
}

@freezed
abstract class RuntimeCmeOptions with _$RuntimeCmeOptions {
  const factory RuntimeCmeOptions({required bool showTranscript}) =
      _RuntimeCmeOptions;

  factory RuntimeCmeOptions.fromJson(Map<String, Object?> json) =>
      _$RuntimeCmeOptionsFromJson(json);
}

@freezed
abstract class RuntimeNotificationsFeature with _$RuntimeNotificationsFeature {
  const factory RuntimeNotificationsFeature({
    required bool enabled,
    required RuntimeNotificationsOptions options,
  }) = _RuntimeNotificationsFeature;

  factory RuntimeNotificationsFeature.fromJson(Map<String, Object?> json) =>
      _$RuntimeNotificationsFeatureFromJson(json);
}

@freezed
abstract class RuntimeNotificationsOptions with _$RuntimeNotificationsOptions {
  const factory RuntimeNotificationsOptions({required bool inbox}) =
      _RuntimeNotificationsOptions;

  factory RuntimeNotificationsOptions.fromJson(Map<String, Object?> json) =>
      _$RuntimeNotificationsOptionsFromJson(json);
}

@freezed
abstract class RuntimeEventDirectoryFeature
    with _$RuntimeEventDirectoryFeature {
  const factory RuntimeEventDirectoryFeature({
    required bool enabled,
    required RuntimeEventDirectoryOptions options,
  }) = _RuntimeEventDirectoryFeature;

  factory RuntimeEventDirectoryFeature.fromJson(Map<String, Object?> json) =>
      _$RuntimeEventDirectoryFeatureFromJson(json);
}

@freezed
abstract class RuntimeEventDirectoryOptions
    with _$RuntimeEventDirectoryOptions {
  const factory RuntimeEventDirectoryOptions({required bool showPastEvents}) =
      _RuntimeEventDirectoryOptions;

  factory RuntimeEventDirectoryOptions.fromJson(Map<String, Object?> json) =>
      _$RuntimeEventDirectoryOptionsFromJson(json);
}

/// Workflow selections with `custom` always present (empty when none).
@freezed
abstract class RuntimeWorkflows with _$RuntimeWorkflows {
  const factory RuntimeWorkflows({
    required WorkflowSelection dashboard,
    WorkflowSelection? registration,
    required WorkflowSelection eventDetails,
    required List<WorkflowSelection> custom,
  }) = _RuntimeWorkflows;

  factory RuntimeWorkflows.fromJson(Map<String, Object?> json) =>
      _$RuntimeWorkflowsFromJson(json);
}
