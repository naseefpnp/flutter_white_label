import 'package:dio/dio.dart';
import 'package:flutter_white_label/core/network/package_info_app_version.dart';
import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:flutter_white_label/core/time/clock.dart';

/// The platform services startup builds the network and session services
/// on (Phase 1 step 5, decision P-1). The defaults are the real ones; tests
/// replace them so no plugin or socket is used.
///
/// Only configurations that use the API touch these: an all-mock
/// configuration never calls [secureStore].
final class PlatformServices {
  const PlatformServices({
    this.secureStore = FlutterSecureKeyValueStore.new,
    this.httpAdapter,
    this.clock = const SystemClock(),
    this.appVersion,
  });

  /// Creates the secure store (no I/O until it is used).
  final SecureKeyValueStore Function() secureStore;

  /// The HTTP transport; null uses Dio's default.
  final HttpClientAdapter? httpAdapter;

  final Clock clock;

  /// The installed app version; null uses `PackageInfoAppVersionProvider`,
  /// read on the first request.
  final AppVersionProvider? appVersion;

  AppVersionProvider resolveAppVersion() =>
      appVersion ?? PackageInfoAppVersionProvider();
}
