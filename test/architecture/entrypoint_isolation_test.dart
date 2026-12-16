// Entrypoint isolation (ADR-041) checked with the authoritative
// import-boundary checker (ADR-046): the production entrypoint's transitive
// closure contains no mock-side file, now that both entrypoints exist.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/import_boundaries/import_boundaries.dart';

CheckResult _check(String entry, List<String> forbidden) =>
    ImportBoundaryChecker(
      projectRoot: Directory.current.path,
      rules: [
        ReachabilityRule(
          id: 'test',
          description: 'test',
          entry: entry,
          forbidden: forbidden,
        ),
      ],
    ).check();

void main() {
  test('both entrypoints exist', () {
    expect(File('lib/main.dart').existsSync(), isTrue);
    expect(File('lib/main_mock.dart').existsSync(), isTrue);
  });

  test('lib/main.dart cannot reach mock-side code', () {
    final result = _check('lib/main.dart', [
      'lib/main_mock.dart',
      'lib/mock/**',
      '**/*_mock_datasource.dart',
      '**/*mock_registration*',
    ]);
    expect(result.isClean, isTrue, reason: result.format());
    expect(result.filesAnalyzed, greaterThan(1));
  });

  test('the closure is followed (control: the mock entrypoint reaches the '
      'shared bootstrap)', () {
    final result = _check('lib/main_mock.dart', [
      'lib/app/bootstrap/bootstrap.dart',
    ]);
    expect(result.isClean, isFalse);
  });

  test('lib/main.dart reaches the shared startup it relies on', () {
    // Control for the first test: the closure is not empty.
    final result = _check('lib/main.dart', [
      'lib/app/bootstrap/startup_config_gate.dart',
    ]);
    expect(result.isClean, isFalse);
  });
}
