// Authoritative import-boundary check for this project (ADR-041, ADR-046).
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/import_boundaries/import_boundaries.dart';
import '../../tool/import_boundaries/project_rules.dart';

void main() {
  test('project respects import boundaries', () {
    final result = ImportBoundaryChecker(
      projectRoot: Directory.current.path,
      rules: projectRules,
    ).check();

    expect(result.isClean, isTrue, reason: result.format());
    expect(result.filesAnalyzed, greaterThan(0));
  });
}
