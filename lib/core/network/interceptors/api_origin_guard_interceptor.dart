import 'package:dio/dio.dart';

/// The first interceptor: refuses any request whose final URL is not under
/// the API base URL (same scheme, host and port, and a path inside the base
/// path such as `/v1/` or `/backend/v1/`).
///
/// `ApiClient` already rejects unsafe paths before dispatch; this check
/// holds for the URL Dio actually built (Dio joins `baseUrl + path` and then
/// normalizes dot segments), so no request header, and in particular no
/// `Authorization`, can reach another host or leave the API path.
///
/// A refused request is a programming error: it throws a [StateError],
/// which `ApiClient` rethrows with its original stack trace. The message
/// never contains the URL.
final class ApiOriginGuardInterceptor extends Interceptor {
  ApiOriginGuardInterceptor(Uri apiBase)
    : _scheme = apiBase.scheme,
      _host = apiBase.host,
      _port = apiBase.port,
      _pathPrefix = '${apiBase.path}/';

  final String _scheme;
  final String _host;
  final int _port;
  final String _pathPrefix;

  @override
  void onRequest(RequestOptions options, RequestInterceptorHandler handler) {
    final uri = options.uri;
    if (uri.scheme != _scheme ||
        uri.host != _host ||
        uri.port != _port ||
        uri.userInfo.isNotEmpty ||
        uri.hasFragment ||
        !uri.path.startsWith(_pathPrefix)) {
      throw StateError('Refused an API request outside the API base URL.');
    }
    handler.next(options);
  }
}
