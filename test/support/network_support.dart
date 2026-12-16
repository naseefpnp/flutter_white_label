// Fakes for the request context and access token seam, and a ready API
// client over a FakeHttpAdapter.
import 'dart:ui' show Locale;

import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:flutter_white_label/core/network/api_dio.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_logging_interceptor.dart';
import 'package:flutter_white_label/core/network/request_context.dart';

import 'fake_http_adapter.dart';

final class FakeAppVersion implements AppVersionProvider {
  FakeAppVersion([this.value = '1.4.0+42']);

  String value;

  @override
  Future<String> appVersion() async => value;
}

final class FakeDeviceId implements DeviceIdProvider {
  FakeDeviceId([this.value = 'test-device-id']);

  String value;

  @override
  Future<String> deviceId() async => value;
}

final class FakeLocale implements LocaleProvider {
  FakeLocale([this.value = const Locale('en', 'GB')]);

  Locale? value;

  @override
  Locale? deviceLocale() => value;
}

/// An access token source whose token tests can change; counts reads.
final class FakeAccessTokens implements AccessTokenSource {
  FakeAccessTokens([this.token]);

  String? token;
  int reads = 0;

  @override
  Future<String?> currentAccessToken() async {
    reads++;
    return token;
  }
}

/// Request IDs `req-1`, `req-2`, … in order.
String Function() sequentialRequestIds() {
  var next = 0;
  return () => 'req-${++next}';
}

RequestContext testRequestContext({
  String clientApp = 'dev-sandbox',
  ApiPlatform platform = ApiPlatform.android,
  String fallbackLanguageTag = 'en',
  AppVersionProvider? appVersion,
  DeviceIdProvider? deviceId,
  LocaleProvider? locale,
  String Function()? newRequestId,
}) => RequestContext(
  clientApp: clientApp,
  platform: platform,
  fallbackLanguageTag: fallbackLanguageTag,
  appVersion: appVersion ?? FakeAppVersion(),
  deviceId: deviceId ?? FakeDeviceId(),
  locale: locale ?? FakeLocale(),
  newRequestId: newRequestId ?? sequentialRequestIds(),
);

const String testApiBaseUrl = 'https://api.test.example-platform.com';

/// A Dio for the API over [adapter], built exactly like the app's.
Dio testApiDio(
  FakeHttpAdapter adapter, {
  AccessTokenSource? tokens,
  RequestContext? context,
  ApiLogSink? logSink,
  String baseUrl = testApiBaseUrl,
}) => createApiDio(
  config: ApiConfig.fromBaseUrl(baseUrl),
  context: context ?? testRequestContext(),
  accessTokens: tokens ?? FakeAccessTokens(),
  logSink: logSink,
  adapter: adapter,
);

ApiClient testApiClient(
  FakeHttpAdapter adapter, {
  AccessTokenSource? tokens,
  RequestContext? context,
  ApiLogSink? logSink,
  String baseUrl = testApiBaseUrl,
}) => ApiClient(
  testApiDio(
    adapter,
    tokens: tokens,
    context: context,
    logSink: logSink,
    baseUrl: baseUrl,
  ),
);
