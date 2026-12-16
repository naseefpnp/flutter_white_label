// Runtime configuration texts and asset bundles for startup tests.
import 'dart:convert';
import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/services.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';

/// The committed development file: `demo`, every module `mock`.
String demoRuntimeConfigText() =>
    File(runtimeConfigAssetKey).readAsStringSync();

/// A valid resolved configuration of the development sample client for an
/// extra [environment] declared as [declaration], produced through
/// `client_config` exactly like the committed file.
String _resolvedSandbox(
  EnvironmentName environment,
  Map<String, Object?> declaration,
) {
  final json = jsonDecode(
    File('clients/dev-sandbox/client.json').readAsStringSync(),
  ) as Map<String, Object?>;
  final runtime = json['runtime']! as Map<String, Object?>;
  (runtime['environments']! as Map<String, Object?>)[environment.key] =
      declaration;
  final validated = switch (parseClientConfig(jsonEncode(json))) {
    ConfigParseSuccess(:final value) => value,
    ConfigParseFailure(:final issues) => throw StateError('$issues'),
  };
  return switch (resolveRuntimeConfig(validated, environment)) {
    ConfigParseSuccess(:final value) => encodeRuntimeConfig(value),
    ConfigParseFailure(:final issues) => throw StateError('$issues'),
  };
}

/// Valid `staging` configuration in which every module uses the API: the
/// production variant.
String allApiRuntimeConfigText() => _resolvedSandbox(EnvironmentName.staging, {
  'dataSource': 'api',
  'apiBaseUrl': 'https://api.staging.example-platform.com',
});

/// Valid `development` configuration with one mocked module (identity on
/// the API): the mock variant.
String mixedRuntimeConfigText() =>
    _resolvedSandbox(EnvironmentName.development, {
      'dataSource': 'api',
      'apiBaseUrl': 'https://api.dev.example-platform.com',
      'dataSourceOverrides': {'community': 'mock'},
    });

/// Valid `development` configuration that declares `dataSource: mock` but
/// overrides every module to `api`: the production variant (C2).
String allApiByOverridesRuntimeConfigText() =>
    _resolvedSandbox(EnvironmentName.development, {
      'dataSource': 'mock',
      'apiBaseUrl': 'https://api.dev.example-platform.com',
      'dataSourceOverrides': {
        for (final module in ApiModule.values) module.key: 'api',
      },
    });

/// Valid event-mode `demo` configuration, resolved through `client_config`
/// from its `minimal_event.json` test fixture (the development sample
/// client is organization mode).
String eventRuntimeConfigText() {
  final validated = switch (parseClientConfig(
    File(
      'packages/client_config/test/fixtures/minimal_event.json',
    ).readAsStringSync(),
  )) {
    ConfigParseSuccess(:final value) => value,
    ConfigParseFailure(:final issues) => throw StateError('$issues'),
  };
  return switch (resolveRuntimeConfig(validated, EnvironmentName.demo)) {
    ConfigParseSuccess(:final value) => encodeRuntimeConfig(value),
    ConfigParseFailure(:final issues) => throw StateError('$issues'),
  };
}

/// The validated [RuntimeConfig] of [text]; throws if it is invalid.
RuntimeConfig runtimeConfigOf(String text) => switch (parseRuntimeConfig(
  text,
)) {
  ConfigParseSuccess(:final value) => value,
  ConfigParseFailure(:final issues) => throw StateError('$issues'),
};

/// An asset bundle serving fixed bytes, decoded by Flutter's own
/// `loadString` (UTF-8), like the real bundle.
final class FakeAssetBundle extends CachingAssetBundle {
  FakeAssetBundle(this.assets);

  /// Bundle containing the runtime configuration [text].
  FakeAssetBundle.runtimeConfig(String text)
    : this({runtimeConfigAssetKey: utf8.encode(text)});

  final Map<String, List<int>> assets;

  @override
  Future<ByteData> load(String key) async {
    final bytes = assets[key];
    if (bytes == null) {
      // Same error type as the real bundle for a missing asset.
      throw FlutterError('Unable to load asset: "$key".');
    }
    return ByteData.sublistView(Uint8List.fromList(bytes));
  }
}

/// An asset bundle whose reads fail with [error].
final class ThrowingAssetBundle extends CachingAssetBundle {
  ThrowingAssetBundle(this.error);

  final Object error;

  @override
  Future<ByteData> load(String key) => Future.error(error);
}
