import 'dart:convert';

import 'package:client_config/client_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:flutter_white_label/core/config/runtime_config_loader.dart';

import '../../support/runtime_config_sources.dart';

Future<RuntimeConfigLoadResult> _load(String text) =>
    loadRuntimeConfig(bundle: FakeAssetBundle.runtimeConfig(text));

ConfigFailure _failureOf(RuntimeConfigLoadResult result) => switch (result) {
  RuntimeConfigLoadFailed(:final failure) => failure,
  RuntimeConfigLoaded() => fail('Expected a failure, got a configuration.'),
};

Set<String> _codes(ConfigFailure failure) => {
  for (final issue in failure.issues)
    if (issue.isError) issue.code,
};

/// [text] with its root object edited.
String _edit(String text, void Function(Map<String, Object?> json) change) {
  final json = jsonDecode(text) as Map<String, Object?>;
  change(json);
  return jsonEncode(json);
}

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  group('valid configurations', () {
    test('the committed demo file loads', () async {
      final result = await _load(demoRuntimeConfigText());
      expect(result, isA<RuntimeConfigLoaded>());
      final loaded = result as RuntimeConfigLoaded;
      expect(loaded.config.environment, EnvironmentName.demo);
      expect(loaded.warnings, isEmpty);
    });

    test('a valid all-API configuration loads', () async {
      final result = await _load(allApiRuntimeConfigText());
      expect(
        (result as RuntimeConfigLoaded).config.environment,
        EnvironmentName.staging,
      );
    });

    test('the default bundle is rootBundle with the bundled asset', () async {
      final result = await loadRuntimeConfig();
      expect(result, isA<RuntimeConfigLoaded>());
    });

    test('the loaded configuration is immutable', () async {
      final loaded =
          await _load(demoRuntimeConfigText()) as RuntimeConfigLoaded;
      expect(
        () => loaded.config.runtime.navigation.items.clear(),
        throwsUnsupportedError,
      );
      expect(loaded.warnings.clear, throwsUnsupportedError);
    });
  });

  group('invalid configurations fail with client_config issues', () {
    final demo = demoRuntimeConfigText();
    final cases = <String, (String Function(), String)>{
      'invalid JSON syntax': (
        () => '{"schemaVersion": ',
        IssueCode.invalidJson,
      ),
      'duplicate keys in the raw text': (
        () => demo.replaceFirst(
          '"environment": "demo",',
          '"environment": "demo",\n  "environment": "demo",',
        ),
        IssueCode.duplicateKey,
      ),
      'an unknown property': (
        () => _edit(demo, (json) => json['extra'] = true),
        IssueCode.unknownProperty,
      ),
      'a missing required property': (
        () => _edit(demo, (json) => json.remove('environment')),
        IssueCode.required,
      ),
      'a semantic rule (production with mock data)': (
        () => _edit(demo, (json) => json['environment'] = 'production'),
        IssueCode.dataSourcePolicy,
      ),
      'a runtime rule (base URL in the demo environment)': (
        () => _edit(demo, (json) {
          final runtime = json['runtime']! as Map<String, Object?>;
          (runtime['api']! as Map<String, Object?>)['baseUrl'] =
              'https://api.example-platform.com';
        }),
        IssueCode.notAllowed,
      ),
    };
    cases.forEach((name, value) {
      final (source, code) = value;
      test(name, () async {
        final failure = _failureOf(await _load(source()));
        expect(failure.kind, ConfigFailureKind.invalidConfiguration);
        expect(_codes(failure), contains(code));
        expect(failure.diagnostics.skip(1), isNotEmpty);
      });
    });

    test('a UTF-8 byte-order mark is rejected (Step 3B behavior)', () async {
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode(demo)];
      final result = await loadRuntimeConfig(
        bundle: FakeAssetBundle({runtimeConfigAssetKey: bytes}),
      );
      final failure = _failureOf(result);
      expect(failure.kind, ConfigFailureKind.invalidConfiguration);
      expect(_codes(failure), {IssueCode.invalidJson});
    });

    test('the same text without the mark loads', () async {
      expect(await _load(demo), isA<RuntimeConfigLoaded>());
    });

    test('an empty file is rejected', () async {
      final failure = _failureOf(await _load(''));
      expect(_codes(failure), {IssueCode.invalidJson});
    });
  });

  group('asset loading failures', () {
    test('a missing asset', () async {
      final failure = _failureOf(
        await loadRuntimeConfig(bundle: FakeAssetBundle({})),
      );
      expect(failure.kind, ConfigFailureKind.assetUnavailable);
      expect(failure.issues, isEmpty);
      expect(failure.summary, contains(runtimeConfigAssetKey));
    });

    test('any other exception while reading', () async {
      final failure = _failureOf(
        await loadRuntimeConfig(
          bundle: ThrowingAssetBundle(const FormatException('bad bytes')),
        ),
      );
      expect(failure.kind, ConfigFailureKind.assetUnavailable);
      expect(failure.summary, contains('bad bytes'));
    });

    test('invalid UTF-8 bytes', () async {
      final failure = _failureOf(
        await loadRuntimeConfig(
          bundle: FakeAssetBundle({
            runtimeConfigAssetKey: [0x7B, 0xFF, 0x7D],
          }),
        ),
      );
      expect(failure.kind, ConfigFailureKind.assetUnavailable);
    });
  });

  test('parseLoadedRuntimeConfig validates text without a bundle', () {
    expect(
      parseLoadedRuntimeConfig(demoRuntimeConfigText()),
      isA<RuntimeConfigLoaded>(),
    );
    expect(parseLoadedRuntimeConfig('[]'), isA<RuntimeConfigLoadFailed>());
  });

  test('loading reads the asset by its bundled key', () async {
    final keys = <String>[];
    final bundle = _RecordingBundle(keys);
    await loadRuntimeConfig(bundle: bundle);
    expect(keys, [runtimeConfigAssetKey]);
    expect(runtimeConfigAssetKey, 'assets/generated/runtime_config.json');
  });
}

final class _RecordingBundle extends CachingAssetBundle {
  _RecordingBundle(this.keys);

  final List<String> keys;

  @override
  Future<ByteData> load(String key) async {
    keys.add(key);
    return ByteData.sublistView(utf8.encode(demoRuntimeConfigText()));
  }
}
