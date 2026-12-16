import 'dart:convert';

import 'package:client_config/src/immutable_json.dart';
import 'package:client_config/src/models/runtime_config.dart';
import 'package:client_config/src/parse.dart';
import 'package:client_config/src/result.dart';
import 'package:client_config/src/validation/cross_field_rules.dart';
import 'package:client_config/src/validation/issue.dart';
import 'package:client_config/src/validation/runtime_schema_v1.dart';
import 'package:client_config/src/validation/schema_node.dart';
import 'package:client_config/src/validation/structural_validator.dart';

/// Parses and validates `runtime_config.json` source text, as the app does
/// with the bundled file (ADR-028). Same pipeline as `client.json`: JSON
/// syntax, duplicate keys, structural and content rules, the typed model,
/// then semantic rules. Never throws.
ConfigParseResult<RuntimeConfig> parseRuntimeConfig(String source) =>
    switch (decodeConfigSource(source)) {
      (json: final json, issues: null) => parseRuntimeConfigJson(json),
      (json: _, issues: final issues?) => ConfigParseFailure(issues),
    };

/// [parseRuntimeConfig] for an already decoded document.
///
/// [input] is copied into a deeply unmodifiable form first, so the result
/// shares no mutable state with the caller. A decoded map cannot reveal
/// repeated keys in the original text: the app must load the original
/// `runtime_config.json` text with [parseRuntimeConfig] (Step 4).
ConfigParseResult<RuntimeConfig> parseRuntimeConfigJson(Object? input) {
  final json = deepImmutableJson(input);
  final structural = validateDocumentStructure(RuntimeSchemaV1.document, json);
  if (structural.any((issue) => issue.isError)) {
    return ConfigParseFailure(structural);
  }
  final RuntimeConfig config;
  try {
    config = RuntimeConfig.fromJson(json! as Map<String, Object?>);
  } on Object catch (error) {
    return ConfigParseFailure([
      ...structural,
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message: 'Validated document could not be read into the model: $error',
      ),
    ]);
  }
  return _checkRules(config, structural);
}

/// Validates a typed runtime configuration, for example one produced by
/// resolution: the [parseRuntimeConfigJson] pipeline on its JSON form. The
/// returned configuration is rebuilt from an immutable copy (equal to
/// [config]) and does not retain [config]'s nested collections.
ConfigParseResult<RuntimeConfig> validateRuntimeConfig(RuntimeConfig config) {
  final Object? json;
  try {
    json = jsonDecode(jsonEncode(config.toJson()));
  } on Object catch (error) {
    return ConfigParseFailure([
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message: 'Runtime configuration could not be encoded: $error',
      ),
    ]);
  }
  return parseRuntimeConfigJson(json);
}

ConfigParseResult<RuntimeConfig> _checkRules(
  RuntimeConfig config,
  List<ConfigIssue> earlier,
) {
  final List<ConfigIssue> rules;
  try {
    rules = checkRuntimeConfigRules(config);
  } on Object catch (error) {
    return ConfigParseFailure([
      ...earlier,
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message: 'Runtime configuration validation failed: $error',
      ),
    ]);
  }
  final issues = [...earlier, ...rules];
  return issues.any((issue) => issue.isError)
      ? ConfigParseFailure(issues)
      : ConfigParseSuccess(config, issues);
}

/// The JSON text of [config] as written to `runtime_config.json`, in
/// canonical form (`canonicalizeNode` with [RuntimeSchemaV1.document]):
/// properties in schema order, API module maps in `ApiModule` order, locale
/// maps and workflow parameters (at every depth) with sorted keys, arrays
/// in their order; two-space indentation and a trailing newline. Equal
/// configurations always produce identical bytes, whatever the key order of
/// the input they were read from.
String encodeRuntimeConfig(RuntimeConfig config) {
  final json = jsonDecode(jsonEncode(config.toJson()));
  final canonical = canonicalizeNode(RuntimeSchemaV1.document, json);
  return '${const JsonEncoder.withIndent('  ').convert(canonical)}\n';
}
