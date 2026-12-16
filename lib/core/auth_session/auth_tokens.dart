import 'package:json_annotation/json_annotation.dart';

part 'auth_tokens.g.dart';

/// The API's `AuthTokens` (api/authentication.md §4.2): the access and
/// refresh tokens of a session and their expiry times.
///
/// Owned by core (decision E-2) because the session layer refreshes and
/// stores tokens; the authentication feature (Phase 3) uses this type.
/// It is parsed in exactly one place, [AuthTokens.fromJson], for both API
/// responses and the stored session; `checked: true` turns any invalid
/// field into a `CheckedFromJsonException`.
///
/// Rules: `tokenType` is `Bearer`; both tokens are non-empty; times are
/// kept in UTC. Violations throw an [ArgumentError] naming the field, never
/// its value.
///
/// [toString] never shows a token.
@JsonSerializable()
final class AuthTokens {
  AuthTokens({
    required this.tokenType,
    required this.accessToken,
    required DateTime accessTokenExpiresAt,
    required this.refreshToken,
    required DateTime refreshTokenExpiresAt,
  }) : accessTokenExpiresAt = accessTokenExpiresAt.toUtc(),
       refreshTokenExpiresAt = refreshTokenExpiresAt.toUtc() {
    if (tokenType != bearer) {
      throw ArgumentError('must be "$bearer"', 'tokenType');
    }
    if (accessToken.isEmpty) {
      throw ArgumentError('must not be empty', 'accessToken');
    }
    if (refreshToken.isEmpty) {
      throw ArgumentError('must not be empty', 'refreshToken');
    }
  }

  factory AuthTokens.fromJson(Map<String, Object?> json) =>
      _$AuthTokensFromJson(json);

  /// The only token type the API issues.
  static const String bearer = 'Bearer';

  final String tokenType;

  /// Opaque; sent as `Authorization: Bearer <accessToken>`.
  final String accessToken;
  final DateTime accessTokenExpiresAt;

  /// Opaque; kept only in memory and secure storage.
  final String refreshToken;
  final DateTime refreshTokenExpiresAt;

  Map<String, Object?> toJson() => _$AuthTokensToJson(this);

  @override
  bool operator ==(Object other) =>
      other is AuthTokens &&
      other.tokenType == tokenType &&
      other.accessToken == accessToken &&
      other.accessTokenExpiresAt == accessTokenExpiresAt &&
      other.refreshToken == refreshToken &&
      other.refreshTokenExpiresAt == refreshTokenExpiresAt;

  @override
  int get hashCode => Object.hash(
    AuthTokens,
    tokenType,
    accessToken,
    accessTokenExpiresAt,
    refreshToken,
    refreshTokenExpiresAt,
  );

  @override
  String toString() =>
      'AuthTokens(accessTokenExpiresAt: '
      '${accessTokenExpiresAt.toIso8601String()}, refreshTokenExpiresAt: '
      '${refreshTokenExpiresAt.toIso8601String()})';
}
