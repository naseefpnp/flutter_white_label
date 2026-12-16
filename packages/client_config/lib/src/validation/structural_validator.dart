import 'package:client_config/src/validation/content_rules.dart';
import 'package:client_config/src/validation/issue.dart';
import 'package:client_config/src/validation/schema_node.dart';
import 'package:client_config/src/validation/schema_v1.dart';

/// Schema versions this package can validate.
const Set<String> supportedSchemaVersions = {SchemaV1.version};

/// Validates the structure and content of a decoded `client.json`.
///
/// Returns every issue found, in document order (structural issues first,
/// then content issues). An unsupported `schemaVersion` stops validation
/// with that single issue, because the rest of the document cannot be
/// interpreted against an unknown schema.
List<ConfigIssue> validateClientConfigStructure(Object? json) =>
    validateDocumentStructure(SchemaV1.document, json);

/// [validateClientConfigStructure] for any schema 1.0 document description,
/// such as the resolved runtime configuration.
List<ConfigIssue> validateDocumentStructure(ObjectNode document, Object? json) {
  if (json is Map<String, Object?>) {
    final version = json['schemaVersion'];
    if (version is String && !supportedSchemaVersions.contains(version)) {
      return [
        ConfigIssue.error(
          path: 'schemaVersion',
          code: IssueCode.unsupportedSchemaVersion,
          message:
              'Schema version "$version" is not supported. Supported: '
              '${supportedSchemaVersions.join(', ')}.',
        ),
      ];
    }
  }

  final structural = <ConfigIssue>[];
  validateNode(document, json, '', structural);
  final content = <ConfigIssue>[];
  checkContent(json, content);
  return _merge(structural, content);
}

/// Combines structural and content issues without double-reporting a path:
/// a forbidden key replaces the generic unknown-property error for the same
/// key, and other content issues are dropped where the same path already
/// has a structural error.
List<ConfigIssue> _merge(
  List<ConfigIssue> structural,
  List<ConfigIssue> content,
) {
  final forbiddenPaths = {
    for (final issue in content)
      if (issue.code == IssueCode.forbiddenKey) issue.path,
  };
  final kept = [
    for (final issue in structural)
      if (!(issue.code == IssueCode.unknownProperty &&
          forbiddenPaths.contains(issue.path)))
        issue,
  ];
  final structuralErrorPaths = {
    for (final issue in kept)
      if (issue.isError) issue.path,
  };
  return [
    ...kept,
    for (final issue in content)
      if (issue.code == IssueCode.forbiddenKey ||
          !structuralErrorPaths.contains(issue.path))
        issue,
  ];
}
