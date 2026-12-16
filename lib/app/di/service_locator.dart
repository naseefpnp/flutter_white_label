import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/di/data_source_policy.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:get_it/get_it.dart';

/// A new, empty service locator. The app creates its own instance at
/// startup and tests create one each, so nothing depends on the global
/// `GetIt.I`.
GetIt createServiceLocator() => GetIt.asNewInstance();

/// Registers the Phase 1 step 4 foundation services in [locator], in this
/// order:
///
/// 1. [RuntimeConfig]: the validated configuration (only startup's
///    configuration gate provides one).
/// 2. [DataSourcePolicy], built from it.
/// 3. [AppScope], built from it.
/// 4. [BlockingCubit], starting at `NoBlocking` (nothing sets a blocking
///    state in this step). The locator owns it: resetting the locator
///    closes it.
///
/// The derived services are built before anything is registered, so an
/// invalid configuration (which they reject) leaves [locator] unchanged.
/// Registering into a locator that already holds any of these types is a
/// [StateError]: nothing is replaced and nothing is registered.
///
/// Later steps add their registrations after these (mobile_architecture.md
/// §9): networking in step 5, mock overrides in step 6, features later.
void registerFoundationServices(GetIt locator, RuntimeConfig config) {
  final policy = DataSourcePolicy.fromRuntimeConfig(config);
  final scope = AppScope.fromRuntimeConfig(config);

  final existing = [
    if (locator.isRegistered<RuntimeConfig>()) 'RuntimeConfig',
    if (locator.isRegistered<DataSourcePolicy>()) 'DataSourcePolicy',
    if (locator.isRegistered<AppScope>()) 'AppScope',
    if (locator.isRegistered<BlockingCubit>()) 'BlockingCubit',
  ];
  if (existing.isNotEmpty) {
    throw StateError(
      'Foundation services are already registered (${existing.join(', ')}); '
      'register them once per service locator.',
    );
  }

  locator
    ..registerSingleton<RuntimeConfig>(config)
    ..registerSingleton<DataSourcePolicy>(policy)
    ..registerSingleton<AppScope>(scope)
    ..registerSingleton<BlockingCubit>(
      BlockingCubit(),
      dispose: (cubit) => cubit.close(),
    );
}
