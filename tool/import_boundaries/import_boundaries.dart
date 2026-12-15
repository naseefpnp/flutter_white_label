/// Import-boundary checker (ADR-041, ADR-046).
///
/// Self-contained: depends only on `dart:io` and the analyzer parser, so it
/// can move into a package and be reused by the build CLI without changes.
library;

export 'src/checker.dart'
    show CheckResult, CheckerDiagnostics, ImportBoundaryChecker, Violation;
export 'src/path_pattern.dart' show PathPattern;
export 'src/rules.dart'
    show BoundaryRule, IdentifierRule, ImportRule, ReachabilityRule;
