// Produces the committed development runtime configuration from the
// development sample client (Phase 1 step 4, ADR-028).
//
// Until the build CLI exists (Phase 1 step 7), the app needs a bundled
// `runtime_config.json`. It is produced here through `packages/client_config`
// exactly as the CLI will produce it: parse and validate `client.json`,
// resolve the `demo` environment, encode canonically. No other format.
import 'dart:convert';

import 'package:client_config/client_config.dart';

/// The development sample client (build_generation_specification.md §12).
const String devClientPath = 'clients/dev-sandbox/client.json';

/// The bundled runtime configuration the app loads (ADR-028).
const String runtimeConfigAssetPath = 'assets/generated/runtime_config.json';

/// The environment the development file is resolved for: all modules use
/// mock data, so it runs with the mock entrypoint (`lib/main_mock.dart`).
const EnvironmentName devEnvironment = EnvironmentName.demo;

/// The outcome of [generateDevRuntimeConfig].
sealed class DevRuntimeConfigResult {
  const DevRuntimeConfigResult();
}

/// The encoded runtime configuration and the warnings found on the way.
final class DevRuntimeConfigGenerated extends DevRuntimeConfigResult {
  const DevRuntimeConfigGenerated(this.text, this.warnings);

  /// The canonical JSON text (`encodeRuntimeConfig`).
  final String text;

  final List<ConfigIssue> warnings;
}

/// Validation or resolution failed; nothing was produced.
final class DevRuntimeConfigFailed extends DevRuntimeConfigResult {
  const DevRuntimeConfigFailed(this.issues);

  final List<ConfigIssue> issues;
}

/// [generateDevRuntimeConfig] for the raw bytes of `client.json`, as read
/// from disk.
///
/// Files must be read as bytes: Dart's UTF-8 decoding (`utf8.decode`,
/// `File.readAsStringSync`) silently drops a leading byte-order mark, which
/// would make a BOM-prefixed file pass. Here the mark is kept as U+FEFF, so
/// `parseClientConfig` rejects it as `invalid-json` (configuration spec
/// §1.2, §5.3), the same rule the app applies to `runtime_config.json`.
/// Bytes that are not UTF-8 are rejected too. Nothing is produced on error.
DevRuntimeConfigResult generateDevRuntimeConfigFromBytes(List<int> bytes) {
  final String source;
  try {
    source = decodeUtf8KeepingByteOrderMark(bytes);
  } on FormatException catch (error) {
    return DevRuntimeConfigFailed([
      ConfigIssue.error(
        path: '',
        code: IssueCode.invalidJson,
        message: 'The file is not valid UTF-8: ${error.message}',
      ),
    ]);
  }
  return generateDevRuntimeConfig(source);
}

/// UTF-8 decoding that keeps a leading byte-order mark as U+FEFF instead of
/// dropping it. Throws [FormatException] for malformed UTF-8.
String decodeUtf8KeepingByteOrderMark(List<int> bytes) {
  final hasBom =
      bytes.length >= 3 &&
      bytes[0] == 0xEF &&
      bytes[1] == 0xBB &&
      bytes[2] == 0xBF;
  return hasBom ? '\uFEFF${utf8.decode(bytes.sublist(3))}' : utf8.decode(bytes);
}

/// Validates [clientJsonSource] (the text of `client.json`, so duplicate
/// keys are detected), resolves [devEnvironment] and encodes the result.
/// Never throws for invalid input.
DevRuntimeConfigResult generateDevRuntimeConfig(String clientJsonSource) {
  final validated = parseClientConfig(clientJsonSource);
  switch (validated) {
    case ConfigParseFailure(:final issues):
      return DevRuntimeConfigFailed(issues);
    case ConfigParseSuccess(value: final config, issues: final clientIssues):
      switch (resolveRuntimeConfig(config, devEnvironment)) {
        case ConfigParseFailure(:final issues):
          return DevRuntimeConfigFailed(issues);
        case ConfigParseSuccess(value: final runtime, :final issues):
          return DevRuntimeConfigGenerated(encodeRuntimeConfig(runtime), [
            ...clientIssues,
            ...issues,
          ]);
      }
  }
}
