import 'dart:async';
import 'dart:collection';
import 'dart:convert';
import 'dart:typed_data';

import 'package:dio/dio.dart';

/// A request the [FakeHttpAdapter] received, after all interceptors ran.
final class RecordedRequest {
  RecordedRequest(this.options, this.body);

  final RequestOptions options;

  /// The request body bytes, or null when there was none.
  final List<int>? body;

  String get method => options.method;

  Uri get uri => options.uri;

  /// Header names are compared case-insensitively.
  String? header(String name) {
    final key = options.headers.keys.firstWhere(
      (k) => k.toLowerCase() == name.toLowerCase(),
      orElse: () => '',
    );
    final value = options.headers[key];
    return value?.toString();
  }

  bool hasHeader(String name) => header(name) != null;

  /// The body decoded as UTF-8 JSON.
  Object? get jsonBody => body == null ? null : jsonDecode(utf8.decode(body!));
}

/// Produces the response for one request.
typedef FakeResponder = FutureOr<ResponseBody> Function(
  RequestOptions options,
  Future<void>? cancelled,
);

/// A deterministic [HttpClientAdapter] for tests: no real network.
///
/// Responses are queued in order with the `enqueue…` methods; each request
/// takes the next one. A request with nothing queued fails the test with a
/// [StateError] (which `ApiClient` rethrows as a programming error). Every
/// request is recorded in [requests] with its final headers and body.
final class FakeHttpAdapter implements HttpClientAdapter {
  final Queue<FakeResponder> _queue = Queue();

  /// The requests received so far, in order.
  final List<RecordedRequest> requests = [];

  bool closed = false;

  RecordedRequest get lastRequest => requests.last;

  void enqueue(FakeResponder responder) => _queue.add(responder);

  /// A JSON response.
  void enqueueJson(
    Object? json, {
    int status = 200,
    Map<String, List<String>> headers = const {},
  }) => enqueueBytes(
    utf8.encode(jsonEncode(json)),
    status: status,
    headers: {
      Headers.contentTypeHeader: [Headers.jsonContentType],
      ...headers,
    },
  );

  /// A problem details response (api_contract.md §7).
  void enqueueProblem(
    int status,
    Map<String, Object?> problem, {
    Map<String, List<String>> headers = const {},
  }) => enqueueBytes(
    utf8.encode(jsonEncode({'status': status, ...problem})),
    status: status,
    headers: {
      Headers.contentTypeHeader: ['application/problem+json'],
      ...headers,
    },
  );

  /// A text response (for example an HTML proxy page or a broken body).
  void enqueueText(
    String text, {
    int status = 200,
    String contentType = 'text/html',
    Map<String, List<String>> headers = const {},
  }) => enqueueBytes(
    utf8.encode(text),
    status: status,
    headers: {
      Headers.contentTypeHeader: [contentType],
      ...headers,
    },
  );

  /// A response with exactly these body bytes.
  void enqueueBytes(
    List<int> bytes, {
    int status = 200,
    Map<String, List<String>> headers = const {},
  }) => enqueue(
    (_, _) => ResponseBody.fromBytes(
      Uint8List.fromList(bytes),
      status,
      headers: headers,
    ),
  );

  /// The transport fails with the raw [error] (for example a
  /// `SocketException`), which Dio reports as unknown.
  void enqueueError(Object error) =>
      enqueue((_, _) => Future<ResponseBody>.error(error));

  /// The transport fails with a `DioException` of [type] for the actual
  /// request, as a real adapter reports timeouts, connection and
  /// certificate errors.
  void enqueueDioError(DioExceptionType type, {Object? error}) => enqueue(
    (options, _) => Future<ResponseBody>.error(
      DioException(requestOptions: options, type: type, error: error),
    ),
  );

  /// The request never completes on its own; only cancellation ends it.
  void enqueueHang() => enqueue((_, cancelled) async {
    await (cancelled ?? Completer<void>().future);
    throw StateError('cancelled request reached the adapter');
  });

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    List<int>? body;
    if (requestStream != null) {
      body = [await for (final chunk in requestStream) ...chunk];
    }
    requests.add(RecordedRequest(options, body));
    if (_queue.isEmpty) {
      throw StateError(
        'FakeHttpAdapter: no response queued for '
        '${options.method} ${options.uri.path}',
      );
    }
    return _queue.removeFirst()(options, cancelFuture);
  }

  @override
  void close({bool force = false}) => closed = true;
}
