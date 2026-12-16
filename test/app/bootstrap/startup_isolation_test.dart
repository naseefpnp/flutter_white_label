// The startup configuration path must work before, and without, the
// normal application: it may not depend on the service locator, router,
// networking or mock code (Step 4 checkpoint 2). The import-boundary
// checker stays authoritative for mock isolation; this test pins the
// narrower rule for these files.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

const List<String> _startupFiles = [
  'lib/core/config/config_failure.dart',
  'lib/core/config/runtime_config_loader.dart',
  'lib/app/bootstrap/startup_assertion.dart',
  'lib/app/bootstrap/startup_config_gate.dart',
  'lib/app/bootstrap/config_error_app.dart',
];

const List<String> _forbidden = [
  'package:get_it/',
  'package:go_router/',
  'package:dio/',
  'package:flutter_bloc/',
  '/mock/',
  '_mock',
];

final RegExp _directive = RegExp(
  r'''^\s*(?:import|export|part)\s+['"]([^'"]+)['"]''',
  multiLine: true,
);

void main() {
  for (final path in _startupFiles) {
    test('$path has no DI, router, network or mock dependency', () {
      final uris = [
        for (final match in _directive.allMatches(
          File(path).readAsStringSync(),
        ))
          match.group(1)!,
      ];
      expect(uris, isNotEmpty);
      for (final uri in uris) {
        for (final forbidden in _forbidden) {
          expect(uri, isNot(contains(forbidden)), reason: '$path imports $uri');
        }
      }
    });
  }
}
