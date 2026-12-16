import 'package:client_config/client_config.dart';

import 'runtime_config_sources.dart';

/// The committed development sample (organization mode, drawer).
RuntimeConfig sandboxConfig() => runtimeConfigOf(demoRuntimeConfigText());

/// The package's event-mode fixture with a few features and navigation
/// items set for routing tests. Built with `copyWith`, so it is not
/// revalidated: tests use it only for router behavior.
RuntimeConfig eventConfig({List<NavigationItemConfig>? items}) {
  final base = runtimeConfigOf(eventRuntimeConfigText());
  final features = base.runtime.features;
  return withRuntime(
    base,
    features: features.copyWith(
      sessions: features.sessions.copyWith(enabled: true),
      speakers: const RuntimeToggleFeature(enabled: true),
      registration: const RuntimeToggleFeature(enabled: false),
    ),
    items:
        items ??
        [
          item('home', 'Home'),
          item('speakers', 'Speakers'),
          item('profile', 'Me'),
        ],
  );
}

NavigationItemConfig item(String destination, String label) =>
    NavigationItemConfig(
      destination: destination,
      label: {'en': label},
      icon: 'icon',
    );

/// [config] with its features and/or navigation items replaced (not
/// revalidated).
RuntimeConfig withRuntime(
  RuntimeConfig config, {
  RuntimeFeatures? features,
  List<NavigationItemConfig>? items,
}) => config.copyWith(
  runtime: config.runtime.copyWith(
    features: features ?? config.runtime.features,
    navigation: config.runtime.navigation.copyWith(
      items: items ?? config.runtime.navigation.items,
    ),
  ),
);

/// [config] with `navigation.eventShell` replaced (null removes it; not
/// revalidated).
RuntimeConfig withEventShell(RuntimeConfig config, NavigationShell? shell) =>
    config.copyWith(
      runtime: config.runtime.copyWith(
        navigation: config.runtime.navigation.copyWith(eventShell: shell),
      ),
    );
