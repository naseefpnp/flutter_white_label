import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/app/shell/configured_navigation_shell.dart';
import 'package:go_router/go_router.dart';
import 'package:material_ui/material_ui.dart';

/// The top-level shell of an organization-mode app (mobile_architecture.md
/// §11–12): the configured `navigation` of the organization's app. Event
/// destinations without a selected event lead to "Select an event first"
/// (D4); the nested event shell under `/events/:eventId` is checkpoint 6.
class OrganizationModeShell extends StatelessWidget {
  const OrganizationModeShell({
    super.key,
    required this.config,
    required this.items,
    required this.navigationShell,
  });

  final RuntimeConfig config;
  final List<ShellItem> items;
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => ConfiguredNavigationShell(
    title: config.client.displayName,
    style: config.runtime.navigation.style,
    items: items,
    defaultLocale: config.runtime.localization.defaultLocale,
    currentIndex: navigationShell.currentIndex,
    onSelect: (index) => selectBranch(navigationShell, index),
    body: navigationShell,
  );
}

/// The top-level shell of an event-mode app: the configured `navigation`
/// of the single fixed event, whose home is `/`.
class EventModeShell extends StatelessWidget {
  const EventModeShell({
    super.key,
    required this.config,
    required this.items,
    required this.navigationShell,
  });

  final RuntimeConfig config;
  final List<ShellItem> items;
  final StatefulNavigationShell navigationShell;

  @override
  Widget build(BuildContext context) => ConfiguredNavigationShell(
    title: config.client.displayName,
    style: config.runtime.navigation.style,
    items: items,
    defaultLocale: config.runtime.localization.defaultLocale,
    currentIndex: navigationShell.currentIndex,
    onSelect: (index) => selectBranch(navigationShell, index),
    body: navigationShell,
  );
}

/// Switches a top-level shell to the branch at [index]. Selecting the
/// current item again returns to its first page.
void selectBranch(StatefulNavigationShell navigationShell, int index) =>
    navigationShell.goBranch(
      index,
      initialLocation: index == navigationShell.currentIndex,
    );
