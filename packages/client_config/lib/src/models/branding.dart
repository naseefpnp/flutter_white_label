import 'package:freezed_annotation/freezed_annotation.dart';

part 'branding.freezed.dart';
part 'branding.g.dart';

/// `runtime.branding` (configuration spec §3.5).
///
/// Names avoid Flutter's `Typography`, `FontStyle` and similar so the app can
/// import this package next to Flutter without prefixes.
@freezed
abstract class Branding with _$Branding {
  const factory Branding({
    required BrandColors colors,
    required BrandLogo logo,
    BrandTypography? typography,
    BrandShape? shape,
  }) = _Branding;

  factory Branding.fromJson(Map<String, Object?> json) =>
      _$BrandingFromJson(json);
}

@freezed
abstract class BrandColors with _$BrandColors {
  const factory BrandColors({required ColorRoles light, ColorRoles? dark}) =
      _BrandColors;

  factory BrandColors.fromJson(Map<String, Object?> json) =>
      _$BrandColorsFromJson(json);
}

/// Color roles as `#RRGGBB` / `#AARRGGBB`. Roles not given are derived from
/// `primary` by the design system (decision D7), not by this package.
@freezed
abstract class ColorRoles with _$ColorRoles {
  const factory ColorRoles({
    required String primary,
    required String onPrimary,
    String? secondary,
    String? onSecondary,
    String? surface,
    String? onSurface,
    String? background,
    String? error,
    String? onError,
  }) = _ColorRoles;

  factory ColorRoles.fromJson(Map<String, Object?> json) =>
      _$ColorRolesFromJson(json);
}

@freezed
abstract class BrandLogo with _$BrandLogo {
  const factory BrandLogo({required String primary, String? onPrimary}) =
      _BrandLogo;

  factory BrandLogo.fromJson(Map<String, Object?> json) =>
      _$BrandLogoFromJson(json);
}

enum TypeScale {
  compact,
  @JsonValue('default')
  standard,
  large,
}

@freezed
abstract class BrandTypography with _$BrandTypography {
  const factory BrandTypography({
    String? fontFamily,
    List<BrandFont>? fonts,
    TypeScale? scale,
  }) = _BrandTypography;

  factory BrandTypography.fromJson(Map<String, Object?> json) =>
      _$BrandTypographyFromJson(json);
}

enum BrandFontStyle { normal, italic }

@freezed
abstract class BrandFont with _$BrandFont {
  const factory BrandFont({
    required String asset,
    required int weight,
    required BrandFontStyle style,
  }) = _BrandFont;

  factory BrandFont.fromJson(Map<String, Object?> json) =>
      _$BrandFontFromJson(json);
}

enum CornerRadius { none, small, medium, large }

@freezed
abstract class BrandShape with _$BrandShape {
  const factory BrandShape({CornerRadius? cornerRadius}) = _BrandShape;

  factory BrandShape.fromJson(Map<String, Object?> json) =>
      _$BrandShapeFromJson(json);
}
