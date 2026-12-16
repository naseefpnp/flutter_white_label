import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/di/data_source_policy.dart';
import 'package:flutter_white_label/app/di/service_locator.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:get_it/get_it.dart';

import '../../support/runtime_config_sources.dart';

void main() {
  late RuntimeConfig demo;
  late RuntimeConfig allApi;

  setUpAll(() {
    demo = runtimeConfigOf(demoRuntimeConfigText());
    allApi = runtimeConfigOf(allApiRuntimeConfigText());
  });

  test('registers the foundation services by type', () {
    final locator = createServiceLocator();
    registerFoundationServices(locator, demo);

    expect(identical(locator.get<RuntimeConfig>(), demo), isTrue);
    expect(locator.get<DataSourcePolicy>().mockModules, ApiModule.values);
    expect(
      locator.get<AppScope>(),
      OrganizationAppScope(organizationId: demo.client.organizationId),
    );
    // Singletons: the same instance every time.
    expect(
      identical(
        locator.get<DataSourcePolicy>(),
        locator.get<DataSourcePolicy>(),
      ),
      isTrue,
    );
  });

  test('separate locators are isolated and the global one is untouched', () {
    final first = createServiceLocator();
    final second = createServiceLocator();
    registerFoundationServices(first, demo);

    expect(second.isRegistered<RuntimeConfig>(), isFalse);
    expect(second.isRegistered<DataSourcePolicy>(), isFalse);
    expect(GetIt.I.isRegistered<RuntimeConfig>(), isFalse);
    expect(identical(first, GetIt.I), isFalse);

    registerFoundationServices(second, allApi);
    expect(first.get<DataSourcePolicy>().usesAnyApi, isFalse);
    expect(second.get<DataSourcePolicy>().usesAnyApi, isTrue);
  });

  test('registering twice fails and keeps the first registration', () {
    final locator = createServiceLocator();
    registerFoundationServices(locator, demo);
    expect(
      () => registerFoundationServices(locator, allApi),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          contains('already registered'),
        ),
      ),
    );
    expect(identical(locator.get<RuntimeConfig>(), demo), isTrue);
    expect(locator.get<DataSourcePolicy>().usesAnyApi, isFalse);
  });

  test('a conflicting earlier registration of one type is not replaced', () {
    final locator = createServiceLocator()
      ..registerSingleton<AppScope>(OrganizationAppScope(organizationId: 'x'));
    expect(
      () => registerFoundationServices(locator, demo),
      throwsA(isA<StateError>()),
    );
    // Nothing was registered: no partial foundation.
    expect(locator.isRegistered<RuntimeConfig>(), isFalse);
    expect(locator.isRegistered<DataSourcePolicy>(), isFalse);
    expect(locator.isRegistered<BlockingCubit>(), isFalse);
    expect(locator.get<AppScope>().organizationId, 'x');
  });

  test('registers the blocking cubit, not blocking', () {
    for (final config in [demo, allApi]) {
      final locator = createServiceLocator();
      registerFoundationServices(locator, config);
      final cubit = locator.get<BlockingCubit>();
      expect(cubit.state, const NoBlocking());
      expect(cubit.isClosed, isFalse);
      expect(identical(locator.get<BlockingCubit>(), cubit), isTrue);
    }
  });

  test('an earlier blocking cubit is not replaced', () async {
    final earlier = BlockingCubit();
    addTearDown(earlier.close);
    final locator = createServiceLocator()
      ..registerSingleton<BlockingCubit>(earlier);
    expect(
      () => registerFoundationServices(locator, demo),
      throwsA(
        isA<StateError>().having(
          (e) => e.message,
          'message',
          contains('BlockingCubit'),
        ),
      ),
    );
    expect(identical(locator.get<BlockingCubit>(), earlier), isTrue);
    expect(locator.isRegistered<RuntimeConfig>(), isFalse);
  });

  test('resetting the locator closes the blocking cubit', () async {
    final locator = createServiceLocator();
    registerFoundationServices(locator, demo);
    final cubit = locator.get<BlockingCubit>();
    await locator.reset();
    expect(cubit.isClosed, isTrue);
    expect(locator.isRegistered<BlockingCubit>(), isFalse);
  });

  test('an invalid configuration registers nothing', () {
    final invalid = demo.copyWith(
      runtime: demo.runtime.copyWith(
        api: const ApiSettings(
          dataSource: DataSourceMode.mock,
          dataSourceOverrides: {ApiModule.sessions: DataSourceMode.api},
        ),
      ),
    );
    final locator = createServiceLocator();
    expect(
      () => registerFoundationServices(locator, invalid),
      throwsA(isA<StateError>()),
    );
    expect(locator.isRegistered<RuntimeConfig>(), isFalse);
    expect(locator.isRegistered<DataSourcePolicy>(), isFalse);
    expect(locator.isRegistered<AppScope>(), isFalse);
    expect(locator.isRegistered<BlockingCubit>(), isFalse);
  });

  test('no networking service is registered', () {
    for (final config in [demo, allApi]) {
      final locator = createServiceLocator();
      registerFoundationServices(locator, config);
      expect(locator.isRegistered<Dio>(), isFalse);
    }
  });
}
