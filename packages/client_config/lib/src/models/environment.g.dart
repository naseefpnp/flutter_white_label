// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'environment.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Environments _$EnvironmentsFromJson(
  Map<String, dynamic> json,
) => _Environments(
  demo: EnvironmentConfig.fromJson(json['demo'] as Map<String, dynamic>),
  development: json['development'] == null
      ? null
      : EnvironmentConfig.fromJson(json['development'] as Map<String, dynamic>),
  staging: json['staging'] == null
      ? null
      : EnvironmentConfig.fromJson(json['staging'] as Map<String, dynamic>),
  production: json['production'] == null
      ? null
      : EnvironmentConfig.fromJson(json['production'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EnvironmentsToJson(_Environments instance) =>
    <String, dynamic>{
      'demo': instance.demo.toJson(),
      'development': ?instance.development?.toJson(),
      'staging': ?instance.staging?.toJson(),
      'production': ?instance.production?.toJson(),
    };

_EnvironmentConfig _$EnvironmentConfigFromJson(Map<String, dynamic> json) =>
    _EnvironmentConfig(
      dataSource: $enumDecode(_$DataSourceModeEnumMap, json['dataSource']),
      apiBaseUrl: json['apiBaseUrl'] as String?,
      dataSourceOverrides:
          (json['dataSourceOverrides'] as Map<String, dynamic>?)?.map(
            (k, e) => MapEntry(
              $enumDecode(_$ApiModuleEnumMap, k),
              $enumDecode(_$DataSourceModeEnumMap, e),
            ),
          ),
    );

Map<String, dynamic> _$EnvironmentConfigToJson(_EnvironmentConfig instance) =>
    <String, dynamic>{
      'dataSource': _$DataSourceModeEnumMap[instance.dataSource]!,
      'apiBaseUrl': ?instance.apiBaseUrl,
      'dataSourceOverrides': ?instance.dataSourceOverrides?.map(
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
