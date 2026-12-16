import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';

/// The authentication guard slot (mobile_architecture.md §11; Step 4
/// decision D5). Returns a location to redirect to, or null to allow.
///
/// Authentication and sessions arrive in Phase 3; until then the router
/// uses [NoAuthGuard]. Guards are UX only; the API enforces access.
abstract interface class AuthGuard {
  String? redirect(Uri location);
}

/// Allows every location. No route requires authentication yet, and no
/// authentication state exists.
final class NoAuthGuard implements AuthGuard {
  const NoAuthGuard();

  @override
  String? redirect(Uri location) => null;
}

/// Whether a destination's page may be shown.
enum DestinationAccess {
  /// Show the destination.
  allowed,

  /// Its feature is disabled: show "Not available" (deep links included).
  featureDisabled,
}

/// Route access decisions from the validated configuration and the app
/// scope (mobile_architecture.md §11). Pure; holds no state of its own.
///
/// Order, as specified: blocking states (`BlockingGate`) → authentication
/// ([authGuard]) → feature enabled ([accessOf]) → mode
/// ([modeRedirect], [eventRedirect]).
final class RouteGuards {
  const RouteGuards({
    required this.features,
    required this.scope,
    this.authGuard = const NoAuthGuard(),
  });

  final RuntimeFeatures features;
  final AppScope scope;
  final AuthGuard authGuard;

  /// Feature check: a destination whose feature is disabled is never shown,
  /// whether opened from navigation or by URL.
  DestinationAccess accessOf(DestinationRoute route) {
    final feature = route.feature;
    return feature == null || features.isEnabled(feature)
        ? DestinationAccess.allowed
        : DestinationAccess.featureDisabled;
  }

  /// Mode check: organization-only destinations redirect to `/` in event
  /// mode, and so does the "Select an event first" state, which only
  /// exists in organization mode.
  String? modeRedirect(DestinationRoute route) =>
      route.organizationOnly && scope is EventAppScope ? AppPaths.home : null;

  /// Event check for `/events/:eventId` and `/events/:eventId/...`:
  /// - event mode: only the fixed event is valid; any other ID redirects to
  ///   `/`. The fixed event's own home is `/`, so `/events/<fixed>` also
  ///   redirects to `/`. The app never switches to another event;
  /// - organization mode: the event in the route is the user's choice (D4:
  ///   never invented or preselected). Any non-empty ID is accepted. IDs
  ///   are opaque (api_contract.md: never parsed), so there is no format
  ///   check, and whether the event exists is unknown until event data is
  ///   loaded (Phase 4). A missing or empty ID redirects to `/`.
  String? eventRedirect(String? eventId, {required bool isEventHome}) =>
      switch (scope) {
        EventAppScope(eventId: final fixed)
            when eventId == fixed && !isEventHome =>
          null,
        OrganizationAppScope() when eventId != null && eventId.isNotEmpty =>
          null,
        _ => AppPaths.home,
      };

  /// The "Select an event first" state is valid only in organization mode
  /// and only for event destinations.
  String? selectEventRedirect(String? destination) {
    final route = destination == null ? null : destinationRouteOf(destination);
    return scope is OrganizationAppScope && route?.kind == DestinationKind.event
        ? null
        : AppPaths.home;
  }
}
