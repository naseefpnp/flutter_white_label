// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'runtime.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RuntimeSettings _$RuntimeSettingsFromJson(Map<String, dynamic> json) =>
    _RuntimeSettings(
      environments: Environments.fromJson(
        json['environments'] as Map<String, dynamic>,
      ),
      branding: Branding.fromJson(json['branding'] as Map<String, dynamic>),
      localization: LocalizationConfig.fromJson(
        json['localization'] as Map<String, dynamic>,
      ),
      auth: AuthSettings.fromJson(json['auth'] as Map<String, dynamic>),
      features: json['features'] == null
          ? null
          : Features.fromJson(json['features'] as Map<String, dynamic>),
      navigation: NavigationConfig.fromJson(
        json['navigation'] as Map<String, dynamic>,
      ),
      workflows: WorkflowSelections.fromJson(
        json['workflows'] as Map<String, dynamic>,
      ),
      links: LegalLinks.fromJson(json['links'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RuntimeSettingsToJson(_RuntimeSettings instance) =>
    <String, dynamic>{
      'environments': instance.environments.toJson(),
      'branding': instance.branding.toJson(),
      'localization': instance.localization.toJson(),
      'auth': instance.auth.toJson(),
      'features': ?instance.features?.toJson(),
      'navigation': instance.navigation.toJson(),
      'workflows': instance.workflows.toJson(),
      'links': instance.links.toJson(),
    };

_LocalizationConfig _$LocalizationConfigFromJson(Map<String, dynamic> json) =>
    _LocalizationConfig(
      defaultLocale: json['defaultLocale'] as String,
      supportedLocales: (json['supportedLocales'] as List<dynamic>)
          .map((e) => e as String)
          .toList(),
    );

Map<String, dynamic> _$LocalizationConfigToJson(_LocalizationConfig instance) =>
    <String, dynamic>{
      'defaultLocale': instance.defaultLocale,
      'supportedLocales': instance.supportedLocales,
    };

_AuthSettings _$AuthSettingsFromJson(Map<String, dynamic> json) =>
    _AuthSettings(
      realms: (json['realms'] as List<dynamic>)
          .map((e) => $enumDecode(_$RealmEnumMap, e))
          .toList(),
      allowAnonymousBrowsing: json['allowAnonymousBrowsing'] as bool?,
      realmLabels: json['realmLabels'] == null
          ? null
          : RealmLabels.fromJson(json['realmLabels'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$AuthSettingsToJson(_AuthSettings instance) =>
    <String, dynamic>{
      'realms': instance.realms.map((e) => _$RealmEnumMap[e]!).toList(),
      'allowAnonymousBrowsing': ?instance.allowAnonymousBrowsing,
      'realmLabels': ?instance.realmLabels?.toJson(),
    };

const _$RealmEnumMap = {
  Realm.global: 'global',
  Realm.organization: 'organization',
};

_RealmLabels _$RealmLabelsFromJson(Map<String, dynamic> json) => _RealmLabels(
  global: (json['global'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
  organization: (json['organization'] as Map<String, dynamic>?)?.map(
    (k, e) => MapEntry(k, e as String),
  ),
);

Map<String, dynamic> _$RealmLabelsToJson(_RealmLabels instance) =>
    <String, dynamic>{
      'global': ?instance.global,
      'organization': ?instance.organization,
    };

_WorkflowSelections _$WorkflowSelectionsFromJson(Map<String, dynamic> json) =>
    _WorkflowSelections(
      dashboard: WorkflowSelection.fromJson(
        json['dashboard'] as Map<String, dynamic>,
      ),
      registration: json['registration'] == null
          ? null
          : WorkflowSelection.fromJson(
              json['registration'] as Map<String, dynamic>,
            ),
      eventDetails: WorkflowSelection.fromJson(
        json['eventDetails'] as Map<String, dynamic>,
      ),
      custom: (json['custom'] as List<dynamic>?)
          ?.map((e) => WorkflowSelection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$WorkflowSelectionsToJson(_WorkflowSelections instance) =>
    <String, dynamic>{
      'dashboard': instance.dashboard.toJson(),
      'registration': ?instance.registration?.toJson(),
      'eventDetails': instance.eventDetails.toJson(),
      'custom': ?instance.custom?.map((e) => e.toJson()).toList(),
    };

_WorkflowSelection _$WorkflowSelectionFromJson(Map<String, dynamic> json) =>
    _WorkflowSelection(
      id: json['id'] as String,
      params: json['params'] as Map<String, dynamic>,
    );

Map<String, dynamic> _$WorkflowSelectionToJson(_WorkflowSelection instance) =>
    <String, dynamic>{'id': instance.id, 'params': instance.params};

_LegalLinks _$LegalLinksFromJson(Map<String, dynamic> json) => _LegalLinks(
  privacyPolicyUrl: json['privacyPolicyUrl'] as String,
  termsUrl: json['termsUrl'] as String,
  supportEmail: json['supportEmail'] as String,
);

Map<String, dynamic> _$LegalLinksToJson(_LegalLinks instance) =>
    <String, dynamic>{
      'privacyPolicyUrl': instance.privacyPolicyUrl,
      'termsUrl': instance.termsUrl,
      'supportEmail': instance.supportEmail,
    };
