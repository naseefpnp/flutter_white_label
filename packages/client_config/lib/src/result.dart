import 'package:client_config/src/validation/issue.dart';

/// The outcome of parsing, validating or resolving a configuration. Invalid
/// input never throws; it produces a [ConfigParseFailure] listing every
/// issue, and never a partial value.
sealed class ConfigParseResult<T> {
  ConfigParseResult(List<ConfigIssue> issues)
    : issues = List.unmodifiable(issues);

  /// All issues, errors and warnings, in document order.
  final List<ConfigIssue> issues;

  List<ConfigIssue> get errors => [
    for (final issue in issues)
      if (issue.isError) issue,
  ];

  List<ConfigIssue> get warnings => [
    for (final issue in issues)
      if (!issue.isError) issue,
  ];
}

/// A valid document. [issues] contains warnings only.
final class ConfigParseSuccess<T> extends ConfigParseResult<T> {
  ConfigParseSuccess(this.value, super.issues);

  final T value;
}

/// An invalid document. [issues] contains at least one error.
final class ConfigParseFailure<T> extends ConfigParseResult<T> {
  ConfigParseFailure(super.issues);
}
