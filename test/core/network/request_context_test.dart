import 'dart:math';
import 'dart:ui' show Locale;

import 'package:flutter/foundation.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_white_label/core/network/package_info_app_version.dart';
import 'package:flutter_white_label/core/network/request_context.dart';
import 'package:flutter_white_label/core/network/ulid.dart';
import 'package:package_info_plus/package_info_plus.dart';

import '../../support/network_support.dart';
import '../../support/runtime_config_sources.dart';

final RegExp ulidPattern = RegExp(r'^[0-9A-HJKMNP-TV-Z]{26}$');

void main() {
  group('headers', () {
    test('every required header from its source', () async {
      final context = testRequestContext(
        clientApp: 'acme-events',
        platform: ApiPlatform.ios,
        appVersion: FakeAppVersion('2.0.1+7'),
        deviceId: FakeDeviceId('install-123'),
        locale: FakeLocale(const Locale('fr', 'CA')),
        newRequestId: () => 'fixed-id',
      );
      expect(await context.headers(), {
        'X-Client-App': 'acme-events',
        'X-App-Version': '2.0.1+7',
        'X-Device-Id': 'install-123',
        'X-Platform': 'ios',
        'Accept-Language': 'fr-CA',
        'X-Request-Id': 'fixed-id',
      });
    });

    test('a new request ID for every call', () async {
      final context = testRequestContext(newRequestId: UlidGenerator().next);
      final ids = <String>{};
      for (var i = 0; i < 50; i++) {
        ids.add((await context.headers())['X-Request-Id']!);
      }
      expect(ids, hasLength(50));
      expect(ids.every(ulidPattern.hasMatch), isTrue);
    });

    test('providers are read on each call', () async {
      final version = FakeAppVersion('1.0.0+1');
      final device = FakeDeviceId('a');
      final locale = FakeLocale(const Locale('en'));
      final context = testRequestContext(
        appVersion: version,
        deviceId: device,
        locale: locale,
      );
      await context.headers();
      version.value = '1.0.1+2';
      device.value = 'b';
      locale.value = const Locale('de');
      final headers = await context.headers();
      expect(headers['X-App-Version'], '1.0.1+2');
      expect(headers['X-Device-Id'], 'b');
      expect(headers['Accept-Language'], 'de');
    });

    test('the default request IDs are ULIDs', () async {
      final context = RequestContext(
        clientApp: 'c',
        platform: ApiPlatform.android,
        fallbackLanguageTag: 'en',
        appVersion: FakeAppVersion(),
        deviceId: FakeDeviceId(),
        locale: FakeLocale(),
      );
      expect(
        (await context.headers())['X-Request-Id'],
        matches(ulidPattern),
      );
    });

    test('never an Authorization header', () async {
      expect(
        (await testRequestContext().headers()).keys,
        isNot(contains('Authorization')),
      );
    });
  });

  group('language', () {
    test('the device locale as a BCP 47 tag', () {
      expect(
        testRequestContext(
          locale: FakeLocale(const Locale('en', 'US')),
        ).languageTag(),
        'en-US',
      );
      expect(
        testRequestContext(
          locale: FakeLocale(
            const Locale.fromSubtags(
              languageCode: 'zh',
              scriptCode: 'Hant',
              countryCode: 'TW',
            ),
          ),
        ).languageTag(),
        'zh-Hant-TW',
      );
    });

    test('the configured fallback when unknown or undetermined', () {
      for (final locale in [null, const Locale('und')]) {
        expect(
          testRequestContext(
            fallbackLanguageTag: 'en-GB',
            locale: FakeLocale(locale),
          ).languageTag(),
          'en-GB',
          reason: '$locale',
        );
      }
    });

    test('PlatformLocaleProvider reads the platform locale', () {
      final binding = TestWidgetsFlutterBinding.ensureInitialized();
      binding.platformDispatcher.localeTestValue = const Locale('nl', 'BE');
      addTearDown(binding.platformDispatcher.clearLocaleTestValue);
      expect(
        const PlatformLocaleProvider().deviceLocale(),
        const Locale('nl', 'BE'),
      );
    });
  });

  group('from the runtime configuration', () {
    test(
      'client identity and language fallback come from the config',
      () async {
        final config = runtimeConfigOf(allApiRuntimeConfigText());
        final context = RequestContext.fromRuntimeConfig(
          config,
          platform: ApiPlatform.android,
          appVersion: FakeAppVersion(),
          deviceId: FakeDeviceId(),
          locale: FakeLocale(null),
        );
        expect(context.clientApp, config.client.id);
        expect(
          context.fallbackLanguageTag,
          config.runtime.localization.defaultLocale,
        );
        final headers = await context.headers();
        expect(headers['X-Client-App'], config.client.id);
        expect(
          headers['Accept-Language'],
          config.runtime.localization.defaultLocale,
        );
      },
    );
  });

  group('platform', () {
    tearDown(() => debugDefaultTargetPlatformOverride = null);

    test('Android and iOS', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.android;
      expect(ApiPlatform.current(), ApiPlatform.android);
      debugDefaultTargetPlatformOverride = TargetPlatform.iOS;
      expect(ApiPlatform.current(), ApiPlatform.ios);
      expect(ApiPlatform.android.name, 'android');
      expect(ApiPlatform.ios.name, 'ios');
    });

    test('other platforms are not supported', () {
      debugDefaultTargetPlatformOverride = TargetPlatform.macOS;
      expect(ApiPlatform.current, throwsStateError);
    });
  });

  test('toString leaves out the device ID', () {
    final context = testRequestContext(
      clientApp: 'acme',
      deviceId: FakeDeviceId('secret-install-id'),
    );
    expect(
      context.toString(),
      'RequestContext(clientApp: acme, platform: android)',
    );
    expect(context.toString(), isNot(contains('secret-install-id')));
  });

  group('ULID', () {
    test('encodes the time in the first 10 characters', () {
      final generator = UlidGenerator(
        random: Random(1),
        now: () => DateTime.fromMillisecondsSinceEpoch(1469922850259),
      );
      final ulid = generator.next();
      expect(ulid, matches(ulidPattern));
      // Example from the ULID specification (01ARZ3NDEKTSV4RRFFQ69G5FAV).
      expect(ulid.substring(0, 10), '01ARZ3NDEK');
    });

    test('the earliest and latest times', () {
      expect(
        UlidGenerator(
          now: () => DateTime.fromMillisecondsSinceEpoch(0),
        ).next().substring(0, 10),
        '0000000000',
      );
      expect(
        UlidGenerator(
          now: () => DateTime.fromMillisecondsSinceEpoch(0xFFFFFFFFFFFF),
        ).next().substring(0, 10),
        '7ZZZZZZZZZ',
      );
      expect(
        () => UlidGenerator(
          now: () => DateTime.fromMillisecondsSinceEpoch(-1),
        ).next(),
        throwsStateError,
      );
    });

    test('distinct IDs within one millisecond', () {
      final fixed = DateTime.fromMillisecondsSinceEpoch(1700000000000);
      final generator = UlidGenerator(now: () => fixed);
      final ids = {for (var i = 0; i < 1000; i++) generator.next()};
      expect(ids, hasLength(1000));
      expect(ids.map((id) => id.substring(0, 10)).toSet(), hasLength(1));
    });
  });

  group('PackageInfoAppVersionProvider', () {
    test('formats versionName+buildNumber from package info', () async {
      PackageInfo.setMockInitialValues(
        appName: 'app',
        packageName: 'com.example.app',
        version: '1.4.0',
        buildNumber: '42',
        buildSignature: '',
      );
      expect(await PackageInfoAppVersionProvider().appVersion(), '1.4.0+42');
    });

    test('without a build number', () {
      expect(
        PackageInfoAppVersionProvider.format(version: '1.4.0', buildNumber: ''),
        '1.4.0',
      );
    });

    test('loads once', () async {
      var loads = 0;
      final provider = PackageInfoAppVersionProvider(
        load: () async {
          loads++;
          return PackageInfo(
            appName: 'a',
            packageName: 'p',
            version: '3.0.0',
            buildNumber: '9',
          );
        },
      );
      expect(await provider.appVersion(), '3.0.0+9');
      expect(await provider.appVersion(), '3.0.0+9');
      expect(loads, 1);
    });

    test('a failed load is tried again next time', () async {
      var loads = 0;
      final provider = PackageInfoAppVersionProvider(
        load: () async {
          if (++loads == 1) {
            throw StateError('platform not ready');
          }
          return PackageInfo(
            appName: 'a',
            packageName: 'p',
            version: '3.0.0',
            buildNumber: '9',
          );
        },
      );
      await expectLater(provider.appVersion(), throwsStateError);
      expect(await provider.appVersion(), '3.0.0+9');
      expect(loads, 2);
    });
  });
}
