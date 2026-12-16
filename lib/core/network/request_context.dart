import 'dart:ui' show Locale;

import 'package:client_config/client_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart' show WidgetsBinding;
import 'package:flutter_white_label/core/network/ulid.dart';

/// Names of the headers the app adds to every API request
/// (api_contract.md §4). Features never set them.
abstract final class ApiHeaders {
  static const String clientApp = 'X-Client-App';
  static const String appVersion = 'X-App-Version';
  static const String deviceId = 'X-Device-Id';
  static const String platform = 'X-Platform';
  static const String acceptLanguage = 'Accept-Language';
  static const String requestId = 'X-Request-Id';
  static const String authorization = 'Authorization';
}

/// The `X-Platform` value.
enum ApiPlatform {
  android,
  ios;

  /// The platform the app runs on. The app targets Android and iOS only
  /// (ADR-011); anything else is a [StateError].
  static ApiPlatform current() => switch (defaultTargetPlatform) {
    TargetPlatform.android => ApiPlatform.android,
    TargetPlatform.iOS => ApiPlatform.ios,
    final other => throw StateError('Unsupported platform: ${other.name}.'),
  };
}

/// The installed app version, as `versionName+buildNumber` (for example
/// `1.4.0+42`).
abstract interface class AppVersionProvider {
  Future<String> appVersion();
}

/// The random install ID sent as `X-Device-Id`. The persistent
/// implementation (secure storage) belongs to Phase 1 step 5 checkpoint 4.
abstract interface class DeviceIdProvider {
  Future<String> deviceId();
}

/// The device locale, or null when unknown.
abstract interface class LocaleProvider {
  Locale? deviceLocale();
}

/// [LocaleProvider] backed by the platform's current locale, read through
/// the Flutter binding (initialized before any request is made).
final class PlatformLocaleProvider implements LocaleProvider {
  const PlatformLocaleProvider();

  @override
  Locale? deviceLocale() => WidgetsBinding.instance.platformDispatcher.locale;
}

/// Request metadata for every API request (api_contract.md §4), except
/// `Authorization`, which is added separately at request time and never
/// held here.
///
/// Immutable: values that never change are fields; values that may need
/// loading (app version, device ID) or change while the app runs (locale)
/// come from providers on each call to [headers]. Each call creates a new
/// request ID.
final class RequestContext {
  RequestContext({
    required this.clientApp,
    required this.platform,
    required this.fallbackLanguageTag,
    required this._appVersion,
    required this._deviceId,
    this._locale = const PlatformLocaleProvider(),
    String Function()? newRequestId,
  }) : _newRequestId = newRequestId ?? UlidGenerator().next;

  /// The context of [config]: `X-Client-App` is `client.id` (the public
  /// client ID; not a credential) and the language fallback is
  /// `runtime.localization.defaultLocale`.
  factory RequestContext.fromRuntimeConfig(
    RuntimeConfig config, {
    required ApiPlatform platform,
    required AppVersionProvider appVersion,
    required DeviceIdProvider deviceId,
    LocaleProvider locale = const PlatformLocaleProvider(),
    String Function()? newRequestId,
  }) => RequestContext(
    clientApp: config.client.id,
    platform: platform,
    fallbackLanguageTag: config.runtime.localization.defaultLocale,
    appVersion: appVersion,
    deviceId: deviceId,
    locale: locale,
    newRequestId: newRequestId,
  );

  /// The `X-Client-App` value.
  final String clientApp;

  final ApiPlatform platform;

  /// The `Accept-Language` value when the device locale is unknown.
  final String fallbackLanguageTag;

  final AppVersionProvider _appVersion;
  final DeviceIdProvider _deviceId;
  final LocaleProvider _locale;
  final String Function() _newRequestId;

  /// The `Accept-Language` value: the device locale as a BCP 47 tag, or
  /// [fallbackLanguageTag] when it is unknown or undetermined (`und`).
  String languageTag() {
    final locale = _locale.deviceLocale();
    if (locale == null ||
        locale.languageCode.isEmpty ||
        locale.languageCode == 'und') {
      return fallbackLanguageTag;
    }
    return locale.toLanguageTag();
  }

  /// The headers for one request, with a new request ID.
  Future<Map<String, String>> headers() async => {
    ApiHeaders.clientApp: clientApp,
    ApiHeaders.appVersion: await _appVersion.appVersion(),
    ApiHeaders.deviceId: await _deviceId.deviceId(),
    ApiHeaders.platform: platform.name,
    ApiHeaders.acceptLanguage: languageTag(),
    ApiHeaders.requestId: _newRequestId(),
  };

  /// Leaves out the device ID.
  @override
  String toString() =>
      'RequestContext(clientApp: $clientApp, platform: ${platform.name})';
}
