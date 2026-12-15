// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'branding.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_Branding _$BrandingFromJson(Map<String, dynamic> json) => _Branding(
  colors: BrandColors.fromJson(json['colors'] as Map<String, dynamic>),
  logo: BrandLogo.fromJson(json['logo'] as Map<String, dynamic>),
  typography: json['typography'] == null
      ? null
      : BrandTypography.fromJson(json['typography'] as Map<String, dynamic>),
  shape: json['shape'] == null
      ? null
      : BrandShape.fromJson(json['shape'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BrandingToJson(_Branding instance) => <String, dynamic>{
  'colors': instance.colors.toJson(),
  'logo': instance.logo.toJson(),
  'typography': ?instance.typography?.toJson(),
  'shape': ?instance.shape?.toJson(),
};

_BrandColors _$BrandColorsFromJson(Map<String, dynamic> json) => _BrandColors(
  light: ColorRoles.fromJson(json['light'] as Map<String, dynamic>),
  dark: json['dark'] == null
      ? null
      : ColorRoles.fromJson(json['dark'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BrandColorsToJson(_BrandColors instance) =>
    <String, dynamic>{
      'light': instance.light.toJson(),
      'dark': ?instance.dark?.toJson(),
    };

_ColorRoles _$ColorRolesFromJson(Map<String, dynamic> json) => _ColorRoles(
  primary: json['primary'] as String,
  onPrimary: json['onPrimary'] as String,
  secondary: json['secondary'] as String?,
  onSecondary: json['onSecondary'] as String?,
  surface: json['surface'] as String?,
  onSurface: json['onSurface'] as String?,
  background: json['background'] as String?,
  error: json['error'] as String?,
  onError: json['onError'] as String?,
);

Map<String, dynamic> _$ColorRolesToJson(_ColorRoles instance) =>
    <String, dynamic>{
      'primary': instance.primary,
      'onPrimary': instance.onPrimary,
      'secondary': ?instance.secondary,
      'onSecondary': ?instance.onSecondary,
      'surface': ?instance.surface,
      'onSurface': ?instance.onSurface,
      'background': ?instance.background,
      'error': ?instance.error,
      'onError': ?instance.onError,
    };

_BrandLogo _$BrandLogoFromJson(Map<String, dynamic> json) => _BrandLogo(
  primary: json['primary'] as String,
  onPrimary: json['onPrimary'] as String?,
);

Map<String, dynamic> _$BrandLogoToJson(_BrandLogo instance) =>
    <String, dynamic>{
      'primary': instance.primary,
      'onPrimary': ?instance.onPrimary,
    };

_BrandTypography _$BrandTypographyFromJson(Map<String, dynamic> json) =>
    _BrandTypography(
      fontFamily: json['fontFamily'] as String?,
      fonts: (json['fonts'] as List<dynamic>?)
          ?.map((e) => BrandFont.fromJson(e as Map<String, dynamic>))
          .toList(),
      scale: $enumDecodeNullable(_$TypeScaleEnumMap, json['scale']),
    );

Map<String, dynamic> _$BrandTypographyToJson(_BrandTypography instance) =>
    <String, dynamic>{
      'fontFamily': ?instance.fontFamily,
      'fonts': ?instance.fonts?.map((e) => e.toJson()).toList(),
      'scale': ?_$TypeScaleEnumMap[instance.scale],
    };

const _$TypeScaleEnumMap = {
  TypeScale.compact: 'compact',
  TypeScale.standard: 'default',
  TypeScale.large: 'large',
};

_BrandFont _$BrandFontFromJson(Map<String, dynamic> json) => _BrandFont(
  asset: json['asset'] as String,
  weight: (json['weight'] as num).toInt(),
  style: $enumDecode(_$BrandFontStyleEnumMap, json['style']),
);

Map<String, dynamic> _$BrandFontToJson(_BrandFont instance) =>
    <String, dynamic>{
      'asset': instance.asset,
      'weight': instance.weight,
      'style': _$BrandFontStyleEnumMap[instance.style]!,
    };

const _$BrandFontStyleEnumMap = {
  BrandFontStyle.normal: 'normal',
  BrandFontStyle.italic: 'italic',
};

_BrandShape _$BrandShapeFromJson(Map<String, dynamic> json) => _BrandShape(
  cornerRadius: $enumDecodeNullable(
    _$CornerRadiusEnumMap,
    json['cornerRadius'],
  ),
);

Map<String, dynamic> _$BrandShapeToJson(_BrandShape instance) =>
    <String, dynamic>{
      'cornerRadius': ?_$CornerRadiusEnumMap[instance.cornerRadius],
    };

const _$CornerRadiusEnumMap = {
  CornerRadius.none: 'none',
  CornerRadius.small: 'small',
  CornerRadius.medium: 'medium',
  CornerRadius.large: 'large',
};
