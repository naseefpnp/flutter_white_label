import 'package:client_config/client_config.dart';

/// Why the app could not obtain a usable runtime configuration at startup.
enum ConfigFailureKind {
  /// `runtime_config.json` could not be read from the app bundle.
  assetUnavailable,

  /// The file was read but failed validation (`client_config`): invalid
  /// JSON (including a leading byte-order mark), duplicate keys, structural,
  /// content, semantic or environment rules.
  invalidConfiguration,

  /// The file is valid but its effective data-source modes do not match the
  /// variant this binary was compiled as (ADR-041, configuration spec §5.3).
  variantMismatch,

  /// Validation itself failed unexpectedly. Never expected; reported
  /// instead of thrown so startup always ends in a controlled state.
  unexpected,
}

/// A startup configuration failure: the input of the configuration error
/// app. Immutable; carries diagnostics only, never a configuration.
final class ConfigFailure {
  ConfigFailure({
    required this.kind,
    required this.summary,
    List<ConfigIssue> issues = const [],
  }) : issues = List.unmodifiable(issues);

  final ConfigFailureKind kind;

  /// One-sentence internal description (not shown in production releases).
  final String summary;

  /// Validation issues reported by `client_config`, if any.
  final List<ConfigIssue> issues;

  /// Internal diagnostic lines: the summary, then every issue.
  List<String> get diagnostics => [
    summary,
    for (final issue in issues) issue.toString(),
  ];

  @override
  String toString() => 'ConfigFailure(${kind.name}): $summary';
}
