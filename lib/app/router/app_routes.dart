import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';

/// Where a destination lives (mobile_architecture.md §11; Step 4 decision
/// D4).
enum DestinationKind {
  /// Application level: `home` at `/`, `eventDirectory` at `/events`,
  /// `membership` at `/membership`.
  app,

  /// The signed-in account's area under `/me`.
  account,

  /// Belongs to one event: under `/events/:eventId/...`.
  event,
}

/// The route of one navigation destination.
final class DestinationRoute {
  const DestinationRoute(this.destination, this.kind, this.segment);

  /// The configuration destination key (`fixedNavigationDestinations`).
  final String destination;

  final DestinationKind kind;

  /// The path for app and account destinations; for event destinations the
  /// segment after `/events/:eventId/`.
  final String segment;

  /// The feature that must be enabled, or null for `home` and `profile`.
  FeatureKey? get feature => featureForDestination[destination];

  /// Only valid in organization mode (configuration spec §3.9).
  bool get organizationOnly =>
      organizationOnlyDestinations.contains(destination);
}

/// The route of every fixed destination of schema 1.0, the single mapping
/// used by the router, the shells and the guards. `workflow:` destinations
/// have no route until custom workflows exist (ADR-029); they and any other
/// unknown destination are omitted from navigation.
const List<DestinationRoute> destinationRoutes = [
  DestinationRoute('home', DestinationKind.app, '/'),
  DestinationRoute('eventDirectory', DestinationKind.app, '/events'),
  DestinationRoute('myEvents', DestinationKind.account, '/me/events'),
  DestinationRoute('sessions', DestinationKind.event, 'sessions'),
  DestinationRoute('speakers', DestinationKind.event, 'speakers'),
  DestinationRoute('registration', DestinationKind.event, 'register'),
  DestinationRoute('community', DestinationKind.event, 'community'),
  DestinationRoute('membership', DestinationKind.app, '/membership'),
  DestinationRoute('cme', DestinationKind.account, '/me/cme'),
  DestinationRoute('certificates', DestinationKind.account, '/me/certificates'),
  DestinationRoute(
    'notifications',
    DestinationKind.account,
    '/me/notifications',
  ),
  DestinationRoute('profile', DestinationKind.account, '/me'),
];

/// The route of [destination], or null if it has none.
DestinationRoute? destinationRouteOf(String destination) {
  for (final route in destinationRoutes) {
    if (route.destination == destination) return route;
  }
  return null;
}

/// Route path patterns and locations.
abstract final class AppPaths {
  static const String home = '/';

  /// The blocking screen (app disabled, update required, maintenance).
  /// Reachable only while a blocking state is active (`BlockingGate`).
  static const String blocked = '/blocked';

  /// Event home (organization mode) and the parent of event destinations.
  static const String eventPattern = '/events/:eventId';

  /// Organization mode: the "Select an event first" state for an event
  /// destination opened without an event (D4).
  static const String selectEventPattern = '/select-event/:destination';

  /// The route template of [route] (with `:eventId` for event
  /// destinations).
  static String patternOf(DestinationRoute route) => switch (route.kind) {
    DestinationKind.event => '$eventPattern/${route.segment}',
    _ => route.segment,
  };

  /// The location a navigation item for [route] opens in [scope]:
  /// - event destinations in event mode: under the fixed event;
  /// - event destinations in organization mode: the "Select an event first"
  ///   state (no event is chosen or invented);
  /// - everything else: its own path.
  static String locationOf(DestinationRoute route, AppScope scope) =>
      switch ((route.kind, scope)) {
        (DestinationKind.event, EventAppScope(:final eventId)) =>
          '/events/$eventId/${route.segment}',
        (DestinationKind.event, OrganizationAppScope()) =>
          '/select-event/${route.destination}',
        _ => route.segment,
      };

  /// The event home of [eventId] (organization mode).
  static String eventHomeOf(String eventId) =>
      '/events/${Uri.encodeComponent(eventId)}';

  /// The location an item of the organization-mode event shell opens inside
  /// event [eventId]:
  /// - `home`: the event home, `/events/<eventId>`;
  /// - event destinations: `/events/<eventId>/<segment>`;
  /// - every other destination: its own organization-level path, which
  ///   leaves the event.
  ///
  /// The opaque ID is percent-encoded as one path segment, never parsed.
  static String eventContextLocationOf(
    DestinationRoute route,
    String eventId,
  ) => switch (route) {
    DestinationRoute(destination: 'home') => eventHomeOf(eventId),
    DestinationRoute(kind: DestinationKind.event) =>
      '${eventHomeOf(eventId)}/${route.segment}',
    _ => route.segment,
  };

  /// Whether [route] opens inside the organization-mode event context:
  /// `home` (as the event home) and the event destinations.
  static bool isEventContext(DestinationRoute route) =>
      route.destination == 'home' || route.kind == DestinationKind.event;
}
