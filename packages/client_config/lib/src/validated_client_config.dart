import 'dart:convert';

import 'package:client_config/src/immutable_json.dart';
import 'package:client_config/src/models/client_config.dart';
import 'package:client_config/src/result.dart';
import 'package:client_config/src/validation/cross_field_rules.dart';
import 'package:client_config/src/validation/issue.dart';
import 'package:client_config/src/validation/structural_validator.dart';
import 'package:freezed_annotation/freezed_annotation.dart';

/// A `client.json` configuration that passed every validation phase:
/// structural and content rules, typed model construction and cross-field
/// rules (D1).
///
/// The only way to obtain one is `parseClientConfig`, [parseClientConfigJson]
/// or [ValidatedClientConfig.validate], so code that receives a
/// [ValidatedClientConfig] (such as resolution) cannot be handed an
/// unvalidated configuration.
///
/// [config] is deeply immutable and shares no state with the caller: it is
/// always built from a deeply unmodifiable copy of the validated JSON (see
/// `deepImmutableJson`), so neither later changes to the caller's decoded
/// document or typed model nor attempts to modify nested maps or lists
/// through [config] can change what was validated.
final class ValidatedClientConfig {
  ValidatedClientConfig._(this.config, List<ConfigIssue> warnings)
    : warnings = List.unmodifiable(warnings);

  /// The validated configuration: equal to the provided one, never modified
  /// and unmodifiable at every depth.
  final ClientConfig config;

  /// Warnings found during validation (no errors).
  final List<ConfigIssue> warnings;

  /// Validates a typed configuration, for example one built in code. Runs
  /// the same pipeline as [parseClientConfigJson] on its JSON form, so the
  /// result is rebuilt from an immutable copy and does not retain [config]'s
  /// (possibly mutable) nested collections.
  static ConfigParseResult<ValidatedClientConfig> validate(
    ClientConfig config,
  ) {
    final Object? json;
    try {
      json = jsonDecode(jsonEncode(config.toJson()));
    } on Object catch (error) {
      return ConfigParseFailure([
        ConfigIssue.error(
          path: '',
          code: IssueCode.internalError,
          message: 'Configuration could not be encoded: $error',
        ),
      ]);
    }
    return parseClientConfigJson(json);
  }

  static ConfigParseResult<ValidatedClientConfig> _checkRules(
    ClientConfig config,
    List<ConfigIssue> earlier,
  ) {
    final List<ConfigIssue> rules;
    try {
      rules = checkClientConfigRules(config);
    } on Object catch (error) {
      // Rules never throw for a structurally valid model; reported anyway.
      return ConfigParseFailure([
        ...earlier,
        ConfigIssue.error(
          path: '',
          code: IssueCode.internalError,
          message: 'Cross-field validation failed: $error',
        ),
      ]);
    }
    final issues = [...earlier, ...rules];
    return issues.any((issue) => issue.isError)
        ? ConfigParseFailure(issues)
        : ConfigParseSuccess(ValidatedClientConfig._(config, issues), issues);
  }

  @override
  bool operator ==(Object other) =>
      other is ValidatedClientConfig &&
      other.config == config &&
      const DeepCollectionEquality().equals(other.warnings, warnings);

  @override
  int get hashCode =>
      Object.hash(config, const DeepCollectionEquality().hash(warnings));
}

/// Validates an already decoded `client.json` and builds the validated
/// model: structural and content rules on the raw JSON (all issues with
/// paths), then the typed model, then cross-field rules.
///
/// [json] is copied into a deeply unmodifiable form first; the result never
/// refers to the caller's maps or lists. A decoded map cannot reveal
/// repeated keys in the original text; use `parseClientConfig` for source
/// text so they are rejected.
ConfigParseResult<ValidatedClientConfig> parseClientConfigJson(Object? input) {
  final json = deepImmutableJson(input);
  final structural = validateClientConfigStructure(json);
  if (structural.any((issue) => issue.isError)) {
    return ConfigParseFailure(structural);
  }
  final ClientConfig config;
  try {
    config = ClientConfig.fromJson(json! as Map<String, Object?>);
  } on Object catch (error) {
    // Unreachable if the structural schema and the models agree; reported
    // instead of thrown so callers always get a result.
    return ConfigParseFailure([
      ...structural,
      ConfigIssue.error(
        path: '',
        code: IssueCode.internalError,
        message: 'Validated document could not be read into the model: $error',
      ),
    ]);
  }
  return ValidatedClientConfig._checkRules(config, structural);
}
