import 'package:client_config/client_config.dart';
import 'package:flutter_white_label/core/l10n/localized_text.dart';
import 'package:material_ui/material_ui.dart';

/// One configured navigation item, resolved for this app.
final class ShellItem {
  const ShellItem({
    required this.destination,
    required this.labels,
    required this.iconKey,
  });

  final String destination;

  /// Locale → label, as configured.
  final Map<String, String> labels;

  /// Configured icon key. Mapped to icons by the design system (Phase 2);
  /// until then every item uses a neutral icon.
  final String iconKey;
}

/// The configured navigation presentation shared by every shell: bottom
/// tabs or a drawer, as the configured `style` says, around [body]. Items
/// appear in configured order. Fewer than two tab items fall back to a
/// single page without a tab bar (configuration spec §3.9). Basic Material
/// widgets only (Phase 2 brings the design system).
///
/// It does not know how navigation is implemented: the top-level shells
/// adapt a `StatefulNavigationShell` (one branch per item), the
/// organization-mode event shell a plain `ShellRoute`.
class ConfiguredNavigationShell extends StatelessWidget {
  const ConfiguredNavigationShell({
    super.key,
    required this.title,
    required this.style,
    required this.items,
    required this.defaultLocale,
    required this.currentIndex,
    required this.onSelect,
    required this.body,
    this.actions = const [],
  }) : assert(
         items.length == 0 ||
             (currentIndex >= 0 && currentIndex < items.length),
         'currentIndex must select one of the items',
       );

  final String title;
  final NavigationStyle style;
  final List<ShellItem> items;
  final String defaultLocale;

  /// The index in [items] of the current destination.
  final int currentIndex;

  /// Called with the index in [items] of the item the user selects.
  final ValueChanged<int> onSelect;

  /// The current page.
  final Widget body;

  /// App bar actions (for example, leaving an event).
  final List<Widget> actions;

  static const IconData _neutralIcon = Icons.circle_outlined;

  @override
  Widget build(BuildContext context) {
    final localeTag = Localizations.maybeLocaleOf(context)?.toLanguageTag();
    String label(ShellItem item) => localizedText(
      item.labels,
      localeTag: localeTag,
      defaultLocale: defaultLocale,
    );

    final appBar = AppBar(title: Text(title), actions: actions);
    switch (style) {
      case NavigationStyle.bottomTabs when items.length >= 2:
        return Scaffold(
          appBar: appBar,
          body: body,
          bottomNavigationBar: NavigationBar(
            selectedIndex: currentIndex,
            onDestinationSelected: onSelect,
            destinations: [
              for (final item in items)
                NavigationDestination(
                  icon: const Icon(_neutralIcon),
                  label: label(item),
                ),
            ],
          ),
        );
      case NavigationStyle.bottomTabs:
        return Scaffold(appBar: appBar, body: body);
      case NavigationStyle.drawer:
        return Scaffold(
          appBar: appBar,
          body: body,
          drawer: Builder(
            builder: (context) => NavigationDrawer(
              selectedIndex: currentIndex,
              onDestinationSelected: (index) {
                Scaffold.of(context).closeDrawer();
                onSelect(index);
              },
              children: [
                Padding(
                  padding: const EdgeInsets.fromLTRB(28, 16, 16, 10),
                  child: Text(
                    title,
                    style: Theme.of(context).textTheme.titleSmall,
                  ),
                ),
                for (final item in items)
                  NavigationDrawerDestination(
                    icon: const Icon(_neutralIcon),
                    label: Text(label(item)),
                  ),
              ],
            ),
          ),
        );
    }
  }
}
