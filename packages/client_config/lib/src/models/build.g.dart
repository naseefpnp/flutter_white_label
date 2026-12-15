// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'build.dart';

// **************************************************************************
// JsonSerializableGenerator
// **************************************************************************

_BuildConfig _$BuildConfigFromJson(Map<String, dynamic> json) => _BuildConfig(
  android: AndroidBuild.fromJson(json['android'] as Map<String, dynamic>),
  ios: IosBuild.fromJson(json['ios'] as Map<String, dynamic>),
  version: AppVersion.fromJson(json['version'] as Map<String, dynamic>),
  launcherIcon: LauncherIcon.fromJson(
    json['launcherIcon'] as Map<String, dynamic>,
  ),
  splash: json['splash'] == null
      ? null
      : SplashConfig.fromJson(json['splash'] as Map<String, dynamic>),
  demo: json['demo'] == null
      ? null
      : DemoBuild.fromJson(json['demo'] as Map<String, dynamic>),
);

Map<String, dynamic> _$BuildConfigToJson(_BuildConfig instance) =>
    <String, dynamic>{
      'android': instance.android.toJson(),
      'ios': instance.ios.toJson(),
      'version': instance.version.toJson(),
      'launcherIcon': instance.launcherIcon.toJson(),
      'splash': ?instance.splash?.toJson(),
      'demo': ?instance.demo?.toJson(),
    };

_AndroidBuild _$AndroidBuildFromJson(Map<String, dynamic> json) =>
    _AndroidBuild(applicationId: json['applicationId'] as String);

Map<String, dynamic> _$AndroidBuildToJson(_AndroidBuild instance) =>
    <String, dynamic>{'applicationId': instance.applicationId};

_IosBuild _$IosBuildFromJson(Map<String, dynamic> json) =>
    _IosBuild(bundleId: json['bundleId'] as String);

Map<String, dynamic> _$IosBuildToJson(_IosBuild instance) => <String, dynamic>{
  'bundleId': instance.bundleId,
};

_AppVersion _$AppVersionFromJson(Map<String, dynamic> json) => _AppVersion(
  name: json['name'] as String,
  buildNumber: (json['buildNumber'] as num).toInt(),
);

Map<String, dynamic> _$AppVersionToJson(_AppVersion instance) =>
    <String, dynamic>{
      'name': instance.name,
      'buildNumber': instance.buildNumber,
    };

_LauncherIcon _$LauncherIconFromJson(Map<String, dynamic> json) =>
    _LauncherIcon(
      source: json['source'] as String,
      android: json['android'] == null
          ? null
          : AndroidLauncherIcon.fromJson(
              json['android'] as Map<String, dynamic>,
            ),
    );

Map<String, dynamic> _$LauncherIconToJson(_LauncherIcon instance) =>
    <String, dynamic>{
      'source': instance.source,
      'android': ?instance.android?.toJson(),
    };

_AndroidLauncherIcon _$AndroidLauncherIconFromJson(Map<String, dynamic> json) =>
    _AndroidLauncherIcon(
      adaptiveForeground: json['adaptiveForeground'] as String?,
      adaptiveBackgroundColor: json['adaptiveBackgroundColor'] as String?,
      monochrome: json['monochrome'] as String?,
    );

Map<String, dynamic> _$AndroidLauncherIconToJson(
  _AndroidLauncherIcon instance,
) => <String, dynamic>{
  'adaptiveForeground': ?instance.adaptiveForeground,
  'adaptiveBackgroundColor': ?instance.adaptiveBackgroundColor,
  'monochrome': ?instance.monochrome,
};

_SplashConfig _$SplashConfigFromJson(Map<String, dynamic> json) =>
    _SplashConfig(
      backgroundColor: json['backgroundColor'] as String?,
      image: json['image'] as String?,
    );

Map<String, dynamic> _$SplashConfigToJson(_SplashConfig instance) =>
    <String, dynamic>{
      'backgroundColor': ?instance.backgroundColor,
      'image': ?instance.image,
    };

_DemoBuild _$DemoBuildFromJson(Map<String, dynamic> json) => _DemoBuild(
  androidApplicationId: json['androidApplicationId'] as String?,
  iosBundleId: json['iosBundleId'] as String?,
  displayName: json['displayName'] as String?,
  iconBadge: json['iconBadge'] as bool?,
);

Map<String, dynamic> _$DemoBuildToJson(_DemoBuild instance) =>
    <String, dynamic>{
      'androidApplicationId': ?instance.androidApplicationId,
      'iosBundleId': ?instance.iosBundleId,
      'displayName': ?instance.displayName,
      'iconBadge': ?instance.iconBadge,
    };
