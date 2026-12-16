import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Reads the installed app version from the platform (`package_info_plus`),
/// so the header matches what the build actually set (`--build-name`,
/// `--build-number`). Loaded once and kept; a failed load is not kept, so
/// the next request tries again.
final class PackageInfoAppVersionProvider implements AppVersionProvider {
  PackageInfoAppVersionProvider({
    this._load = PackageInfo.fromPlatform,
  });

  final Future<PackageInfo> Function() _load;
  Future<String>? _version;

  @override
  Future<String> appVersion() => _version ??= _read();

  Future<String> _read() async {
    try {
      final info = await _load();
      return format(version: info.version, buildNumber: info.buildNumber);
    } catch (_) {
      _version = null;
      rethrow;
    }
  }

  /// `version+buildNumber`, or `version` when there is no build number.
  static String format({
    required String version,
    required String buildNumber,
  }) => buildNumber.isEmpty ? version : '$version+$buildNumber';
}
