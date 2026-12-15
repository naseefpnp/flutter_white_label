import 'package:freezed_annotation/freezed_annotation.dart';

part 'build.freezed.dart';
part 'build.g.dart';

/// `build`: consumed only by the CLI and never bundled into the app
/// (configuration spec §3.3). Values are as written; defaults (for example
/// the demo identity) are applied during resolution.
@freezed
abstract class BuildConfig with _$BuildConfig {
  const factory BuildConfig({
    required AndroidBuild android,
    required IosBuild ios,
    required AppVersion version,
    required LauncherIcon launcherIcon,
    SplashConfig? splash,
    DemoBuild? demo,
  }) = _BuildConfig;

  factory BuildConfig.fromJson(Map<String, Object?> json) =>
      _$BuildConfigFromJson(json);
}

@freezed
abstract class AndroidBuild with _$AndroidBuild {
  const factory AndroidBuild({required String applicationId}) = _AndroidBuild;

  factory AndroidBuild.fromJson(Map<String, Object?> json) =>
      _$AndroidBuildFromJson(json);
}

@freezed
abstract class IosBuild with _$IosBuild {
  const factory IosBuild({required String bundleId}) = _IosBuild;

  factory IosBuild.fromJson(Map<String, Object?> json) =>
      _$IosBuildFromJson(json);
}

@freezed
abstract class AppVersion with _$AppVersion {
  const factory AppVersion({required String name, required int buildNumber}) =
      _AppVersion;

  factory AppVersion.fromJson(Map<String, Object?> json) =>
      _$AppVersionFromJson(json);
}

@freezed
abstract class LauncherIcon with _$LauncherIcon {
  const factory LauncherIcon({
    required String source,
    AndroidLauncherIcon? android,
  }) = _LauncherIcon;

  factory LauncherIcon.fromJson(Map<String, Object?> json) =>
      _$LauncherIconFromJson(json);
}

@freezed
abstract class AndroidLauncherIcon with _$AndroidLauncherIcon {
  const factory AndroidLauncherIcon({
    String? adaptiveForeground,
    String? adaptiveBackgroundColor,
    String? monochrome,
  }) = _AndroidLauncherIcon;

  factory AndroidLauncherIcon.fromJson(Map<String, Object?> json) =>
      _$AndroidLauncherIconFromJson(json);
}

@freezed
abstract class SplashConfig with _$SplashConfig {
  const factory SplashConfig({String? backgroundColor, String? image}) =
      _SplashConfig;

  factory SplashConfig.fromJson(Map<String, Object?> json) =>
      _$SplashConfigFromJson(json);
}

/// `build.demo`: demo-build identity (ADR-039). Unset values take defaults
/// during resolution.
@freezed
abstract class DemoBuild with _$DemoBuild {
  const factory DemoBuild({
    String? androidApplicationId,
    String? iosBundleId,
    String? displayName,
    bool? iconBadge,
  }) = _DemoBuild;

  factory DemoBuild.fromJson(Map<String, Object?> json) =>
      _$DemoBuildFromJson(json);
}
