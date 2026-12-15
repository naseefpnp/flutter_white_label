import 'dart:math' as math;

import 'package:client_config/src/validation/issue.dart';
import 'package:client_config/src/validation/schema_v1.dart';

/// Content rules that apply anywhere in the document, including free-form
/// areas such as workflow `params` (configuration spec §1.1). They are not
/// expressed by the JSON Schema and are validated in Dart only.
///
/// - Forbidden key names (secrets must never be in configuration): error.
/// - `http://` URLs (only https is allowed): error.
/// - Values that look like private keys or long random credentials: warning.
/// - Identifiers that do not follow the recommended cross-platform rule:
///   warning.
void checkContent(Object? json, List<ConfigIssue> issues) {
  _scan(json, '', issues);
  _checkRecommendedIdentifiers(json, issues);
}

/// Fragments of key names that indicate secrets, compared after lowercasing
/// and removing `_`, `-`, `.` and spaces.
const List<String> forbiddenKeyFragments = [
  'password',
  'secret',
  'apikey',
  'privatekey',
  'token',
  'keystore',
  'p12',
  'signing',
];

final RegExp _keySeparators = RegExp(r'[_\-. ]');
final RegExp _whitespace = RegExp(r'\s');

void _scan(Object? value, String path, List<ConfigIssue> issues) {
  switch (value) {
    case Map<String, Object?>():
      for (final MapEntry(:key, value: child) in value.entries) {
        final childPath = JsonPath.property(path, key);
        final normalized = key.toLowerCase().replaceAll(_keySeparators, '');
        final fragment = forbiddenKeyFragments
            .where(normalized.contains)
            .firstOrNull;
        if (fragment != null) {
          issues.add(
            ConfigIssue.error(
              path: childPath,
              code: IssueCode.forbiddenKey,
              message:
                  'Key "$key" looks like a secret ("$fragment"). Secrets, '
                  'credentials and signing material must never be in '
                  'client configuration.',
            ),
          );
        }
        _scan(child, childPath, issues);
      }
    case List<Object?>():
      for (var i = 0; i < value.length; i++) {
        _scan(value[i], JsonPath.index(path, i), issues);
      }
    case String():
      if (value.toLowerCase().startsWith('http://')) {
        issues.add(
          ConfigIssue.error(
            path: path,
            code: IssueCode.insecureUrl,
            message: 'Insecure URL; only https:// URLs are allowed.',
          ),
        );
      } else if (_looksLikeCredential(value)) {
        issues.add(
          ConfigIssue.warning(
            path: path,
            code: IssueCode.possibleCredential,
            message:
                'Value looks like a private key or credential. Remove it if '
                'it is one; configuration must not contain secrets.',
          ),
        );
      }
    default:
      break;
  }
}

/// Heuristic, deterministic credential detection (warning only).
bool _looksLikeCredential(String value) {
  if (value.contains('-----BEGIN') || value.contains('PRIVATE KEY')) {
    return true;
  }
  if (value.length < 32 ||
      _whitespace.hasMatch(value) ||
      value.startsWith('https://') ||
      value.startsWith('assets/')) {
    return false;
  }
  var classes = 0;
  if (value.contains(RegExp('[a-z]'))) classes += 1;
  if (value.contains(RegExp('[A-Z]'))) classes += 1;
  if (value.contains(RegExp('[0-9]'))) classes += 1;
  if (value.contains(RegExp('[^a-zA-Z0-9]'))) classes += 1;
  return classes >= 3 && _shannonEntropy(value) >= 4.0;
}

double _shannonEntropy(String value) {
  final counts = <int, int>{};
  for (final rune in value.runes) {
    counts[rune] = (counts[rune] ?? 0) + 1;
  }
  final length = value.runes.length;
  var entropy = 0.0;
  for (final count in counts.values) {
    final p = count / length;
    entropy -= p * (math.log(p) / math.ln2);
  }
  return entropy;
}

/// Store identifiers valid on one platform but not following the
/// recommended lowercase rule (configuration spec §3.3): warning.
void _checkRecommendedIdentifiers(Object? json, List<ConfigIssue> issues) {
  final build = json is Map<String, Object?> ? json['build'] : null;
  if (build is! Map<String, Object?>) {
    return;
  }
  final recommended = RegExp(
    SchemaV1.recommendedIdentifierPattern,
    unicode: true,
  );
  void check(String path, Object? value) {
    if (value is String && !recommended.hasMatch(value)) {
      issues.add(
        ConfigIssue.warning(
          path: path,
          code: IssueCode.notRecommended,
          message:
              '"$value" does not follow the recommended rule (lowercase '
              'segments of a-z and 0-9, valid on both Android and iOS).',
        ),
      );
    }
  }

  Object? at(Object? map, String key) =>
      map is Map<String, Object?> ? map[key] : null;
  check('build.android.applicationId', at(build['android'], 'applicationId'));
  check('build.ios.bundleId', at(build['ios'], 'bundleId'));
  check(
    'build.demo.androidApplicationId',
    at(build['demo'], 'androidApplicationId'),
  );
  check('build.demo.iosBundleId', at(build['demo'], 'iosBundleId'));
}
