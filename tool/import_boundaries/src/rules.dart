import 'path_pattern.dart';

/// A rule enforced by the import-boundary checker.
///
/// Rules are plain data so that the same rule set can be evaluated by the
/// architecture test today and by the build CLI later (ADR-046).
sealed class BoundaryRule {
  BoundaryRule({required this.id, required this.description});

  /// Stable identifier shown in violation reports.
  final String id;

  /// Human-readable explanation shown in violation reports.
  final String description;
}

/// Nothing matching [forbidden] may be reachable from [entry] through any
/// chain of imports, exports, conditional imports or part directives.
final class ReachabilityRule extends BoundaryRule {
  ReachabilityRule({
    required super.id,
    required super.description,
    required this.entry,
    required List<String> forbidden,
  }) : forbidden = forbidden.map(PathPattern.new).toList(growable: false);

  /// Project-relative path of the entrypoint, for example `lib/main.dart`.
  final String entry;

  /// Project paths or external URIs that must not be in the closure.
  final List<PathPattern> forbidden;
}

/// Files matching [from] (and not [except]) must not directly import, export
/// or include as a part anything matching [forbidden] (unless it matches
/// [allowed]).
final class ImportRule extends BoundaryRule {
  ImportRule({
    required super.id,
    required super.description,
    required List<String> from,
    required List<String> forbidden,
    List<String> except = const [],
    List<String> allowed = const [],
  }) : from = from.map(PathPattern.new).toList(growable: false),
       except = except.map(PathPattern.new).toList(growable: false),
       forbidden = forbidden.map(PathPattern.new).toList(growable: false),
       allowed = allowed.map(PathPattern.new).toList(growable: false);

  /// Files the rule applies to.
  final List<PathPattern> from;

  /// Files exempt from the rule.
  final List<PathPattern> except;

  /// Project paths or external URIs that must not be referenced.
  final List<PathPattern> forbidden;

  /// Targets exempt from [forbidden]: narrow exceptions inside a forbidden
  /// area (for example one shared file in a forbidden folder).
  final List<PathPattern> allowed;
}

/// Files matching [scope] (and not [except]) must not contain any of
/// [identifiers] as an identifier token. Comments and string contents are
/// not identifier tokens and are therefore ignored.
final class IdentifierRule extends BoundaryRule {
  IdentifierRule({
    required super.id,
    required super.description,
    required Set<String> identifiers,
    required List<String> scope,
    List<String> except = const [],
  }) : identifiers = Set.unmodifiable(identifiers),
       scope = scope.map(PathPattern.new).toList(growable: false),
       except = except.map(PathPattern.new).toList(growable: false);

  /// Identifier names that are not allowed.
  final Set<String> identifiers;

  /// Files the rule applies to.
  final List<PathPattern> scope;

  /// Files exempt from the rule.
  final List<PathPattern> except;
}
