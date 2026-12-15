// Runs the import-boundary checker against this project.
//
// Usage (from the repository root): dart run tool/check_import_boundaries.dart
// Exit codes: 0 clean, 1 violations found.
//
// The same check runs in the test suite (test/architecture/).
import 'dart:io';

import 'import_boundaries/import_boundaries.dart';
import 'import_boundaries/project_rules.dart';

void main() {
  final result = ImportBoundaryChecker(
    projectRoot: Directory.current.path,
    rules: projectRules,
  ).check();
  if (result.isClean) {
    stdout.writeln(result.format());
  } else {
    stderr.write(result.format());
    exitCode = 1;
  }
}
