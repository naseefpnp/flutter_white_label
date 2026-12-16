import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/app/router/destination_pages.dart';
import 'package:flutter_white_label/app/router/route_guards.dart';
import 'package:flutter_white_label/app/shell/configured_navigation_shell.dart';
import 'package:flutter_white_label/app/shell/organization_event_shell.dart';
import 'package:flutter_white_label/core/l10n/localized_text.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';
import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Organization mode: the routes of the event context under
/// `/events/:eventId` (Step 4 checkpoint 6, decisions D1–D7).
///
/// - The event is the one in the URL, chosen by the user. Routes never
///   produce an event ID themselves, nothing is persisted, and any
///   non-empty opaque ID is accepted ([RouteGuards.eventRedirect]).
/// - Event-context destinations (`home` as the event home, and event
///   destinations) that are `navigation.eventShell` items live in one plain
///   `ShellRoute`. Plain, not stateful: branches would need a concrete
///   event ID as their initial location, and would keep pages of a
///   previous event.
/// - The other event-context destinations, and all of them when no event
///   shell is configured, are standalone pages with an exit action.
/// - Disabled features show "Not available", also by direct URL.
/// - Every page gets the [EventScope] of the route.
List<RouteBase> organizationEventRoutes({
  required RuntimeConfig config,
  required RouteGuards guards,
}) {
  final shell = config.runtime.navigation.eventShell;
  final items = shell == null
      ? const <ShellItem>[]
      : eventShellItemsOf(shell, guards);
  final shellDestinations = <String>[
    for (final item in items)
      if (AppPaths.isEventContext(destinationRouteOf(item.destination)!))
        item.destination,
  ];
  final directory = destinationRouteOf('eventDirectory')!;
  final exitLocation = guards.accessOf(directory) == DestinationAccess.allowed
      ? directory.segment
      : AppPaths.home;
  final contextRoutes = destinationRoutes.where(AppPaths.isEventContext);

  String pathOf(DestinationRoute route) => route.destination == 'home'
      ? AppPaths.eventPattern
      : AppPaths.patternOf(route);

  String? redirect(GoRouterState state, DestinationRoute route) =>
      guards.eventRedirect(
        state.pathParameters['eventId'],
        isEventHome: route.destination == 'home',
      );

  String titleOf(DestinationRoute route) => _eventTitleOf(config, route);

  Widget content(DestinationRoute route) =>
      guards.accessOf(route) == DestinationAccess.allowed
      ? PlaceholderDestinationPage(
          destination: route.destination,
          title: titleOf(route),
        )
      : const NotAvailablePage(standalone: false);

  EventScope scopeOf(GoRouterState state) =>
      EventScope(state.pathParameters['eventId']!);

  return [
    if (shell != null && shellDestinations.isNotEmpty)
      ShellRoute(
        builder: (context, state, child) {
          final current = state.topRoute;
          final index = items.indexWhere(
            (item) =>
                current is GoRoute &&
                current.path == pathOf(destinationRouteOf(item.destination)!),
          );
          return EventScopeProvider(
            scope: scopeOf(state),
            child: OrganizationEventShell(
              config: config,
              shell: shell,
              items: items,
              eventId: scopeOf(state).eventId,
              currentIndex: index,
              exitLocation: exitLocation,
              child: child,
            ),
          );
        },
        routes: [
          for (final route in contextRoutes)
            if (shellDestinations.contains(route.destination))
              GoRoute(
                path: pathOf(route),
                redirect: (_, state) => redirect(state, route),
                builder: (_, _) => content(route),
              ),
        ],
      ),
    for (final route in contextRoutes)
      if (!shellDestinations.contains(route.destination))
        GoRoute(
          path: pathOf(route),
          redirect: (_, state) => redirect(state, route),
          builder: (_, state) => EventScopeProvider(
            scope: scopeOf(state),
            child: StandaloneEventPage(
              title: titleOf(route),
              exitLocation: exitLocation,
              child: content(route),
            ),
          ),
        ),
  ];
}

/// The items of [shell] shown in the event shell, in configured order:
/// unknown (including `workflow:`), disabled and duplicate destinations are
/// left out. App and account destinations stay (D5); selecting one opens
/// its organization-level page.
List<ShellItem> eventShellItemsOf(NavigationShell shell, RouteGuards guards) {
  final seen = <String>{};
  return [
    for (final item in shell.items)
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

/// A page title inside an event: the destination's `eventShell` label in
/// the default locale, else its top-level navigation label, else the
/// destination key ("Event" for the event home).
String _eventTitleOf(RuntimeConfig config, DestinationRoute route) {
  final navigation = config.runtime.navigation;
  final candidates = [
    ...?navigation.eventShell?.items,
    if (route.destination != 'home') ...navigation.items,
  ];
  for (final item in candidates) {
    if (item.destination == route.destination) {
      return localizedText(
        item.label,
        localeTag: null,
        defaultLocale: config.runtime.localization.defaultLocale,
      );
    }
  }
  return route.destination == 'home' ? 'Event' : route.destination;
}
