import 'package:client_config/client_config.dart';
import 'package:dio/dio.dart';
import 'package:flutter_white_label/app/bootstrap/platform_services.dart';
import 'package:flutter_white_label/app/di/session_services.dart';
import 'package:flutter_white_label/core/auth_session/remote_token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/secure_token_store.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/blocking/blocking_cubit.dart';
import 'package:flutter_white_label/core/errors/global_failure_handler.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/network/api_client.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:flutter_white_label/core/network/api_dio.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/network/interceptors/api_logging_interceptor.dart';
import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/network/secure_device_id_provider.dart';
import 'package:flutter_white_label/core/storage/secure_key_value_store.dart';
import 'package:get_it/get_it.dart';

/// Registers the error handling every configuration uses (decision P-2):
/// [GlobalFailureHandler] (on the foundation [BlockingCubit]) and
/// [RepositoryGuard]. Pure objects; no I/O.
///
/// Registering twice is a [StateError] and registers nothing.
void registerErrorHandlingServices(GetIt locator) {
  if (locator.isRegistered<GlobalFailureHandler>() ||
      locator.isRegistered<RepositoryGuard>()) {
    throw StateError(
      'Error handling services are already registered; register them once '
      'per service locator.',
    );
  }
  final handler = GlobalFailureHandler(locator<BlockingCubit>());
  locator
    ..registerSingleton<GlobalFailureHandler>(handler)
    ..registerSingleton<RepositoryGuard>(RepositoryGuard(handler: handler));
}

/// Registers the API network and session services for [config], which
/// must use the API for at least one module (Phase 1 step 5, checkpoint 6):
///
/// * [ApiConfig] and the [SecureKeyValueStore] (from [platform]), created
///   now: neither performs I/O.
/// * [RequestContext] (installed app version, secure device ID, platform
///   locale), [Dio] and [ApiClient], created on first use; the locator
///   closes Dio. API request logging is on only where
///   [apiLoggingAllowed] allows it for [compiled].
/// * The session services (`registerSessionServices`) with a
///   [SecureTokenStore] bound to the environment and API base URL, and a
///   [RemoteTokenRefresher] on the [ApiClient].
///
/// Nothing here reads storage or sends a request; restoring the session is
/// a separate startup step. Throws a [StateError] (and should be treated
/// as a startup failure) for a configuration without an API base URL or
/// already registered services.
void registerNetworkServices(
  GetIt locator, {
  required RuntimeConfig config,
  required BuildVariant compiled,
  required PlatformServices platform,
}) {
  if (locator.isRegistered<ApiConfig>() ||
      locator.isRegistered<ApiClient>() ||
      locator.isRegistered<SecureKeyValueStore>()) {
    throw StateError(
      'Network services are already registered; register them once per '
      'service locator.',
    );
  }
  final apiConfig = ApiConfig.fromRuntimeConfig(config);
  final binding = SessionBinding.of(config, apiConfig);
  final storage = platform.secureStore();

  locator
    ..registerSingleton<ApiConfig>(apiConfig)
    ..registerSingleton<SecureKeyValueStore>(storage)
    ..registerLazySingleton<RequestContext>(
      () => RequestContext.fromRuntimeConfig(
        config,
        platform: ApiPlatform.current(),
        appVersion: platform.resolveAppVersion(),
        deviceId: SecureDeviceIdProvider(storage: storage),
      ),
    )
    ..registerLazySingleton<Dio>(
      () => createApiDio(
        config: apiConfig,
        context: locator<RequestContext>(),
        accessTokens: locator<AccessTokenSource>(),
        logSink: apiLoggingAllowed(compiled: compiled) ? developerApiLog : null,
        adapter: platform.httpAdapter,
      ),
      dispose: (dio) => dio.close(force: true),
    )
    ..registerLazySingleton<ApiClient>(() => ApiClient(locator<Dio>()));

  registerSessionServices(
    locator,
    store: SecureTokenStore(storage: storage, binding: binding),
    refresher: () => RemoteTokenRefresher(locator<ApiClient>()),
    clock: platform.clock,
  );
}
