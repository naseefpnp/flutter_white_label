// The committed development runtime configuration (Phase 1 step 4,
// ADR-028) must be exactly what client_config produces from the
// development sample client, and must be loadable as a bundled asset.
import 'dart:convert';
import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:flutter/services.dart';
import 'package:flutter_test/flutter_test.dart';

import '../../tool/dev_runtime_config/dev_runtime_config.dart';

String _read(String path) => File(path).readAsStringSync();

RuntimeConfig _committed() => switch (parseRuntimeConfig(
  _read(runtimeConfigAssetPath),
)) {
  ConfigParseSuccess(:final value) => value,
  ConfigParseFailure(:final issues) => fail('$issues'),
};

void main() {
  TestWidgetsFlutterBinding.ensureInitialized();

  test('the committed file equals the generator output', () {
    final result = generateDevRuntimeConfig(_read(devClientPath));
    switch (result) {
      case DevRuntimeConfigFailed(:final issues):
        fail('$devClientPath is invalid: $issues');
      case DevRuntimeConfigGenerated(:final text, :final warnings):
        expect(
          _read(runtimeConfigAssetPath),
          text,
          reason:
              'Out of date: run `dart run tool/generate_dev_runtime_config.dart '
              '--write`, review and commit the result.',
        );
        expect(warnings, isEmpty, reason: 'The sample client should be clean.');
    }
  });

  test('the committed file passes runtime validation without issues', () {
    final result = parseRuntimeConfig(_read(runtimeConfigAssetPath));
    expect(result, isA<ConfigParseSuccess<RuntimeConfig>>());
    expect(result.issues, isEmpty);
  });

  test('it is a demo (all-mock) organization-mode configuration', () {
    final config = _committed();
    expect(config.environment, EnvironmentName.demo);
    expect(config.client.mode, AppMode.organization);
    expect(config.client.id, 'dev-sandbox');
    for (final module in ApiModule.values) {
      expect(config.runtime.api.modeOf(module), DataSourceMode.mock);
    }
    expect(config.runtime.api.baseUrl, isNull);
    // Builds the mock variant: the production entrypoint must reject it.
    expect(buildVariantOf(config), BuildVariant.mock);
  });

  test('it contains no build section and no other environments', () {
    final text = _read(runtimeConfigAssetPath);
    expect(text, isNot(contains('"build"')));
    expect(text, isNot(contains('"environments"')));
    expect(text, isNot(contains('applicationId')));
  });

  test('the generator reads source text, so duplicate keys fail', () {
    final source =
        _read(
          devClientPath,
        ).replaceFirst(
          '"schemaVersion": "1.0",',
          '"schemaVersion": "1.0",\n'
              '  "schemaVersion": "1.0",',
        );
    final result = generateDevRuntimeConfig(source);
    expect(result, isA<DevRuntimeConfigFailed>());
    expect(
      (result as DevRuntimeConfigFailed).issues.map((i) => i.code),
      contains(IssueCode.duplicateKey),
    );
  });

  group('byte-order mark (configuration spec §1.2, §5.3)', () {
    List<int> clientBytes() => File(devClientPath).readAsBytesSync();

    test('the bytes path (used by the tool) gives the committed file', () {
      final result = generateDevRuntimeConfigFromBytes(clientBytes());
      expect(
        (result as DevRuntimeConfigGenerated).text,
        _read(runtimeConfigAssetPath),
      );
    });

    test('a BOM-prefixed client.json fails with invalid-json only', () {
      final result = generateDevRuntimeConfigFromBytes([
        0xEF,
        0xBB,
        0xBF,
        ...clientBytes(),
      ]);
      expect(result, isA<DevRuntimeConfigFailed>());
      final issues = (result as DevRuntimeConfigFailed).issues;
      expect(issues.map((i) => (i.path, i.code)), [
        ('', IssueCode.invalidJson),
      ]);
    });

    test('the mark is kept, not dropped as by plain UTF-8 decoding', () {
      final bytes = [0xEF, 0xBB, 0xBF, ...utf8.encode('{}')];
      expect(utf8.decode(bytes), '{}');
      expect(decodeUtf8KeepingByteOrderMark(bytes), '\uFEFF{}');
      expect(decodeUtf8KeepingByteOrderMark(utf8.encode('{}')), '{}');
    });

    test('malformed UTF-8 fails with invalid-json', () {
      final result = generateDevRuntimeConfigFromBytes([0x7B, 0xFF, 0x7D]);
      expect(
        (result as DevRuntimeConfigFailed).issues.single.code,
        IssueCode.invalidJson,
      );
    });

    test('the tool reads the client file as bytes', () {
      final tool = _read('tool/generate_dev_runtime_config.dart');
      expect(tool, contains('generateDevRuntimeConfigFromBytes'));
      expect(tool, contains('readAsBytesSync()'));
      expect(tool, isNot(contains('generateDevRuntimeConfig(')));
    });
  });

  test('an invalid sample client produces nothing', () {
    final source = _read(
      devClientPath,
    ).replaceFirst('"dataSource": "mock"', '"dataSource": "api"');
    expect(generateDevRuntimeConfig(source), isA<DevRuntimeConfigFailed>());
  });

  test('the file is declared as a bundled asset', () async {
    final bundled = await rootBundle.loadString(runtimeConfigAssetPath);
    expect(bundled, _read(runtimeConfigAssetPath));
  });
}
