import 'dart:convert';

import 'package:client_config/src/models/client_config.dart';
import 'package:client_config/src/validation/duplicate_keys.dart';
import 'package:client_config/src/validation/issue.dart';
import 'package:client_config/src/validation/structural_validator.dart';

/// The outcome of parsing a configuration document. Invalid input never
/// throws; it produces a [ConfigParseFailure] listing every issue.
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

/// Parses and validates `client.json` source text.
///
/// Order: JSON syntax (`invalid-json`), then repeated object keys
/// (`duplicate-key`, at every nesting level; the document is not
/// interpreted further), then [parseClientConfigJson].
ConfigParseResult<ClientConfig> parseClientConfig(String source) {
  final Object? json;
  try {
    json = jsonDecode(source);
  } on FormatException catch (error) {
    return ConfigParseFailure([
      ConfigIssue.error(
        path: '',
        code: IssueCode.invalidJson,
        message: 'Not valid JSON: ${error.message}',
      ),
    ]);
  }
  // Repeated keys make the document ambiguous (jsonDecode keeps the last
  // value), so it is not interpreted further.
  final List<ConfigIssue> duplicates;
  try {
    duplicates = findDuplicateKeys(source);
  } on Object catch (error) {
    // Unreachable for text jsonDecode accepted; reported, never thrown.
    return ConfigParseFailure([
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message: 'Duplicate-key scan failed: $error',
      ),
    ]);
  }
  if (duplicates.isNotEmpty) {
    return ConfigParseFailure(duplicates);
  }
  return parseClientConfigJson(json);
}

/// Validates an already decoded `client.json` and builds the model.
///
/// A decoded map cannot reveal repeated keys in the original text; use
/// [parseClientConfig] for source text so they are rejected.
///
/// Step 3A applies structural and content validation. Cross-field rules are
/// added in Step 3B.
ConfigParseResult<ClientConfig> parseClientConfigJson(Object? json) {
  final issues = validateClientConfigStructure(json);
  if (issues.any((issue) => issue.isError)) {
    return ConfigParseFailure(issues);
  }
  try {
    final config = ClientConfig.fromJson(json! as Map<String, Object?>);
    return ConfigParseSuccess(config, issues);
  } on Object catch (error) {
    // Unreachable if the structural schema and the models agree; reported
    // instead of thrown so callers always get a result.
    return ConfigParseFailure([
      ...issues,
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message:
            'Validated document could not be read into the model: '
            '$error',
      ),
    ]);
  }
}
