import 'package:freezed_annotation/freezed_annotation.dart';

part 'features.freezed.dart';
part 'features.g.dart';

/// `runtime.features` (configuration spec §3.8). Unlisted features take
/// defaults during resolution. Options are typed per feature.
@freezed
abstract class Features with _$Features {
  const factory Features({
    SessionsFeature? sessions,
    ToggleFeature? speakers,
    ToggleFeature? registration,
    ToggleFeature? community,
    ToggleFeature? membership,
    CmeFeature? cme,
    ToggleFeature? certificates,
    NotificationsFeature? notifications,
    EventDirectoryFeature? eventDirectory,
    ToggleFeature? myEvents,
  }) = _Features;

  factory Features.fromJson(Map<String, Object?> json) =>
      _$FeaturesFromJson(json);
}

/// A feature without options (`options` may only be an empty object).
@freezed
abstract class ToggleFeature with _$ToggleFeature {
  const factory ToggleFeature({required bool enabled}) = _ToggleFeature;

  factory ToggleFeature.fromJson(Map<String, Object?> json) =>
      _$ToggleFeatureFromJson(json);
}

@freezed
abstract class SessionsFeature with _$SessionsFeature {
  const factory SessionsFeature({
    required bool enabled,
    SessionsOptions? options,
  }) = _SessionsFeature;

  factory SessionsFeature.fromJson(Map<String, Object?> json) =>
      _$SessionsFeatureFromJson(json);
}

@freezed
abstract class SessionsOptions with _$SessionsOptions {
  const factory SessionsOptions({bool? showTracks, bool? personalSchedule}) =
      _SessionsOptions;

  factory SessionsOptions.fromJson(Map<String, Object?> json) =>
      _$SessionsOptionsFromJson(json);
}

@freezed
abstract class CmeFeature with _$CmeFeature {
  const factory CmeFeature({required bool enabled, CmeOptions? options}) =
      _CmeFeature;

  factory CmeFeature.fromJson(Map<String, Object?> json) =>
      _$CmeFeatureFromJson(json);
}

@freezed
abstract class CmeOptions with _$CmeOptions {
  const factory CmeOptions({bool? showTranscript}) = _CmeOptions;

  factory CmeOptions.fromJson(Map<String, Object?> json) =>
      _$CmeOptionsFromJson(json);
}

@freezed
abstract class NotificationsFeature with _$NotificationsFeature {
  const factory NotificationsFeature({
    required bool enabled,
    NotificationsOptions? options,
  }) = _NotificationsFeature;

  factory NotificationsFeature.fromJson(Map<String, Object?> json) =>
      _$NotificationsFeatureFromJson(json);
}

@freezed
abstract class NotificationsOptions with _$NotificationsOptions {
  const factory NotificationsOptions({bool? inbox}) = _NotificationsOptions;

  factory NotificationsOptions.fromJson(Map<String, Object?> json) =>
      _$NotificationsOptionsFromJson(json);
}

@freezed
abstract class EventDirectoryFeature with _$EventDirectoryFeature {
  const factory EventDirectoryFeature({
    required bool enabled,
    EventDirectoryOptions? options,
  }) = _EventDirectoryFeature;

  factory EventDirectoryFeature.fromJson(Map<String, Object?> json) =>
      _$EventDirectoryFeatureFromJson(json);
}

@freezed
abstract class EventDirectoryOptions with _$EventDirectoryOptions {
  const factory EventDirectoryOptions({bool? showPastEvents}) =
      _EventDirectoryOptions;

  factory EventDirectoryOptions.fromJson(Map<String, Object?> json) =>
      _$EventDirectoryOptionsFromJson(json);
}
