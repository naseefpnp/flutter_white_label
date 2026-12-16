import 'package:client_config/client_config.dart';

/// Where and how the app reaches the API (mobile_architecture.md §8,
/// api_contract.md §3). Immutable.
///
/// [baseUrl] is `{apiBaseUrl}/v1`, joined exactly once (configuration
/// specification §6: a trailing `/` must not produce `//v1`):
///
/// * trailing slashes of the configured URL are removed;
/// * `/v1` is appended unless the path already ends with a `v1` segment;
/// * any other base path is kept (the validator currently allows none, but
///   the joining does not depend on that).
///
/// The URL must be absolute `https` with a host, without whitespace,
/// credentials, query, fragment or empty path segments. The bundled
/// configuration is validated against these rules, so a violation means
/// validation was skipped: it throws a [StateError], like `DataSourcePolicy`, which
/// startup turns into the configuration error app.
///
/// Timeouts are fixed (not configurable).
final class ApiConfig {
  const ApiConfig._(this.baseUri);

  /// The API configuration of [config]. Throws a [StateError] when no
  /// module uses the API (there is no base URL) or the URL is invalid.
  factory ApiConfig.fromRuntimeConfig(RuntimeConfig config) {
    final baseUrl = config.runtime.api.baseUrl;
    if (baseUrl == null) {
      throw StateError(
        'Invalid API configuration: no base URL; ApiConfig is created only '
        'when at least one module uses the API.',
      );
    }
    return ApiConfig.fromBaseUrl(baseUrl);
  }

  /// The API configuration for the configured [apiBaseUrl]. Throws a
  /// [StateError] if it is invalid.
  factory ApiConfig.fromBaseUrl(String apiBaseUrl) {
    final text = apiBaseUrl.trim();
    final uri = text.contains(RegExp(r'\s')) ? null : Uri.tryParse(text);
    String? problem;
    if (uri == null) {
      problem = 'not a URL';
    } else if (uri.scheme != 'https') {
      problem = 'not https';
    } else if (uri.host.isEmpty) {
      problem = 'no host';
    } else if (uri.userInfo.isNotEmpty) {
      problem = 'contains credentials';
    } else if (uri.hasQuery) {
      problem = 'contains a query';
    } else if (uri.hasFragment) {
      problem = 'contains a fragment';
    }
    if (problem != null) {
      // The URL itself is not repeated: it may contain credentials.
      throw StateError('Invalid API base URL: $problem.');
    }

    final segments = [...uri!.pathSegments];
    while (segments.isNotEmpty && segments.last.isEmpty) {
      segments.removeLast();
    }
    if (segments.any((segment) => segment.isEmpty)) {
      throw StateError('Invalid API base URL: empty path segment.');
    }
    if (segments.isEmpty || segments.last != apiVersionSegment) {
      segments.add(apiVersionSegment);
    }
    return ApiConfig._(
      Uri(
        scheme: uri.scheme,
        host: uri.host,
        port: uri.hasPort ? uri.port : null,
        pathSegments: segments,
      ),
    );
  }

  /// The URI major version segment (api_contract.md §3).
  static const String apiVersionSegment = 'v1';

  static const Duration connectTimeout = Duration(seconds: 10);
  static const Duration sendTimeout = Duration(seconds: 30);
  static const Duration receiveTimeout = Duration(seconds: 30);

  /// `{apiBaseUrl}/v1`, without a trailing slash.
  final Uri baseUri;

  String get baseUrl => baseUri.toString();

  @override
  bool operator ==(Object other) =>
      other is ApiConfig && other.baseUri == baseUri;

  @override
  int get hashCode => Object.hash(ApiConfig, baseUri);

  @override
  String toString() => 'ApiConfig($baseUrl)';
}
