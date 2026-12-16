import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';

/// The bundled runtime configuration (ADR-028). Written by the build CLI
/// (Phase 1 step 7); until then the committed development file.
const String runtimeConfigAssetKey = 'assets/generated/runtime_config.json';

/// The outcome of [loadRuntimeConfig].
sealed class RuntimeConfigLoadResult {
  const RuntimeConfigLoadResult();
}

/// The bundled file was read and passed `client_config` validation.
///
/// Only [loadRuntimeConfig] creates this (the constructor is private), so
/// code that receives it, such as the startup assertion, cannot be handed a
/// configuration that skipped validation.
final class RuntimeConfigLoaded extends RuntimeConfigLoadResult {
  RuntimeConfigLoaded._(this.config, List<ConfigIssue> warnings)
    : warnings = List.unmodifiable(warnings);

  /// The validated, deeply immutable configuration.
  final RuntimeConfig config;

  /// Validation warnings (never errors).
  final List<ConfigIssue> warnings;
}

/// The file could not be read or is invalid. Carries no configuration.
final class RuntimeConfigLoadFailed extends RuntimeConfigLoadResult {
  const RuntimeConfigLoadFailed(this.failure);

  final ConfigFailure failure;
}

/// Loads and validates the bundled runtime configuration.
///
/// The file is read as raw bytes, decoded as UTF-8 and passed unchanged to
/// `parseRuntimeConfig`, so syntax, duplicate keys (which a decoded map can
/// no longer reveal) and every structural and semantic rule are checked by
/// `client_config` (configuration spec §5.3). A leading UTF-8 byte-order
/// mark is kept in the text, so it is rejected as `invalid-json` like any
/// text starting with U+FEFF (configuration spec §1.2, §5.3); Dart's UTF-8
/// decoder, and therefore `AssetBundle.loadString`, would silently drop it.
/// [bundle] defaults to `rootBundle`; tests pass their own.
///
/// Never throws and never falls back to another configuration: any problem
/// is a [RuntimeConfigLoadFailed].
Future<RuntimeConfigLoadResult> loadRuntimeConfig({AssetBundle? bundle}) async {
  final Uint8List bytes;
  try {
    final data = await (bundle ?? rootBundle).load(runtimeConfigAssetKey);
    bytes = data.buffer.asUint8List(data.offsetInBytes, data.lengthInBytes);
  } on Object catch (error) {
    // Missing asset or I/O error: nothing usable was read.
    return RuntimeConfigLoadFailed(
      ConfigFailure(
        kind: ConfigFailureKind.assetUnavailable,
        summary: 'Could not read $runtimeConfigAssetKey: $error',
      ),
    );
  }
  final String source;
  try {
    source = _decodeKeepingByteOrderMark(bytes);
  } on FormatException catch (error) {
    return RuntimeConfigLoadFailed(
      ConfigFailure(
        kind: ConfigFailureKind.assetUnavailable,
        summary: '$runtimeConfigAssetKey is not valid UTF-8: ${error.message}',
      ),
    );
  }
  return parseLoadedRuntimeConfig(source);
}

/// UTF-8 decoding that keeps a leading byte-order mark as U+FEFF.
String _decodeKeepingByteOrderMark(Uint8List bytes) {
  const bom = [0xEF, 0xBB, 0xBF];
  final hasBom =
      bytes.length >= 3 &&
      bytes[0] == bom[0] &&
      bytes[1] == bom[1] &&
      bytes[2] == bom[2];
  return hasBom
      ? '\uFEFF${utf8.decode(Uint8List.sublistView(bytes, 3))}'
      : utf8.decode(bytes);
}

/// Validates [source], the raw text of the runtime configuration file.
/// Part of [loadRuntimeConfig]; separate so validation can be tested
/// without an asset bundle.
RuntimeConfigLoadResult parseLoadedRuntimeConfig(String source) {
  final ConfigParseResult<RuntimeConfig> result;
  try {
    result = parseRuntimeConfig(source);
  } on Object catch (error) {
    // parseRuntimeConfig never throws by contract; reported, never ignored.
    return RuntimeConfigLoadFailed(
      ConfigFailure(
        kind: ConfigFailureKind.unexpected,
        summary: 'Runtime configuration validation failed unexpectedly: $error',
      ),
    );
  }
  return switch (result) {
    ConfigParseSuccess(:final value, :final issues) => RuntimeConfigLoaded._(
      value,
      issues,
    ),
    ConfigParseFailure(:final issues) => RuntimeConfigLoadFailed(
      ConfigFailure(
        kind: ConfigFailureKind.invalidConfiguration,
        summary:
            '$runtimeConfigAssetKey is invalid '
            '(${issues.where((i) => i.isError).length} error(s)).',
        issues: issues,
      ),
    ),
  };
}
