// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'features.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Features _$FeaturesFromJson(Map<String, dynamic> json) => _Features(
  sessions: json['sessions'] == null
      ? null
      : SessionsFeature.fromJson(json['sessions'] as Map<String, dynamic>),
  speakers: json['speakers'] == null
      ? null
      : ToggleFeature.fromJson(json['speakers'] as Map<String, dynamic>),
  registration: json['registration'] == null
      ? null
      : ToggleFeature.fromJson(json['registration'] as Map<String, dynamic>),
  community: json['community'] == null
      ? null
      : ToggleFeature.fromJson(json['community'] as Map<String, dynamic>),
  membership: json['membership'] == null
      ? null
      : ToggleFeature.fromJson(json['membership'] as Map<String, dynamic>),
  cme: json['cme'] == null
      ? null
      : CmeFeature.fromJson(json['cme'] as Map<String, dynamic>),
  certificates: json['certificates'] == null
      ? null
      : ToggleFeature.fromJson(json['certificates'] as Map<String, dynamic>),
  notifications: json['notifications'] == null
      ? null
      : NotificationsFeature.fromJson(
          json['notifications'] as Map<String, dynamic>,
        ),
  eventDirectory: json['eventDirectory'] == null
      ? null
      : EventDirectoryFeature.fromJson(
          json['eventDirectory'] as Map<String, dynamic>,
        ),
  myEvents: json['myEvents'] == null
      ? null
      : ToggleFeature.fromJson(json['myEvents'] as Map<String, dynamic>),
);

Map<String, dynamic> _$FeaturesToJson(_Features instance) => <String, dynamic>{
  'sessions': ?instance.sessions?.toJson(),
  'speakers': ?instance.speakers?.toJson(),
  'registration': ?instance.registration?.toJson(),
  'community': ?instance.community?.toJson(),
  'membership': ?instance.membership?.toJson(),
  'cme': ?instance.cme?.toJson(),
  'certificates': ?instance.certificates?.toJson(),
  'notifications': ?instance.notifications?.toJson(),
  'eventDirectory': ?instance.eventDirectory?.toJson(),
  'myEvents': ?instance.myEvents?.toJson(),
};

_ToggleFeature _$ToggleFeatureFromJson(Map<String, dynamic> json) =>
    _ToggleFeature(enabled: json['enabled'] as bool);

Map<String, dynamic> _$ToggleFeatureToJson(_ToggleFeature instance) =>
    <String, dynamic>{'enabled': instance.enabled};

_SessionsFeature _$SessionsFeatureFromJson(Map<String, dynamic> json) =>
    _SessionsFeature(
      enabled: json['enabled'] as bool,
      options: json['options'] == null
          ? null
          : SessionsOptions.fromJson(json['options'] as Map<String, dynamic>),
    );

Map<String, dynamic> _$SessionsFeatureToJson(_SessionsFeature instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'options': ?instance.options?.toJson(),
    };

_SessionsOptions _$SessionsOptionsFromJson(Map<String, dynamic> json) =>
    _SessionsOptions(
      showTracks: json['showTracks'] as bool?,
      personalSchedule: json['personalSchedule'] as bool?,
    );

Map<String, dynamic> _$SessionsOptionsToJson(_SessionsOptions instance) =>
    <String, dynamic>{
      'showTracks': ?instance.showTracks,
      'personalSchedule': ?instance.personalSchedule,
    };

_CmeFeature _$CmeFeatureFromJson(Map<String, dynamic> json) => _CmeFeature(
  enabled: json['enabled'] as bool,
  options: json['options'] == null
      ? null
      : CmeOptions.fromJson(json['options'] as Map<String, dynamic>),
);

Map<String, dynamic> _$CmeFeatureToJson(_CmeFeature instance) =>
    <String, dynamic>{
      'enabled': instance.enabled,
      'options': ?instance.options?.toJson(),
    };

_CmeOptions _$CmeOptionsFromJson(Map<String, dynamic> json) =>
    _CmeOptions(showTranscript: json['showTranscript'] as bool?);

Map<String, dynamic> _$CmeOptionsToJson(_CmeOptions instance) =>
    <String, dynamic>{'showTranscript': ?instance.showTranscript};

_NotificationsFeature _$NotificationsFeatureFromJson(
  Map<String, dynamic> json,
) => _NotificationsFeature(
  enabled: json['enabled'] as bool,
  options: json['options'] == null
      ? null
      : NotificationsOptions.fromJson(json['options'] as Map<String, dynamic>),
);

Map<String, dynamic> _$NotificationsFeatureToJson(
  _NotificationsFeature instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'options': ?instance.options?.toJson(),
};

_NotificationsOptions _$NotificationsOptionsFromJson(
  Map<String, dynamic> json,
) => _NotificationsOptions(inbox: json['inbox'] as bool?);

Map<String, dynamic> _$NotificationsOptionsToJson(
  _NotificationsOptions instance,
) => <String, dynamic>{'inbox': ?instance.inbox};

_EventDirectoryFeature _$EventDirectoryFeatureFromJson(
  Map<String, dynamic> json,
) => _EventDirectoryFeature(
  enabled: json['enabled'] as bool,
  options: json['options'] == null
      ? null
      : EventDirectoryOptions.fromJson(json['options'] as Map<String, dynamic>),
);

Map<String, dynamic> _$EventDirectoryFeatureToJson(
  _EventDirectoryFeature instance,
) => <String, dynamic>{
  'enabled': instance.enabled,
  'options': ?instance.options?.toJson(),
};

_EventDirectoryOptions _$EventDirectoryOptionsFromJson(
  Map<String, dynamic> json,
) => _EventDirectoryOptions(showPastEvents: json['showPastEvents'] as bool?);

Map<String, dynamic> _$EventDirectoryOptionsToJson(
  _EventDirectoryOptions instance,
) => <String, dynamic>{'showPastEvents': ?instance.showPastEvents};
