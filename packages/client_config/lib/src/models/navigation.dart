import 'package:freezed_annotation/freezed_annotation.dart';

part 'navigation.freezed.dart';
part 'navigation.g.dart';

enum NavigationStyle { bottomTabs, drawer }

/// `runtime.navigation` (configuration spec §3.9).
@freezed
abstract class NavigationConfig with _$NavigationConfig {
  const factory NavigationConfig({
    required NavigationStyle style,
    required List<NavigationItemConfig> items,
    NavigationShell? eventShell,
  }) = _NavigationConfig;

  factory NavigationConfig.fromJson(Map<String, Object?> json) =>
      _$NavigationConfigFromJson(json);
}

/// `navigation.eventShell` (organization mode): same shape as the top-level
/// navigation, without a nested shell.
@freezed
abstract class NavigationShell with _$NavigationShell {
  const factory NavigationShell({
    required NavigationStyle style,
    required List<NavigationItemConfig> items,
  }) = _NavigationShell;

  factory NavigationShell.fromJson(Map<String, Object?> json) =>
      _$NavigationShellFromJson(json);
}

@freezed
abstract class NavigationItemConfig with _$NavigationItemConfig {
  const factory NavigationItemConfig({
    /// A fixed destination key or `workflow:<customWorkflowId>`.
    required String destination,

    /// Locale → label.
    required Map<String, String> label,

    /// Icon key (syntax-checked; the icon set is defined by the design
    /// system).
    required String icon,
  }) = _NavigationItemConfig;

  factory NavigationItemConfig.fromJson(Map<String, Object?> json) =>
      _$NavigationItemConfigFromJson(json);
}
