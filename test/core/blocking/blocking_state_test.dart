import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/blocking/blocking_state.dart';

void main() {
  test('only NoBlocking does not block', () {
    expect(const NoBlocking().isBlocking, isFalse);
    expect(const AppDisabled().isBlocking, isTrue);
    expect(const UpdateRequired().isBlocking, isTrue);
    expect(const Maintenance().isBlocking, isTrue);
  });

  test('states keep their values', () {
    expect(const AppDisabled(message: 'm').message, 'm');
    expect(const UpdateRequired(storeUrl: 'u').storeUrl, 'u');
    expect(const Maintenance(message: 'm').message, 'm');
    expect(const AppDisabled().message, isNull);
    expect(const Maintenance().message, isNull);
    expect(const UpdateRequired().storeUrl, isNull);
  });

  test('value equality and hash codes', () {
    // Non-const instances, so equality is not identity.
    final pairs = <(BlockingState, BlockingState)>[
      (NoBlocking(), NoBlocking()),
      (AppDisabled(message: 'x'), AppDisabled(message: 'x')),
      (AppDisabled(), AppDisabled()),
      (UpdateRequired(storeUrl: 'x'), UpdateRequired(storeUrl: 'x')),
      (Maintenance(message: 'x'), Maintenance(message: 'x')),
    ];
    for (final (a, b) in pairs) {
      expect(a, b);
      expect(a.hashCode, b.hashCode);
    }
  });

  test('different states or values are not equal', () {
    final states = <BlockingState>[
      NoBlocking(),
      AppDisabled(),
      AppDisabled(message: 'x'),
      UpdateRequired(),
      UpdateRequired(storeUrl: 'x'),
      Maintenance(),
      Maintenance(message: 'x'),
    ];
    for (final (i, a) in states.indexed) {
      for (final (j, b) in states.indexed) {
        expect(a == b, i == j, reason: '$a vs $b');
      }
    }
    // Same message, different kind.
    expect(AppDisabled(message: 'x'), isNot(Maintenance(message: 'x')));
  });

  group('UpdateRequired.storeUri', () {
    test('accepts an https URL with a host', () {
      for (final url in [
        'https://apps.apple.com/app/id0000000000',
        'https://play.google.com/store/apps/details?id=com.example.app',
        'https://example.com',
      ]) {
        expect(UpdateRequired(storeUrl: url).storeUri, Uri.parse(url));
      }
    });

    test('rejects missing, empty, malformed, http and hostless URLs', () {
      for (final url in <String?>[
        null,
        '',
        ' ',
        'not a url',
        'http://apps.apple.com/app/id0',
        'https://',
        'https:///path-only',
        'https:apps.apple.com',
        '/relative/path',
        'apps.apple.com/app/id0',
        'market://details?id=com.example',
        'itms-apps://apps.apple.com/app/id0',
        'javascript:alert(1)',
        'ftp://example.com',
        'https://user:secret@example.com',
        ' https://example.com',
        'https://exa mple.com',
        'https://[invalid',
      ]) {
        expect(
          UpdateRequired(storeUrl: url).storeUri,
          isNull,
          reason: '$url',
        );
      }
    });
  });
}
