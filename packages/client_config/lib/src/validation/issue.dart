/// How serious a configuration issue is. Errors make a configuration
/// invalid; warnings do not (the CLI may treat them as errors with
/// `--strict`).
enum IssueSeverity { error, warning }

/// Stable issue codes. Tests and tools match on these, not on messages.
abstract final class IssueCode {
  // Document level.
  static const invalidJson = 'invalid-json';
  static const duplicateKey = 'duplicate-key';
  static const unsupportedSchemaVersion = 'unsupported-schema-version';
  static const internalError = 'internal-error';

  // Structural (also expressed by the JSON Schema).
  static const type = 'type';
  static const required = 'required';
  static const unknownProperty = 'unknown-property';
  static const invalidKey = 'invalid-key';
  static const enumValue = 'enum';
  static const pattern = 'pattern';
  static const minLength = 'min-length';
  static const maxLength = 'max-length';
  static const minimum = 'minimum';
  static const maximum = 'maximum';
  static const minItems = 'min-items';
  static const maxItems = 'max-items';
  static const uniqueItems = 'unique-items';
  static const minProperties = 'min-properties';

  // Content rules (Dart-only; not expressed by the JSON Schema).
  static const forbiddenKey = 'forbidden-key';
  static const insecureUrl = 'insecure-url';
  static const possibleCredential = 'possible-credential';
  static const notRecommended = 'not-recommended';

  // Cross-field and semantic rules (Dart-only; Step 3B).
  static const notAllowed = 'not-allowed';
  static const unused = 'unused';
  static const dataSourcePolicy = 'data-source-policy';
  static const mixedModeIdentity = 'mixed-mode-identity';
  static const mixedModeIdentityMock = 'mixed-mode-identity-mock';
  static const mixedModeFiles = 'mixed-mode-files';
  static const mixedModeGroupSplit = 'mixed-mode-group-split';
  static const localeNotSupported = 'locale-not-supported';
  static const missingDefaultLocale = 'missing-default-locale';
  static const featureDisabled = 'feature-disabled';
  static const duplicateDestination = 'duplicate-destination';
  static const itemCount = 'item-count';
  static const labelTooLong = 'label-too-long';
  static const workflowMode = 'workflow-mode';
  static const missingRegularWeight = 'missing-regular-weight';
  static const contrast = 'contrast';
  static const contrastUnchecked = 'contrast-unchecked';
  static const demoIdentity = 'demo-identity';

  // Resolution.
  static const environmentNotDeclared = 'environment-not-declared';
}

/// One problem found in a configuration document.
final class ConfigIssue {
  const ConfigIssue({
    required this.severity,
    required this.path,
    required this.code,
    required this.message,
  });

  const ConfigIssue.error({
    required this.path,
    required this.code,
    required this.message,
  }) : severity = IssueSeverity.error;

  const ConfigIssue.warning({
    required this.path,
    required this.code,
    required this.message,
  }) : severity = IssueSeverity.warning;

  final IssueSeverity severity;

  /// JSON path, for example `runtime.navigation.items[2].destination`.
  /// The document root is the empty string.
  final String path;

  /// One of [IssueCode].
  final String code;

  /// Human-readable explanation.
  final String message;

  bool get isError => severity == IssueSeverity.error;

  @override
  String toString() {
    final location = path.isEmpty ? '(root)' : path;
    return '${severity.name}: $location: $message [$code]';
  }

  @override
  bool operator ==(Object other) =>
      other is ConfigIssue &&
      other.severity == severity &&
      other.path == path &&
      other.code == code &&
      other.message == message;

  @override
  int get hashCode => Object.hash(severity, path, code, message);
}

/// Builds JSON paths in the documented `a.b[2].c` notation.
abstract final class JsonPath {
  static final RegExp _identifier = RegExp(r'^[A-Za-z_$][A-Za-z0-9_$]*$');

  /// The path of property [key] below [parent].
  static String property(String parent, String key) {
    if (_identifier.hasMatch(key)) {
      return parent.isEmpty ? key : '$parent.$key';
    }
    final escaped = key.replaceAll(r'\', r'\\').replaceAll('"', r'\"');
    return '$parent["$escaped"]';
  }

  /// The path of element [index] below [parent].
  static String index(String parent, int index) => '$parent[$index]';
}
