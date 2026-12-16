import 'package:client_config/client_config.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/di/network_services.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:get_it/get_it.dart';

import '../../support/memory_key_value_store.dart';
import '../../support/platform_support.dart';
import '../../support/runtime_config_sources.dart';

void main() {
  late GetIt locator;
  late MemoryKeyValueStore storage;
  late int storesCreated;

  GetIt foundation(String configText) {
    final created = createServiceLocator();
    registerFoundationServices(created, runtimeConfigOf(configText));
    return created;
  }

  setUp(() {
    storage = MemoryKeyValueStore();
    storesCreated = 0;
  });

  tearDown(() => locator.reset());

  void register(String configText) => registerNetworkServices(
    locator,
    config: runtimeConfigOf(configText),
    compiled: BuildVariant.production,
    platform: testPlatformServices(
      storage: storage,
      onSecureStoreCreated: () => storesCreated++,
    ),
  );

  group('registerErrorHandlingServices', () {
    test('registers the handler and guard; twice is a StateError', () {
      locator = foundation(demoRuntimeConfigText());
      registerErrorHandlingServices(locator);
      expect(locator<GlobalFailureHandler>(), isNotNull);
      expect(locator<RepositoryGuard>(), isNotNull);
      expect(() => registerErrorHandlingServices(locator), throwsStateError);
    });
  });

  group('registerNetworkServices', () {
    test('creates the secure store once, without touching storage', () {
      locator = foundation(allApiRuntimeConfigText());
      registerErrorHandlingServices(locator);
      register(allApiRuntimeConfigText());
      expect(storesCreated, 1);
      expect(storage.log, isEmpty);
      expect(locator.checkLazySingletonInstanceExists<ApiClient>(), isFalse);
      expect(locator<SessionController>().toString(), contains('Unknown'));
    });

    test('the API base URL comes from the configuration', () {
      locator = foundation(allApiRuntimeConfigText());
      register(allApiRuntimeConfigText());
      expect(
        locator<ApiConfig>().baseUrl,
        'https://api.staging.example-platform.com/v1',
      );
    });

    test('registering twice is a StateError', () {
      locator = foundation(allApiRuntimeConfigText());
      register(allApiRuntimeConfigText());
      expect(() => register(allApiRuntimeConfigText()), throwsStateError);
    });

    test('a configuration without an API base URL is a StateError, before '
        'any storage is created', () {
      locator = foundation(demoRuntimeConfigText());
      expect(() => register(demoRuntimeConfigText()), throwsStateError);
      expect(storesCreated, 0);
      expect(locator.isRegistered<ApiConfig>(), isFalse);
    });
  });
}
