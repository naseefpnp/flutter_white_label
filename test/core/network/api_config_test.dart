import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/network/api_config.dart';

import '../../support/runtime_config_sources.dart';

String joined(String url) => ApiConfig.fromBaseUrl(url).baseUrl;

void main() {
  group('base URL joining', () {
    test('appends /v1 exactly once', () {
      expect(joined('https://api.example.com'), 'https://api.example.com/v1');
      expect(joined('https://api.example.com/'), 'https://api.example.com/v1');
      expect(
        joined('https://api.example.com///'),
        'https://api.example.com/v1',
      );
      expect(joined(' https://api.example.com '), 'https://api.example.com/v1');
    });

    test('keeps an existing /v1', () {
      expect(
        joined('https://api.example.com/v1'),
        'https://api.example.com/v1',
      );
      expect(
        joined('https://api.example.com/v1/'),
        'https://api.example.com/v1',
      );
    });

    test('keeps a base path', () {
      expect(
        joined('https://example.com/backend'),
        'https://example.com/backend/v1',
      );
      expect(
        joined('https://example.com/backend/v1/'),
        'https://example.com/backend/v1',
      );
      // Only a whole "v1" segment counts.
      expect(
        joined('https://example.com/apiv1'),
        'https://example.com/apiv1/v1',
      );
      expect(joined('https://example.com/v1x'), 'https://example.com/v1x/v1');
      expect(joined('https://example.com/v1/x'), 'https://example.com/v1/x/v1');
    });

    test('keeps the port', () {
      expect(
        joined('https://api.example.com:8443'),
        'https://api.example.com:8443/v1',
      );
    });
  });

  group('invalid URLs', () {
    final cases = <String, String>{
      '': 'not https',
      'not a url': 'not a URL',
      'api.example.com': 'not https',
      'http://api.example.com': 'not https',
      'ftp://api.example.com': 'not https',
      'https://': 'no host',
      'https:///path': 'no host',
      'https://user:secret@api.example.com': 'contains credentials',
      'https://api.example.com?x=1': 'contains a query',
      'https://api.example.com#top': 'contains a fragment',
      'https://api.example.com//v1': 'empty path segment',
      'https://api.example.com/a//b': 'empty path segment',
      'https://exa mple.com': 'not a URL',
    };
    for (final MapEntry(key: url, value: problem) in cases.entries) {
      test('"$url" → $problem', () {
        expect(
          () => ApiConfig.fromBaseUrl(url),
          throwsA(
            isA<StateError>().having(
              (e) => e.message,
              'message',
              'Invalid API base URL: $problem.',
            ),
          ),
        );
      });
    }

    test('the error never repeats the URL', () {
      try {
        ApiConfig.fromBaseUrl('https://user:secret@api.example.com');
        fail('expected an error');
      } on StateError catch (e) {
        expect(e.message, isNot(contains('secret')));
      }
    });
  });

  group('from the runtime configuration', () {
    test('uses runtime.api.baseUrl', () {
      final config = ApiConfig.fromRuntimeConfig(
        runtimeConfigOf(allApiRuntimeConfigText()),
      );
      expect(config.baseUrl, 'https://api.staging.example-platform.com/v1');
      expect(
        ApiConfig.fromRuntimeConfig(
          runtimeConfigOf(mixedRuntimeConfigText()),
        ).baseUrl,
        'https://api.dev.example-platform.com/v1',
      );
    });

    test('an all-mock configuration has no base URL', () {
      expect(
        () => ApiConfig.fromRuntimeConfig(
          runtimeConfigOf(demoRuntimeConfigText()),
        ),
        throwsStateError,
      );
    });
  });

  test('fixed timeouts', () {
    expect(ApiConfig.connectTimeout, const Duration(seconds: 10));
    expect(ApiConfig.sendTimeout, const Duration(seconds: 30));
    expect(ApiConfig.receiveTimeout, const Duration(seconds: 30));
  });

  test('value equality', () {
    expect(
      ApiConfig.fromBaseUrl('https://a.example.com/'),
      ApiConfig.fromBaseUrl('https://a.example.com/v1'),
    );
    expect(
      ApiConfig.fromBaseUrl('https://a.example.com'),
      isNot(ApiConfig.fromBaseUrl('https://b.example.com')),
    );
  });
}
