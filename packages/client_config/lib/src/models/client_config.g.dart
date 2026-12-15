// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client_config.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientConfig _$ClientConfigFromJson(Map<String, dynamic> json) =>
    _ClientConfig(
      schemaVersion: json['schemaVersion'] as String,
      client: ClientInfo.fromJson(json['client'] as Map<String, dynamic>),
      build: BuildConfig.fromJson(json['build'] as Map<String, dynamic>),
      runtime: RuntimeSettings.fromJson(
        json['runtime'] as Map<String, dynamic>,
      ),
    );

Map<String, dynamic> _$ClientConfigToJson(_ClientConfig instance) =>
    <String, dynamic>{
      'schemaVersion': instance.schemaVersion,
      'client': instance.client.toJson(),
      'build': instance.build.toJson(),
      'runtime': instance.runtime.toJson(),
    };
