import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/di/network_services.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/app/di/session_services.dart';
import 'package:flutter_white_label/core/auth_session/authenticated_executor.dart';
import 'package:flutter_white_label/core/auth_session/remote_token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/secure_token_store.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_reader.dart';
import 'package:flutter_white_label/core/auth_session/session_refresh_coordinator.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:get_it/get_it.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/memory_key_value_store.dart';
import '../../support/network_support.dart';
import '../../support/runtime_config_sources.dart';
import '../../support/session_support.dart';

void main() {
  late GetIt locator;

  setUp(() {
    locator = createServiceLocator();
    registerFoundationServices(
      locator,
      runtimeConfigOf(allApiRuntimeConfigText()),
    );
    registerErrorHandlingServices(locator);
  });

  tearDown(() => locator.reset());

  test('registers the session services without storage or network', () {
    final store = FakeTokenStore();
    var refreshers = 0;
    registerSessionServices(
      locator,
      store: store,
      refresher: () {
        refreshers++;
        return FakeTokenRefresher();
      },
    );
    final controller = locator<SessionController>();
    expect(locator<SessionReader>(), same(controller));
    expect(controller.state, const SessionUnknown());
    expect(locator.isRegistered<AccessTokenSource>(), isTrue);
    expect(locator.isRegistered<SessionRefreshCoordinator>(), isTrue);
    expect(locator.isRegistered<AuthenticatedExecutor>(), isTrue);
    expect(store.operations, isEmpty);
    expect(refreshers, 0);

    locator<AuthenticatedExecutor>();
    expect(refreshers, 1);
    expect(store.operations, isEmpty);
  });

  test('registering twice is a StateError', () {
    registerSessionServices(
      locator,
      store: FakeTokenStore(),
      refresher: FakeTokenRefresher.new,
    );
    expect(
      () => registerSessionServices(
        locator,
        store: FakeTokenStore(),
        refresher: FakeTokenRefresher.new,
      ),
      throwsStateError,
    );
  });

  test('the foundation-only (all-mock) locator has no session, store or '
      'network services', () {
    expect(locator.isRegistered<SessionController>(), isFalse);
    expect(locator.isRegistered<SessionReader>(), isFalse);
    expect(locator.isRegistered<AccessTokenSource>(), isFalse);
    expect(locator.isRegistered<TokenRefresher>(), isFalse);
    expect(locator.isRegistered<ApiClient>(), isFalse);
  });

  test(
    'API configuration: secure store and remote refresher end to end',
    () async {
      final storage = MemoryKeyValueStore();
      const binding = SessionBinding(environment: 'staging', apiBaseUrl: 'u');
      await SecureTokenStore(storage: storage, binding: binding).write(
        testSession(1),
      );
      storage.log.clear();
      final adapter = FakeHttpAdapter();
      registerSessionServices(
        locator,
        store: SecureTokenStore(storage: storage, binding: binding),
        refresher: () => RemoteTokenRefresher(
          testApiClient(adapter, tokens: locator<AccessTokenSource>()),
        ),
        clock: FakeClock(),
      );
      final client = testApiClient(
        adapter,
        tokens: locator<AccessTokenSource>(),
      );

      await locator<SessionController>().restore();
      expect(storage.reads, 1);

      adapter
        ..enqueueProblem(401, {'code': 'unauthenticated'})
        ..enqueueJson({'data': testTokens(2).toJson()})
        ..enqueueJson({'data': 'ok'});
      final result = await locator<AuthenticatedExecutor>().run(
        () => client.get('/me'),
      );
      expect(result, isA<Success<Object?>>());
      expect(adapter.requests.map((r) => r.uri.path), [
        '/v1/me',
        '/v1/auth/token/refresh',
        '/v1/me',
      ]);
      expect(adapter.requests.map((r) => r.header('Authorization')), [
        'Bearer access-1',
        null,
        'Bearer access-2',
      ]);
      final restored = SessionController(
        store: SecureTokenStore(storage: storage, binding: binding),
      );
      await restored.restore();
      expect(restored.currentTokens, testTokens(2));
      await restored.dispose();
    },
  );
}
