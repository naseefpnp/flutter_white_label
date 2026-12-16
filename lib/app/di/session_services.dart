import 'package:flutter_white_label/core/auth_session/authenticated_executor.dart';
import 'package:flutter_white_label/core/auth_session/session_access_token_source.dart';
import 'package:flutter_white_label/core/auth_session/session_controller.dart';
import 'package:flutter_white_label/core/auth_session/session_reader.dart';
import 'package:flutter_white_label/core/auth_session/session_refresh_coordinator.dart';
import 'package:flutter_white_label/core/auth_session/token_refresher.dart';
import 'package:flutter_white_label/core/auth_session/token_store.dart';
import 'package:flutter_white_label/core/errors/repository_guard.dart';
import 'package:flutter_white_label/core/network/interceptors/access_token_interceptor.dart';
import 'package:flutter_white_label/core/time/clock.dart';
import 'package:get_it/get_it.dart';

/// Registers the session services in [locator] (Phase 1 step 5). The
/// caller chooses the [store] and the [refresher]; this function never
/// does. The API configuration passes a `SecureTokenStore` and a
/// `RemoteTokenRefresher`; the mock variant (Step 6) its own.
///
/// [refresher] is a factory, called once when the refresh coordinator is
/// first needed: the remote refresher uses the `ApiClient`, whose access
/// tokens come from the session registered here.
///
/// Registered (needs the foundation services and, when the executor is
/// first used, the [RepositoryGuard] of `registerErrorHandlingServices`):
///
/// * [SessionController], created now (no I/O; restoring is the caller's
///   step), and the same object as [SessionReader]. The locator closes it.
/// * [AccessTokenSource], [SessionRefreshCoordinator] and
///   [AuthenticatedExecutor], created on first use.
///
/// Registering does not touch storage or the network. Registering twice is
/// a [StateError] and registers nothing.
void registerSessionServices(
  GetIt locator, {
  required TokenStore store,
  required TokenRefresher Function() refresher,
  Clock clock = const SystemClock(),
}) {
  if (locator.isRegistered<SessionController>() ||
      locator.isRegistered<SessionReader>()) {
    throw StateError(
      'Session services are already registered; register them once per '
      'service locator.',
    );
  }
  final session = SessionController(store: store);
  locator
    ..registerSingleton<SessionController>(
      session,
      dispose: (controller) => controller.dispose(),
    )
    ..registerSingleton<SessionReader>(session)
    ..registerLazySingleton<AccessTokenSource>(
      () => SessionAccessTokenSource(session),
    )
    ..registerLazySingleton<SessionRefreshCoordinator>(
      () => SessionRefreshCoordinator(
        session: session,
        refresher: refresher(),
        clock: clock,
      ),
    )
    ..registerLazySingleton<AuthenticatedExecutor>(
      () => AuthenticatedExecutor(
        session: session,
        refresh: locator<SessionRefreshCoordinator>(),
        guard: locator<RepositoryGuard>(),
        clock: clock,
      ),
    );
}
