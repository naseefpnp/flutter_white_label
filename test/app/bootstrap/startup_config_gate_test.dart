// The configuration gate is the only path from the bundled file to the rest
// of startup: for every failure, the continuation that later checkpoints use
// for DI registration and data access must not run.
import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/app/bootstrap/startup_config_gate.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';

import '../../support/runtime_config_sources.dart';

/// Records which continuation ran.
final class _Probe {
  final List<RuntimeConfig> ready = [];
  final List<ConfigFailure> failures = [];

  Future<String> run(BuildVariant compiled, AssetBundle bundle) =>
      runStartupConfigGate<String>(
        compiled: compiled,
        bundle: bundle,
        onReady: (config) {
          ready.add(config);
          return 'ready';
        },
        onFailure: (failure) {
          failures.add(failure);
          return 'failed';
        },
      );
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  final demo = demoRuntimeConfigText();
  final failingBundles = <String, (AssetBundle Function(), ConfigFailureKind)>{
    'invalid JSON': (
      () => FakeAssetBundle.runtimeConfig('{'),
      ConfigFailureKind.invalidConfiguration,
    ),
    'duplicate keys': (
      () => FakeAssetBundle.runtimeConfig(
        demo.replaceFirst(
          '"schemaVersion": "1.0",',
          '"schemaVersion": "1.0",'
              ' "schemaVersion": "1.0",',
        ),
      ),
      ConfigFailureKind.invalidConfiguration,
    ),
    'byte-order mark': (
      () => FakeAssetBundle({
        'assets/generated/runtime_config.json': [
          0xEF,
          0xBB,
          0xBF,
          ...utf8.encode(demo),
        ],
      }),
      ConfigFailureKind.invalidConfiguration,
    ),
    'missing asset': (
      () => FakeAssetBundle({}),
      ConfigFailureKind.assetUnavailable,
    ),
    'read error': (
      () => ThrowingAssetBundle(StateError('disk')),
      ConfigFailureKind.assetUnavailable,
    ),
  };

  for (final compiled in BuildVariant.values) {
    group('${compiled.name} variant', () {
      failingBundles.forEach((name, value) {
        final (bundle, kind) = value;
        test('$name: only the failure continuation runs', () async {
          final probe = _Probe();
          expect(await probe.run(compiled, bundle()), 'failed');
          expect(probe.ready, isEmpty);
          expect(probe.failures.single.kind, kind);
        });
      });
    });
  }

  group('variant agreement', () {
    final cases = <String, (BuildVariant, String Function(), bool)>{
      'production + all-API': (
        BuildVariant.production,
        allApiRuntimeConfigText,
        true,
      ),
      'production + demo (all mock)': (
        BuildVariant.production,
        demoRuntimeConfigText,
        false,
      ),
      'production + one mock module': (
        BuildVariant.production,
        mixedRuntimeConfigText,
        false,
      ),
      'mock + demo (all mock)': (
        BuildVariant.mock,
        demoRuntimeConfigText,
        true,
      ),
      'mock + one mock module': (
        BuildVariant.mock,
        mixedRuntimeConfigText,
        true,
      ),
      'mock + all-API': (BuildVariant.mock, allApiRuntimeConfigText, false),
    };
    cases.forEach((name, value) {
      final (compiled, text, accepted) = value;
      test(name, () async {
        final probe = _Probe();
        final outcome = await probe.run(
          compiled,
          FakeAssetBundle.runtimeConfig(text()),
        );
        if (accepted) {
          expect(outcome, 'ready');
          expect(probe.ready, hasLength(1));
          expect(probe.failures, isEmpty);
          expect(
            encodeRuntimeConfig(probe.ready.single),
            switch (parseRuntimeConfig(text())) {
              ConfigParseSuccess(:final value) => encodeRuntimeConfig(value),
              ConfigParseFailure() => fail('fixture invalid'),
            },
          );
        } else {
          expect(outcome, 'failed');
          expect(probe.ready, isEmpty);
          expect(
            probe.failures.single.kind,
            ConfigFailureKind.variantMismatch,
          );
        }
      });
    });
  });

  test('asynchronous continuations are awaited', () async {
    final result = await runStartupConfigGate<int>(
      compiled: BuildVariant.mock,
      bundle: FakeAssetBundle.runtimeConfig(demo),
      onReady: (_) async => 1,
      onFailure: (_) async => 2,
    );
    expect(result, 1);
  });
}
