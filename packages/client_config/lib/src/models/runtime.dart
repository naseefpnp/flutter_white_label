import 'package:client_config/src/models/branding.dart';
import 'package:client_config/src/models/environment.dart';
import 'package:client_config/src/models/features.dart';
import 'package:client_config/src/models/navigation.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

part 'runtime.freezed.dart';
part 'runtime.g.dart';

/// `runtime` as written in `client.json`. The bundled runtime config is the
/// resolved form of this section for one environment.
@freezed
abstract class RuntimeSettings with _$RuntimeSettings {
  const factory RuntimeSettings({
    required Environments environments,
    required Branding branding,
    required LocalizationConfig localization,
    required AuthSettings auth,
    Features? features,
    required NavigationConfig navigation,
    required WorkflowSelections workflows,
    required LegalLinks links,
  }) = _RuntimeSettings;

  factory RuntimeSettings.fromJson(Map<String, Object?> json) =>
      _$RuntimeSettingsFromJson(json);
}

/// `runtime.localization` (configuration spec §3.6).
@freezed
abstract class LocalizationConfig with _$LocalizationConfig {
  const factory LocalizationConfig({
    required String defaultLocale,
    required List<String> supportedLocales,
  }) = _LocalizationConfig;

  factory LocalizationConfig.fromJson(Map<String, Object?> json) =>
      _$LocalizationConfigFromJson(json);
}

/// Identity realms (ADR-005). Presentation only; the API is authoritative.
enum Realm { global, organization }

/// `runtime.auth` (configuration spec §3.7).
@freezed
abstract class AuthSettings with _$AuthSettings {
  const factory AuthSettings({
    required List<Realm> realms,
    bool? allowAnonymousBrowsing,
    RealmLabels? realmLabels,
  }) = _AuthSettings;

  factory AuthSettings.fromJson(Map<String, Object?> json) =>
      _$AuthSettingsFromJson(json);
}

@freezed
abstract class RealmLabels with _$RealmLabels {
  const factory RealmLabels({
    Map<String, String>? global,
    Map<String, String>? organization,
  }) = _RealmLabels;

  factory RealmLabels.fromJson(Map<String, Object?> json) =>
      _$RealmLabelsFromJson(json);
}

/// `runtime.workflows` (configuration spec §3.10).
@freezed
abstract class WorkflowSelections with _$WorkflowSelections {
  const factory WorkflowSelections({
    required WorkflowSelection dashboard,
    WorkflowSelection? registration,
    required WorkflowSelection eventDetails,
    List<WorkflowSelection>? custom,
  }) = _WorkflowSelections;

  factory WorkflowSelections.fromJson(Map<String, Object?> json) =>
      _$WorkflowSelectionsFromJson(json);
}

/// A selected workflow implementation and its parameters. Parameters stay
/// untyped until the workflow registry defines their schemas (ADR-029).
@freezed
abstract class WorkflowSelection with _$WorkflowSelection {
  const factory WorkflowSelection({
    required String id,
    required Map<String, Object?> params,
  }) = _WorkflowSelection;

  factory WorkflowSelection.fromJson(Map<String, Object?> json) =>
      _$WorkflowSelectionFromJson(json);
}

/// `runtime.links` (configuration spec §3.11).
@freezed
abstract class LegalLinks with _$LegalLinks {
  const factory LegalLinks({
    required String privacyPolicyUrl,
    required String termsUrl,
    required String supportEmail,
  }) = _LegalLinks;

  factory LegalLinks.fromJson(Map<String, Object?> json) =>
      _$LegalLinksFromJson(json);
}
