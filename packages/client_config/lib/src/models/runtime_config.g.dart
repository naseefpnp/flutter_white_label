// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'runtime_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_RuntimeConfig _$RuntimeConfigFromJson(Map<String, dynamic> json) =>
    _RuntimeConfig(
      schemaVersion: json['schemaVersion'] as String,
      environment: $enumDecode(_$EnvironmentNameEnumMap, json['environment']),
      client: ClientInfo.fromJson(json['client'] as Map<String, dynamic>),
      runtime: RuntimeSection.fromJson(json['runtime'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RuntimeConfigToJson(_RuntimeConfig instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'environment': _$EnvironmentNameEnumMap[instance.environment]!,
      'client': instance.client.toJson(),
      'runtime': instance.runtime.toJson(),
    };

const _$EnvironmentNameEnumMap = {
  EnvironmentName.demo: 'demo',
  EnvironmentName.development: 'development',
  EnvironmentName.staging: 'staging',
  EnvironmentName.production: 'production',
};

_RuntimeSection _$RuntimeSectionFromJson(
  Map<String, dynamic> json,
) => _RuntimeSection(
  api: ApiSettings.fromJson(json['api'] as Map<String, dynamic>),
  branding: RuntimeBranding.fromJson(json['branding'] as Map<String, dynamic>),
  localization: LocalizationConfig.fromJson(
    json['localization'] as Map<String, dynamic>,
  ),
  auth: RuntimeAuth.fromJson(json['auth'] as Map<String, dynamic>),
  features: RuntimeFeatures.fromJson(json['features'] as Map<String, dynamic>),
  navigation: NavigationConfig.fromJson(
    json['navigation'] as Map<String, dynamic>,
  ),
  workflows: RuntimeWorkflows.fromJson(
    json['workflows'] as Map<String, dynamic>,
  ),
  links: LegalLinks.fromJson(json['links'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RuntimeSectionToJson(_RuntimeSection instance) =>
    <String, dynamic>{
      'api': instance.api.toJson(),
      'branding': instance.branding.toJson(),
      'localization': instance.localization.toJson(),
      'auth': instance.auth.toJson(),
      'features': instance.features.toJson(),
      'navigation': instance.navigation.toJson(),
      'workflows': instance.workflows.toJson(),
      'links': instance.links.toJson(),
    };

_ApiSettings _$ApiSettingsFromJson(Map<String, dynamic> json) => _ApiSettings(
  dataSource: $enumDecode(_$DataSourceModeEnumMap, json['dataSource']),
  baseUrl: json['baseUrl'] as String?,
  dataSourceOverrides: (json['dataSourceOverrides'] as Map<String, dynamic>)
      .map(
        (k, e) => MapEntry(
          $enumDecode(_$ApiModuleEnumMap, k),
          $enumDecode(_$DataSourceModeEnumMap, e),
        ),
      ),
);

Map<String, dynamic> _$ApiSettingsToJson(_ApiSettings instance) =>
    <String, dynamic>{
      'dataSource': _$DataSourceModeEnumMap[instance.dataSource]!,
      'baseUrl': ?instance.baseUrl,
      'dataSourceOverrides': instance.dataSourceOverrides.map(
        (k, e) => MapEntry(_$ApiModuleEnumMap[k]!, _$DataSourceModeEnumMap[e]!),
      ),
    };

const _$DataSourceModeEnumMap = {
  DataSourceMode.mock: 'mock',
  DataSourceMode.api: 'api',
};

const _$ApiModuleEnumMap = {
  ApiModule.bootstrap: 'bootstrap',
  ApiModule.authentication: 'authentication',
  ApiModule.profile: 'profile',
  ApiModule.organizations: 'organizations',
  ApiModule.events: 'events',
  ApiModule.registration: 'registration',
  ApiModule.sessions: 'sessions',
  ApiModule.speakers: 'speakers',
  ApiModule.community: 'community',
  ApiModule.membership: 'membership',
  ApiModule.cme: 'cme',
  ApiModule.certificates: 'certificates',
  ApiModule.notifications: 'notifications',
  ApiModule.files: 'files',
};

_RuntimeBranding _$RuntimeBrandingFromJson(Map<String, dynamic> json) =>
    _RuntimeBranding(
      colors: BrandColors.fromJson(json['colors'] as Map<String, dynamic>),
      logo: RuntimeLogo.fromJson(json['logo'] as Map<String, dynamic>),
      typography: RuntimeTypography.fromJson(
        json['typography'] as Map<String, dynamic>,
      ),
      shape: RuntimeShape.fromJson(json['shape'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$RuntimeBrandingToJson(_RuntimeBranding instance) =>
    <String, dynamic>{
      'colors': instance.colors.toJson(),
      'logo': instance.logo.toJson(),
      'typography': instance.typography.toJson(),
      'shape': instance.shape.toJson(),
    };

_RuntimeLogo _$RuntimeLogoFromJson(Map<String, dynamic> json) => _RuntimeLogo(
  primary: json['primary'] as String,
  onPrimary: json['onPrimary'] as String,
);

Map<String, dynamic> _$RuntimeLogoToJson(_RuntimeLogo instance) =>
    <String, dynamic>{
      'primary': instance.primary,
      'onPrimary': instance.onPrimary,
    };

_RuntimeTypography _$RuntimeTypographyFromJson(Map<String, dynamic> json) =>
    _RuntimeTypography(
      fontFamily: json['fontFamily'] as String?,
      fonts: (json['fonts'] as List<dynamic>)
          .map((e) => BrandFont.fromJson(e as Map<String, dynamic>))
          .toList(),
      scale: $enumDecode(_$TypeScaleEnumMap, json['scale']),
    );

Map<String, dynamic> _$RuntimeTypographyToJson(_RuntimeTypography instance) =>
    <String, dynamic>{
      'fontFamily': ?instance.fontFamily,
      'fonts': instance.fonts.map((e) => e.toJson()).toList(),
      'scale': _$TypeScaleEnumMap[instance.scale]!,
    };

const _$TypeScaleEnumMap = {
  TypeScale.compact: 'compact',
  TypeScale.standard: 'default',
  TypeScale.large: 'large',
};

_RuntimeShape _$RuntimeShapeFromJson(Map<String, dynamic> json) =>
    _RuntimeShape(
      cornerRadius: $enumDecode(_$CornerRadiusEnumMap, json['cornerRadius']),
    );

Map<String, dynamic> _$RuntimeShapeToJson(_RuntimeShape instance) =>
    <String, dynamic>{
      'cornerRadius': _$CornerRadiusEnumMap[instance.cornerRadius]!,
    };

const _$CornerRadiusEnumMap = {
  CornerRadius.none: 'none',
  CornerRadius.small: 'small',
  CornerRadius.medium: 'medium',
  CornerRadius.large: 'large',
};

_RuntimeAuth _$RuntimeAuthFromJson(Map<String, dynamic> json) => _RuntimeAuth(
  realms: (json['realms'] as List<dynamic>)
      .map((e) => $enumDecode(_$RealmEnumMap, e))
      .toList(),
  allowAnonymousBrowsing: json['allowAnonymousBrowsing'] as bool,
  realmLabels: json['realmLabels'] == null
      ? null
      : RealmLabels.fromJson(json['realmLabels'] as Map<String, dynamic>),
);

Map<String, dynamic> _$RuntimeAuthToJson(_RuntimeAuth instance) =>
    <String, dynamic>{
      'realms': instance.realms.map((e) => _$RealmEnumMap[e]!).toList(),
      'allowAnonymousBrowsing': instance.allowAnonymousBrowsing,
      'realmLabels': ?instance.realmLabels?.toJson(),
    };

const _$RealmEnumMap = {
  Realm.global: 'global',
  Realm.organization: 'organization',
};

_RuntimeFeatures _$RuntimeFeaturesFromJson(Map<String, dynamic> json) =>
    _RuntimeFeatures(
      sessions: RuntimeSessionsFeature.fromJson(
        json['sessions'] as Map<String, dynamic>,
      ),
      speakers: RuntimeToggleFeature.fromJson(
        json['speakers'] as Map<String, dynamic>,
      ),
      registration: RuntimeToggleFeature.fromJson(
        json['registration'] as Map<String, dynamic>,
      ),
      community: RuntimeToggleFeature.fromJson(
        json['community'] as Map<String, dynamic>,
      ),
      membership: RuntimeToggleFeature.fromJson(
        json['membership'] as Map<String, dynamic>,
      ),
      cme: RuntimeCmeFeature.fromJson(json['cme'] as Map<String, dynamic>),
      certificates: RuntimeToggleFeature.fromJson(
        json['certificates'] as Map<String, dynamic>,
      ),
      notifications: RuntimeNotificationsFeature.fromJson(
        json['notifications'] as Map<String, dynamic>,
      ),
      eventDirectory: RuntimeEventDirectoryFeature.fromJson(
        json['eventDirectory'] as Map<String, dynamic>,
      ),
      myEvents: RuntimeToggleFeature.fromJson(
        json['myEvents'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$RuntimeFeaturesToJson(_RuntimeFeatures instance) =>
    <String, dynamic>{
      'sessions': instance.sessions.toJson(),
      'speakers': instance.speakers.toJson(),
      'registration': instance.registration.toJson(),
      'community': instance.community.toJson(),
      'membership': instance.membership.toJson(),
      'cme': instance.cme.toJson(),
      'certificates': instance.certificates.toJson(),
      'notifications': instance.notifications.toJson(),
      'eventDirectory': instance.eventDirectory.toJson(),
      'myEvents': instance.myEvents.toJson(),
    };

_RuntimeToggleFeature _$RuntimeToggleFeatureFromJson(
  Map<String, dynamic> json,
) => _RuntimeToggleFeature(enabled: json['enabled'] as bool);

Map<String, dynamic> _$RuntimeToggleFeatureToJson(
  _RuntimeToggleFeature instance,
) => <String, dynamic>{'enabled': instance.enabled};

_RuntimeSessionsFeature _$RuntimeSessionsFeatureFromJson(
  Map<String, dynamic> json,
) => _RuntimeSessionsFeature(
  enabled: json['enabled'] as bool,
  options: RuntimeSessionsOptions.fromJson(
    json['options'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$RuntimeSessionsFeatureToJson(
  _RuntimeSessionsFeature instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'options': instance.options.toJson(),
};

_RuntimeSessionsOptions _$RuntimeSessionsOptionsFromJson(
  Map<String, dynamic> json,
) => _RuntimeSessionsOptions(
  showTracks: json['showTracks'] as bool,
  personalSchedule: json['personalSchedule'] as bool,
);

Map<String, dynamic> _$RuntimeSessionsOptionsToJson(
  _RuntimeSessionsOptions instance,
) => <String, dynamic>{
  'showTracks': instance.showTracks,
  'personalSchedule': instance.personalSchedule,
};

_RuntimeCmeFeature _$RuntimeCmeFeatureFromJson(Map<String, dynamic> json) =>
    _RuntimeCmeFeature(
      enabled: json['enabled'] as bool,
      options: RuntimeCmeOptions.fromJson(
        json['options'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$RuntimeCmeFeatureToJson(_RuntimeCmeFeature instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'options': instance.options.toJson(),
    };

_RuntimeCmeOptions _$RuntimeCmeOptionsFromJson(Map<String, dynamic> json) =>
    _RuntimeCmeOptions(showTranscript: json['showTranscript'] as bool);

Map<String, dynamic> _$RuntimeCmeOptionsToJson(_RuntimeCmeOptions instance) =>
    <String, dynamic>{'showTranscript': instance.showTranscript};

_RuntimeNotificationsFeature _$RuntimeNotificationsFeatureFromJson(
  Map<String, dynamic> json,
) => _RuntimeNotificationsFeature(
  enabled: json['enabled'] as bool,
  options: RuntimeNotificationsOptions.fromJson(
    json['options'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$RuntimeNotificationsFeatureToJson(
  _RuntimeNotificationsFeature instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'options': instance.options.toJson(),
};

_RuntimeNotificationsOptions _$RuntimeNotificationsOptionsFromJson(
  Map<String, dynamic> json,
) => _RuntimeNotificationsOptions(inbox: json['inbox'] as bool);

Map<String, dynamic> _$RuntimeNotificationsOptionsToJson(
  _RuntimeNotificationsOptions instance,
) => <String, dynamic>{'inbox': instance.inbox};

_RuntimeEventDirectoryFeature _$RuntimeEventDirectoryFeatureFromJson(
  Map<String, dynamic> json,
) => _RuntimeEventDirectoryFeature(
  enabled: json['enabled'] as bool,
  options: RuntimeEventDirectoryOptions.fromJson(
    json['options'] as Map<String, dynamic>,
  ),
);

Map<String, dynamic> _$RuntimeEventDirectoryFeatureToJson(
  _RuntimeEventDirectoryFeature instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'options': instance.options.toJson(),
};

_RuntimeEventDirectoryOptions _$RuntimeEventDirectoryOptionsFromJson(
  Map<String, dynamic> json,
) => _RuntimeEventDirectoryOptions(
  showPastEvents: json['showPastEvents'] as bool,
);

Map<String, dynamic> _$RuntimeEventDirectoryOptionsToJson(
  _RuntimeEventDirectoryOptions instance,
) => <String, dynamic>{'showPastEvents': instance.showPastEvents};

_RuntimeWorkflows _$RuntimeWorkflowsFromJson(Map<String, dynamic> json) =>
    _RuntimeWorkflows(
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
      custom: (json['custom'] as List<dynamic>)
          .map((e) => WorkflowSelection.fromJson(e as Map<String, dynamic>))
          .toList(),
    );

Map<String, dynamic> _$RuntimeWorkflowsToJson(_RuntimeWorkflows instance) =>
    <String, dynamic>{
      'dashboard': instance.dashboard.toJson(),
      'registration': ?instance.registration?.toJson(),
      'eventDetails': instance.eventDetails.toJson(),
      'custom': instance.custom.map((e) => e.toJson()).toList(),
    };
