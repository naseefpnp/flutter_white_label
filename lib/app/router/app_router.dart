import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/app/router/blocking_gate.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/router/organization_event_routes.dart';
import 'package:flutter_white_label/app/router/route_guards.dart';
import 'package:flutter_white_label/app/shell/blocking_screens.dart';
import 'package:flutter_white_label/app/shell/configured_navigation_shell.dart';
import 'package:flutter_white_label/app/shell/mode_shells.dart';
import 'package:flutter_white_label/core/l10n/localized_text.dart';
import 'package:flutter_white_label/core/scope/app_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Builds the app's router from the validated configuration and the app
/// scope (mobile_architecture.md §11). Called only after successful startup.
///
/// - Navigation items (`runtime.navigation.items`, in order) become the
///   branches of one `StatefulShellRoute`, presented by the mode's shell.
///   Items with no route (unknown or `workflow:` destinations), disabled
///   features, destinations invalid in this mode and duplicates are left
///   out.
/// - Every other destination keeps a route outside the shell, so deep links
///   are guarded too: a disabled feature shows "Not available"; a
///   destination invalid in this mode, a wrong event ID or an unknown path
///   redirects to `/`.
/// - Organization mode adds the event context under `/events/:eventId`
///   with its own shell from `navigation.eventShell`
///   ([organizationEventRoutes]). Event mode has the fixed event only.
/// - Event pages get an [EventScope]: the fixed event in event mode, the
///   event in the route in organization mode.
/// - Blocking states take precedence over everything ([gate]): the first
///   top-level redirect sends every location to `/blocked` while blocked,
///   and back to the remembered destination afterwards. The gate is the
///   router's `refreshListenable`, so state changes re-run the redirects
///   without rebuilding the router. The authentication guard comes second.
/// - Pages are temporary placeholders until features exist.
GoRouter buildAppRouter({
  required RuntimeConfig config,
  required AppScope scope,
  required BlockingGate gate,
  AuthGuard authGuard = const NoAuthGuard(),
  String initialLocation = AppPaths.home,
}) {
  final guards = RouteGuards(
    features: config.runtime.features,
    scope: scope,
    authGuard: authGuard,
  );
  final items = shellItemsOf(config, scope, guards);
  final inShell = {for (final item in items) item.destination};

  Widget placeholder(String destination, {required bool standalone}) =>
      PlaceholderDestinationPage(
        destination: destination,
        title: _titleOf(config, destination),
        standalone: standalone,
      );

  /// Event mode: pages of the fixed event (its home and event
  /// destinations) get its [EventScope].
  Widget inEvent(DestinationRoute route, Widget page) => switch (scope) {
    EventAppScope(:final eventId) when AppPaths.isEventContext(route) =>
      EventScopeProvider(scope: EventScope(eventId), child: page),
    _ => page,
  };

  Widget selectEvent(BuildContext context, String destination, bool alone) {
    final directory = destinationRouteOf('eventDirectory')!;
    final canBrowse = guards.accessOf(directory) == DestinationAccess.allowed;
    return SelectEventFirstPage(
      title: _titleOf(config, destination),
      standalone: alone,
      onBrowseEvents: canBrowse ? () => context.go(directory.segment) : null,
    );
  }

  /// The route of [route] as a shell branch or standalone page.
  GoRoute routeFor(DestinationRoute route, {required bool standalone}) =>
      switch ((route.kind, scope)) {
        (DestinationKind.event, EventAppScope()) => GoRoute(
          path: AppPaths.patternOf(route),
          redirect: (_, state) => guards.eventRedirect(
            state.pathParameters['eventId'],
            isEventHome: false,
          ),
          builder: (_, _) => inEvent(
            route,
            guards.accessOf(route) == DestinationAccess.allowed
                ? placeholder(route.destination, standalone: standalone)
                : const NotAvailablePage(),
          ),
        ),
        (DestinationKind.event, OrganizationAppScope()) => GoRoute(
          path: AppPaths.locationOf(route, scope),
          builder: (context, _) =>
              selectEvent(context, route.destination, standalone),
        ),
        _ => GoRoute(
          path: route.segment,
          redirect: (_, _) => guards.modeRedirect(route),
          builder: (_, _) => inEvent(
            route,
            guards.accessOf(route) == DestinationAccess.allowed
                ? placeholder(route.destination, standalone: standalone)
                : const NotAvailablePage(),
          ),
        ),
      };

  final shellRoutes = [
    for (final item in items)
      routeFor(
        destinationRouteOf(item.destination)!,
        standalone: false,
      ),
  ];

  return GoRouter(
    initialLocation: initialLocation,
    refreshListenable: gate,
    // Guard order: blocking states, then authentication; route-level
    // redirects (mode, event) follow.
    redirect: (_, state) =>
        gate.redirect(state.uri) ?? guards.authGuard.redirect(state.uri),
    // Unknown paths and malformed locations go home.
    onException: (_, _, router) => router.go(AppPaths.home),
    routes: [
      GoRoute(
        path: AppPaths.blocked,
        builder: (_, _) => ListenableBuilder(
          listenable: gate,
          builder: (_, _) => BlockingScreen(state: gate.state),
        ),
      ),
      if (items.isNotEmpty)
        StatefulShellRoute.indexedStack(
          builder: (_, _, navigationShell) => switch (scope) {
            EventAppScope() => EventModeShell(
              config: config,
              items: items,
              navigationShell: navigationShell,
            ),
            OrganizationAppScope() => OrganizationModeShell(
              config: config,
              items: items,
              navigationShell: navigationShell,
            ),
          },
          branches: [
            for (final (index, route) in shellRoutes.indexed)
              StatefulShellBranch(
                initialLocation: AppPaths.locationOf(
                  destinationRouteOf(items[index].destination)!,
                  scope,
                ),
                routes: [route],
              ),
          ],
        ),
      // Destinations that are not navigation items (deep links).
      for (final route in destinationRoutes)
        if (!inShell.contains(route.destination) &&
            !(route.kind == DestinationKind.event &&
                scope is OrganizationAppScope))
          routeFor(route, standalone: true),
      GoRoute(
        path: AppPaths.selectEventPattern,
        redirect: (_, state) =>
            guards.selectEventRedirect(state.pathParameters['destination']),
        builder: (context, state) {
          final destination = state.pathParameters['destination']!;
          final route = destinationRouteOf(destination)!;
          return guards.accessOf(route) == DestinationAccess.allowed
              ? selectEvent(context, destination, true)
              : const NotAvailablePage();
        },
      ),
      ...switch (scope) {
        // The fixed event's home is `/`: `/events/<any>` redirects there.
        EventAppScope() => [
          GoRoute(
            path: AppPaths.eventPattern,
            redirect: (_, state) => guards.eventRedirect(
              state.pathParameters['eventId'],
              isEventHome: true,
            ),
            // Never reached: always redirected.
            builder: (_, _) => const SizedBox.shrink(),
          ),
        ],
        OrganizationAppScope() => organizationEventRoutes(
          config: config,
          guards: guards,
        ),
      },
    ],
  );
}

/// The navigation items of [config] that are shown in [scope], in
/// configured order.
List<ShellItem> shellItemsOf(
  RuntimeConfig config,
  AppScope scope,
  RouteGuards guards,
) {
  final seen = <String>{};
  return [
    for (final item in config.runtime.navigation.items)
      if (destinationRouteOf(item.destination) case final route?)
        if (guards.accessOf(route) == DestinationAccess.allowed &&
            guards.modeRedirect(route) == null &&
            seen.add(item.destination))
          ShellItem(
            destination: item.destination,
            labels: item.label,
            iconKey: item.icon,
          ),
  ];
}

/// A page title for [destination]: its configured label in the default
/// locale if it is a navigation item, else the destination key.
String _titleOf(RuntimeConfig config, String destination) {
  for (final item in config.runtime.navigation.items) {
    if (item.destination == destination) {
      return localizedText(
        item.label,
        localeTag: null,
        defaultLocale: config.runtime.localization.defaultLocale,
      );
    }
  }
  return destination;
}
