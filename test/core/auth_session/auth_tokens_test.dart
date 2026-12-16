import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/auth_session/auth_tokens.dart';
import 'package:flutter_white_label/core/auth_session/stored_session.dart';
import 'package:flutter_white_label/core/network/api_config.dart';
import 'package:json_annotation/json_annotation.dart';

import '../../support/runtime_config_sources.dart';

Map<String, Object?> tokensJson({
  Object? tokenType = 'Bearer',
  Object? accessToken = 'access-secret',
  Object? accessTokenExpiresAt = '2026-12-16T10:15:00Z',
  Object? refreshToken = 'refresh-secret',
  Object? refreshTokenExpiresAt = '2027-01-15T10:00:00+02:00',
}) => {
  'tokenType': ?tokenType,
  'accessToken': ?accessToken,
  'accessTokenExpiresAt': ?accessTokenExpiresAt,
  'refreshToken': ?refreshToken,
  'refreshTokenExpiresAt': ?refreshTokenExpiresAt,
};

void main() {
  group('AuthTokens.fromJson (api/authentication.md §4.2)', () {
    test('parses the contract fields; times become UTC', () {
      final tokens = AuthTokens.fromJson(tokensJson());
      expect(tokens.tokenType, 'Bearer');
      expect(tokens.accessToken, 'access-secret');
      expect(tokens.refreshToken, 'refresh-secret');
      expect(tokens.accessTokenExpiresAt, DateTime.utc(2026, 12, 16, 10, 15));
      expect(tokens.refreshTokenExpiresAt, DateTime.utc(2027, 1, 15, 8));
      expect(tokens.accessTokenExpiresAt.isUtc, isTrue);
      expect(tokens.refreshTokenExpiresAt.isUtc, isTrue);
    });

    test('round-trips through toJson', () {
      final tokens = AuthTokens.fromJson(tokensJson());
      expect(AuthTokens.fromJson(tokens.toJson()), tokens);
      expect(
        tokens.toJson()['accessTokenExpiresAt'],
        '2026-12-16T10:15:00.000Z',
      );
    });

    for (final (name, json, field) in [
      ('missing access token', tokensJson(accessToken: null), 'accessToken'),
      ('empty access token', tokensJson(accessToken: ''), 'accessToken'),
      ('empty refresh token', tokensJson(refreshToken: ''), 'refreshToken'),
      ('numeric refresh token', tokensJson(refreshToken: 7), 'refreshToken'),
      ('other token type', tokensJson(tokenType: 'MAC'), 'tokenType'),
      ('lower-case bearer', tokensJson(tokenType: 'bearer'), 'tokenType'),
      (
        'unparseable expiry',
        tokensJson(accessTokenExpiresAt: 'soon'),
        'accessTokenExpiresAt',
      ),
      (
        'missing refresh expiry',
        tokensJson(refreshTokenExpiresAt: null),
        'refreshTokenExpiresAt',
      ),
    ]) {
      test('$name → CheckedFromJsonException naming the field', () {
        try {
          AuthTokens.fromJson(json);
          fail('expected CheckedFromJsonException');
        } on CheckedFromJsonException catch (e) {
          expect(e.key, field);
          expect(e.className, 'AuthTokens');
          expect(e.message, isNot(contains('secret')));
        }
      });
    }
  });

  test('value equality', () {
    expect(
      AuthTokens.fromJson(tokensJson()),
      AuthTokens.fromJson(tokensJson()),
    );
    expect(
      AuthTokens.fromJson(tokensJson()),
      isNot(AuthTokens.fromJson(tokensJson(accessToken: 'other'))),
    );
    expect(
      AuthTokens.fromJson(tokensJson()).hashCode,
      AuthTokens.fromJson(tokensJson()).hashCode,
    );
  });

  test('toString shows expiry times, never tokens', () {
    final tokens = AuthTokens.fromJson(tokensJson());
    expect(
      tokens.toString(),
      'AuthTokens(accessTokenExpiresAt: 2026-12-16T10:15:00.000Z, '
      'refreshTokenExpiresAt: 2027-01-15T08:00:00.000Z)',
    );
    final session = StoredSession(tokens: tokens, accountId: 'acc-secret');
    expect(session.toString(), isNot(contains('secret')));
  });

  group('StoredSession', () {
    test('an empty account ID is rejected without echoing anything', () {
      expect(
        () => StoredSession(
          tokens: AuthTokens.fromJson(tokensJson()),
          accountId: '',
        ),
        throwsA(
          isA<ArgumentError>().having((e) => e.name, 'name', 'accountId'),
        ),
      );
    });
  });

  group('SessionBinding', () {
    test('of the runtime configuration and API base URL', () {
      final config = runtimeConfigOf(allApiRuntimeConfigText());
      final binding = SessionBinding.of(
        config,
        ApiConfig.fromRuntimeConfig(config),
      );
      expect(binding.environment, config.environment.key);
      expect(binding.apiBaseUrl, endsWith('/v1'));
      expect(binding.toString(), 'SessionBinding(${config.environment.key})');
    });

    test('equality covers both parts', () {
      const a = SessionBinding(environment: 'production', apiBaseUrl: 'u');
      expect(
        a,
        const SessionBinding(environment: 'production', apiBaseUrl: 'u'),
      );
      expect(
        a,
        isNot(const SessionBinding(environment: 'staging', apiBaseUrl: 'u')),
      );
      expect(
        a,
        isNot(const SessionBinding(environment: 'production', apiBaseUrl: 'v')),
      );
    });
  });
}
