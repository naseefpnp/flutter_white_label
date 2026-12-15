import 'dart:io';

import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

void main() {
  test('there are 14 API modules, one per docs/api contract file', () {
    final contractFiles = Directory('../../docs/api')
        .listSync()
        .whereType<File>()
        .map((f) => f.uri.pathSegments.last)
        .where((n) => n.endsWith('.md'))
        .map((n) => n.substring(0, n.length - 3))
        .map((n) => n == 'app_bootstrap' ? 'bootstrap' : n)
        .toSet();
    expect(ApiModule.values, hasLength(14));
    expect(ApiModule.values.map((m) => m.key).toSet(), contractFiles);
  });

  test('API module keys are unique lowerCamel identifiers', () {
    final keys = ApiModule.values.map((m) => m.key).toList();
    expect(keys.toSet(), hasLength(keys.length));
    for (final key in keys) {
      expect(key, matches(RegExp(r'^[a-z][a-zA-Z]*$')));
    }
  });

  test('feature keys match configuration spec §3.8', () {
    expect(FeatureKey.values.map((k) => k.name), [
      'sessions',
      'speakers',
      'registration',
      'community',
      'membership',
      'cme',
      'certificates',
      'notifications',
      'eventDirectory',
      'myEvents',
    ]);
  });

  test('environment names', () {
    expect(EnvironmentName.values.map((e) => e.name), [
      'demo',
      'development',
      'staging',
      'production',
    ]);
  });

  test('workflow IDs are namespaced by their slot', () {
    workflowIdsBySlot.forEach((slot, ids) {
      for (final id in ids) {
        expect(id, startsWith('$slot.'));
      }
    });
    expect(registeredCustomWorkflowIds, isEmpty);
  });

  test('fixed navigation destinations are unique', () {
    expect(
      fixedNavigationDestinations.toSet(),
      hasLength(fixedNavigationDestinations.length),
    );
    expect(fixedNavigationDestinations, hasLength(12));
  });
}
