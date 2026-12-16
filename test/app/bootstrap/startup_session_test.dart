import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/app_widget.dart';
import 'package:flutter_white_label/app/bootstrap/bootstrap.dart';
import 'package:flutter_white_label/app/bootstrap/config_error_app.dart';
import 'package:flutter_white_label/app/bootstrap/platform_services.dart';
import 'package:flutter_white_label/core/auth_session/authenticated_executor.dart';
import 'package:flutter_white_label/core/auth_session/secure_token_store.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_reader.dart';
import 'package:flutter_white_label/core/auth_session/session_state.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/errors/result.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:flutter_white_label/core/storage/secure_storage_keys.dart';
import 'package:flutter_white_label/main_mock.dart';
import 'package:get_it/get_it.dart';

import '../../support/fake_http_adapter.dart';
import '../../support/memory_key_value_store.dart';
import '../../support/platform_support.dart';
import '../../support/runtime_config_sources.dart';
import '../../support/session_support.dart';

const sessionRead = 'read ${SecureStorageKeys.apiSession}';
const sessionDelete = 'delete ${SecureStorageKeys.apiSession}';

/// The binding startup uses for [configText].
SessionBinding bindingOf(String configText) {
  final config = runtimeConfigOf(configText);
  return SessionBinding.of(config, ApiConfig.fromRuntimeConfig(config));
}

/// A [SecureKeyValueStore] whose read fails with a programming error.
final class _BrokenStore implements SecureKeyValueStore {
  @override
  Future<String?> read(String key) async => throw StateError('store bug');

  @override
  Future<void> write(String key, String value) async {}

  @override
  Future<void> delete(String key) async {}
}

