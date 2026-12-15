import 'package:freezed_annotation/freezed_annotation.dart';

part 'client.freezed.dart';
part 'client.g.dart';

/// Application mode (configuration spec §3.2).
enum AppMode { event, organization }

/// `client`: identity of the client application (configuration spec §3.2).
///
/// A client application is not an organization (ADR-045): one organization
/// may own several client applications.
@freezed
abstract class ClientInfo with _$ClientInfo {
  const factory ClientInfo({
    required String id,
    required String displayName,
    required AppMode mode,
    required String organizationId,
    String? eventId,
  }) = _ClientInfo;

  factory ClientInfo.fromJson(Map<String, Object?> json) =>
      _$ClientInfoFromJson(json);
}
