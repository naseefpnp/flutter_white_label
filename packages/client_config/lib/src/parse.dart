import 'dart:convert';

import 'package:client_config/src/result.dart';
import 'package:client_config/src/validated_client_config.dart';
import 'package:client_config/src/validation/duplicate_keys.dart';
import 'package:client_config/src/validation/issue.dart';

/// Parses and validates `client.json` source text.
///
/// Order: JSON syntax (`invalid-json`), then repeated object keys
/// (`duplicate-key`, at every nesting level; the document is not
/// interpreted further), then [parseClientConfigJson]: structural and
/// content rules, the typed model, and cross-field rules.
ConfigParseResult<ValidatedClientConfig> parseClientConfig(String source) =>
    switch (decodeConfigSource(source)) {
      (json: final json, issues: null) => parseClientConfigJson(json),
      (json: _, issues: final issues?) => ConfigParseFailure(issues),
    };

/// Decodes configuration source text: JSON syntax, then duplicate keys.
/// Returns the decoded value, or the issues that prevent interpreting it.
({Object? json, List<ConfigIssue>? issues}) decodeConfigSource(String source) {
  final Object? json;
  try {
    json = jsonDecode(source);
  } on FormatException catch (error) {
    return (
      json: null,
      issues: [
        ConfigIssue.error(
          path: '',
          code: IssueCode.invalidJson,
          message: 'Not valid JSON: ${error.message}',
        ),
      ],
    );
  }
  // Repeated keys make the document ambiguous (jsonDecode keeps the last
  // value), so it is not interpreted further.
  final List<ConfigIssue> duplicates;
  try {
    duplicates = findDuplicateKeys(source);
  } on Object catch (error) {
    // Unreachable for text jsonDecode accepted; reported, never thrown.
    return (
      json: null,
      issues: [
        ConfigIssue.error(
          path: '',
          code: IssueCode.internalError,
          message: 'Duplicate-key scan failed: $error',
        ),
      ],
    );
  }
  return duplicates.isEmpty
      ? (json: json, issues: null)
      : (json: null, issues: duplicates);
}
