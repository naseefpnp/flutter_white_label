// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'client.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_ClientInfo _$ClientInfoFromJson(Map<String, dynamic> json) => _ClientInfo(
  id: json['id'] as String,
  displayName: json['displayName'] as String,
  mode: $enumDecode(_$AppModeEnumMap, json['mode']),
  organizationId: json['organizationId'] as String,
  eventId: json['eventId'] as String?,
);

Map<String, dynamic> _$ClientInfoToJson(_ClientInfo instance) =>
    <String, dynamic>{
      'id': instance.id,
      'displayName': instance.displayName,
      'mode': _$AppModeEnumMap[instance.mode]!,
      'organizationId': instance.organizationId,
      'eventId': ?instance.eventId,
    };

const _$AppModeEnumMap = {
  AppMode.event: 'event',
  AppMode.organization: 'organization',
};
