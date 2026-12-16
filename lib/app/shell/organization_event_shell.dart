import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/router/app_routes.dart';
import 'package:flutter_white_label/app/shell/configured_navigation_shell.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// Organization mode: the navigation inside one event, from
/// `navigation.eventShell` (configuration spec §3.9; mobile_architecture.md
/// §11). Used by a plain `ShellRoute` under `/events/:eventId`, a sibling
/// of the organization shell: entering an event replaces the organization
/// navigation, and [ExitEventButton] returns to it.
///
/// The current item follows the URL. Items for `home` and event
/// destinations open inside this event; any other configured item opens
/// its organization-level page, which leaves the event.
class OrganizationEventShell extends StatelessWidget {
  const OrganizationEventShell({
    super.key,
    required this.config,
    required this.shell,
    required this.items,
    required this.eventId,
    required this.currentIndex,
    required this.exitLocation,
    required this.child,
  });

  final RuntimeConfig config;

  /// The configured `navigation.eventShell`.
  final NavigationShell shell;

  /// Its items after filtering (see `eventShellItemsOf`).
  final List<ShellItem> items;

  /// The event in the route (opaque; not loaded or verified).
  final String eventId;

  /// The index in [items] of the current page.
  final int currentIndex;

  /// Where [ExitEventButton] goes.
  final String exitLocation;

  final Widget child;

  @override
  Widget build(BuildContext context) => ConfiguredNavigationShell(
    title: config.client.displayName,
    style: shell.style,
    items: items,
    defaultLocale: config.runtime.localization.defaultLocale,
    currentIndex: currentIndex,
    onSelect: (index) => context.go(
      AppPaths.eventContextLocationOf(
        destinationRouteOf(items[index].destination)!,
        eventId,
      ),
    ),
    body: child,
    actions: [ExitEventButton(location: exitLocation)],
  );
}

/// A page of an organization-mode event that has no place in the event
/// shell (or when no event shell is configured): its own app bar with
/// [ExitEventButton].
class StandaloneEventPage extends StatelessWidget {
  const StandaloneEventPage({
    super.key,
    required this.title,
    required this.exitLocation,
    required this.child,
  });

  final String title;
  final String exitLocation;
  final Widget child;

  @override
  Widget build(BuildContext context) => Scaffold(
    appBar: AppBar(
      title: Text(title),
      actions: [ExitEventButton(location: exitLocation)],
    ),
    body: child,
  );
}

/// Leaves the event context for the organization level (`context.go`, so
/// no event page stays on the stack).
class ExitEventButton extends StatelessWidget {
  const ExitEventButton({super.key, required this.location});

  static const String tooltip = 'Back to organization';

  final String location;

  @override
  Widget build(BuildContext context) => IconButton(
    icon: const Icon(Icons.close),
    tooltip: tooltip,
    onPressed: () => context.go(location),
  );
}