void main() {
  // The real locale provider reads the platform locale from the binding.
  TestWidgetsFlutterBinding.ensureInitialized();

  late MemoryKeyValueStore storage;
  late FakeHttpAdapter adapter;
  late int storesCreated;
  late List<String> logged;
  final locators = <GetIt>[];

  setUp(() {
    storage = MemoryKeyValueStore();
    adapter = FakeHttpAdapter();
    storesCreated = 0;
    logged = [];
  });

  tearDown(() async {
    for (final locator in locators) {
      await locator.reset();
    }
    locators.clear();
  });

  PlatformServices platform() => testPlatformServices(
    storage: storage,
    adapter: adapter,
    onSecureStoreCreated: () => storesCreated++,
  );

  Future<GetIt> production([String? configText]) async {
    final app = await buildProductionApp(
      bundle: FakeAssetBundle.runtimeConfig(
        configText ?? allApiRuntimeConfigText(),
      ),
      platform: platform(),
      logSink: logged.add,
    );
    expect(app, isA<WhiteLabelApp>());
    return (locators..add((app as WhiteLabelApp).locator)).last;
  }

  Future<void> store(StoredSession session, String configText) =>
      SecureTokenStore(
        storage: storage,
        binding: bindingOf(configText),
      ).write(session);

  group('production (all API)', () {
    test('nothing stored: one secure read, signed out, no network', () async {
      final locator = await production();
      expect(storage.log, [sessionRead]);
      expect(
        locator<SessionReader>().state,
        const SessionSignedOut(SignedOutReason.none),
      );
      expect(adapter.requests, isEmpty);
      expect(storesCreated, 1);
      expect(logged, [
        'Session restore: no stored session; signed out (none).',
      ]);
    });

    test('a stored session is restored with exactly one read', () async {
      await store(testSession(1), allApiRuntimeConfigText());
      storage.log.clear();
      final locator = await production();
      expect(storage.log, [sessionRead]);
      expect(
        locator<SessionReader>().state,
        const SessionActive(accountId: 'acc-1', generation: 1),
      );
      expect(adapter.requests, isEmpty);
      expect(logged.single, 'Session restore: session restored; active.');
      expect(logged.single, isNot(contains('acc-1')));
    });

    test('device ID and app version are not read at startup', () async {
      await production();
      expect(
        storage.log.where((l) => l.contains(SecureStorageKeys.deviceId)),
        isEmpty,
      );
      expect(storage.writes, 0);
    });

    test('unreadable storage: the normal app, signed out '
        '(storageUnavailable), nothing deleted', () async {
      await store(testSession(1), allApiRuntimeConfigText());
      storage
        ..log.clear()
        ..failReads = true;
      final locator = await production();
      expect(
        locator<SessionReader>().state,
        const SessionSignedOut(SignedOutReason.storageUnavailable),
      );
      expect(storage.log, [sessionRead]);
      expect(storage.values, contains(SecureStorageKeys.apiSession));
      expect(
        logged.single,
        'Session restore: secure storage unavailable; signed out '
        '(storageUnavailable).',
      );
    });

    test('a malformed stored session is cleared; signed out (none)', () async {
      storage.values[SecureStorageKeys.apiSession] = '{"format": 1';
      final locator = await production();
      expect(storage.log, [sessionRead, sessionDelete]);
      expect(storage.values, isEmpty);
      expect(
        locator<SessionReader>().state,
        const SessionSignedOut(SignedOutReason.none),
      );
      expect(
        logged.single,
        'Session restore: stored session unusable (malformed), cleared; '
        'signed out (none).',
      );
    });

    test('a session of another API base URL is cleared', () async {
      await SecureTokenStore(
        storage: storage,
        binding: const SessionBinding(
          environment: 'staging',
          apiBaseUrl: 'https://other.example-platform.com/v1',
        ),
      ).write(testSession(1));
      storage.log.clear();
      final locator = await production();
      expect(storage.log, [sessionRead, sessionDelete]);
      expect(
        locator<SessionReader>().state,
        const SessionSignedOut(SignedOutReason.none),
      );
      expect(logged.single, contains('bindingMismatch'));
    });

    test(
      'a failed clear still starts the app and is logged as failed',
      () async {
        storage
          ..values[SecureStorageKeys.apiSession] = 'not json'
          ..failDeletes = true;
        final locator = await production();
        expect(
          locator<SessionReader>().state,
          const SessionSignedOut(SignedOutReason.none),
        );
        expect(logged.single, contains('clear failed'));
      },
    );

    test('registers network and session services, created lazily', () async {
      final locator = await production();
      for (final registered in [
        locator.isRegistered<ApiConfig>(),
        locator.isRegistered<SecureKeyValueStore>(),
        locator.isRegistered<RequestContext>(),
        locator.isRegistered<Dio>(),
        locator.isRegistered<ApiClient>(),
        locator.isRegistered<SessionController>(),
        locator.isRegistered<SessionReader>(),
        locator.isRegistered<AuthenticatedExecutor>(),
        locator.isRegistered<GlobalFailureHandler>(),
        locator.isRegistered<RepositoryGuard>(),
      ]) {
        expect(registered, isTrue);
      }
      expect(locator.checkLazySingletonInstanceExists<Dio>(), isFalse);
      expect(locator.checkLazySingletonInstanceExists<ApiClient>(), isFalse);
      expect(
        locator.checkLazySingletonInstanceExists<RequestContext>(),
        isFalse,
      );
      expect(locator<Dio>().options.baseUrl, locator<ApiConfig>().baseUrl);
      expect(
        locator<ApiConfig>().baseUrl,
        bindingOf(allApiRuntimeConfigText()).apiBaseUrl,
      );
    });

    test('an authenticated call after startup: stored token, 401 → refresh '
        '→ retry, rotated tokens saved', () async {
      await store(testSession(1), allApiRuntimeConfigText());
      final locator = await production();
      adapter
        ..enqueueProblem(401, {'code': 'unauthenticated'})
        ..enqueueJson({'data': testTokens(2).toJson()})
        ..enqueueJson({'data': 'ok'});
      final client = locator<ApiClient>();
      final result = await locator<AuthenticatedExecutor>().run(
        () => client.get('/me'),
      );
      expect(result, isA<Success<Object?>>());
      expect(adapter.requests.map((r) => r.header('Authorization')), [
        'Bearer access-1',
        null,
        'Bearer access-2',
      ]);
      final next = await SecureTokenStore(
        storage: storage,
        binding: bindingOf(allApiRuntimeConfigText()),
      ).read();
      expect(next, StoredSessionFound(testSession(2)));
      // The device ID was created on the first request, not at startup.
      expect(storage.values, contains(SecureStorageKeys.deviceId));
    });

    test('resetting the locator closes Dio and the session', () async {
      final locator = await production();
      final dio = locator<Dio>();
      var closed = false;
      locator<SessionReader>().changes.listen(
        null,
        onDone: () => closed = true,
      );
      await locator.reset();
      locators.clear();
      await pumpEventQueue();
      expect(closed, isTrue);
      await expectLater(dio.get<void>('/x'), throwsA(isA<DioException>()));
    });
  });

  group('mock variant', () {
    Future<GetIt> mock(String configText) async {
      final app = await buildMockApp(
        bundle: FakeAssetBundle.runtimeConfig(configText),
        platform: platform(),
        logSink: logged.add,
      );
      expect(app, isA<WhiteLabelApp>());
      return (locators..add((app as WhiteLabelApp).locator)).last;
    }

    test('mixed: network and session services, one read, restored', () async {
      await store(testSession(1), mixedRuntimeConfigText());
      storage.log.clear();
      final locator = await mock(mixedRuntimeConfigText());
      expect(storage.log, [sessionRead]);
      expect(
        locator<SessionReader>().state,
        const SessionActive(accountId: 'acc-1', generation: 1),
      );
      expect(locator.isRegistered<ApiClient>(), isTrue);
      expect(adapter.requests, isEmpty);
    });

    test('all mock: no secure storage, network or session services', () async {
      final locator = await mock(demoRuntimeConfigText());
      expect(storesCreated, 0);
      expect(storage.log, isEmpty);
      expect(adapter.requests, isEmpty);
      for (final registered in [
        locator.isRegistered<SecureKeyValueStore>(),
        locator.isRegistered<TokenStore>(),
        locator.isRegistered<TokenRefresher>(),
        locator.isRegistered<SessionController>(),
        locator.isRegistered<SessionReader>(),
        locator.isRegistered<AuthenticatedExecutor>(),
        locator.isRegistered<ApiConfig>(),
        locator.isRegistered<RequestContext>(),
        locator.isRegistered<Dio>(),
        locator.isRegistered<ApiClient>(),
      ]) {
        expect(registered, isFalse);
      }
      expect(locator.isRegistered<GlobalFailureHandler>(), isTrue);
      expect(locator.isRegistered<RepositoryGuard>(), isTrue);
      expect(logged, isEmpty);
    });
  });

  group('failures', () {
    test('a registration StateError is a controlled startup failure; the '
        'locator is discarded', () async {
      final locator = GetIt.asNewInstance()
        ..registerSingleton<ApiConfig>(
          ApiConfig.fromBaseUrl('https://api.example-platform.com'),
        );
      final outcome = await startUp(
        compiled: BuildVariant.production,
        bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
        createLocator: () => locator,
        platform: platform(),
      );
      expect(outcome, isA<StartupFailed>());
      expect(
        (outcome as StartupFailed).failure.kind,
        ConfigFailureKind.unexpected,
      );
      expect(locator.isRegistered<RuntimeConfig>(), isFalse);
      expect(storage.log, isEmpty);
    });

    test('a production app shows the error app for it', () async {
      final app = await buildProductionApp(
        bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
        createLocator: () =>
            GetIt.asNewInstance()..registerSingleton<GlobalFailureHandler>(
              GlobalFailureHandler(BlockingCubit()),
            ),
        platform: platform(),
        logSink: logged.add,
      );
      expect(app, isA<ConfigErrorApp>());
    });

    test('a programming error during restore propagates', () async {
      await expectLater(
        startUp(
          compiled: BuildVariant.production,
          bundle: FakeAssetBundle.runtimeConfig(allApiRuntimeConfigText()),
          platform: PlatformServices(secureStore: _BrokenStore.new),
        ),
        throwsStateError,
      );
    });
  });

  group('restore log', () {
    final found = SessionRestoreResult(
      read: StoredSessionFound(testSession(1)),
      state: const SessionActive(accountId: 'acc-1', generation: 1),
    );

    test('production release builds log nothing', () {
      logSessionRestore(
        found,
        BuildVariant.production,
        sink: logged.add,
        releaseMode: true,
      );
      expect(logged, isEmpty);
    });

    test('mock release builds and debug builds log the outcome only', () {
      logSessionRestore(
        found,
        BuildVariant.mock,
        sink: logged.add,
        releaseMode: true,
      );
      logSessionRestore(found, BuildVariant.production, sink: logged.add);
      expect(
        logged,
        List.filled(2, 'Session restore: session restored; active.'),
      );
      for (final line in logged) {
        expect(line, isNot(contains('access-1')));
        expect(line, isNot(contains('refresh-1')));
        expect(line, isNot(contains('acc-1')));
        expect(line, isNot(contains(SecureStorageKeys.apiSession)));
      }
    });
  });

  test('the real default secure store is used only through the seam', () {
    expect(
      const PlatformServices().secureStore(),
      isA<FlutterSecureKeyValueStore>(),
    );
  });
}
