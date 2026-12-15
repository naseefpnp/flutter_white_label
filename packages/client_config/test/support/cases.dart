import 'fixtures.dart';

/// One invalid-document case: apply [path] = [value] to [base], expect an
/// error with [code] at [errorPath] (defaults to [path]).
///
/// [schemaRejects] states whether the generated JSON Schema must also
/// reject the document. Structural rules are expected in both validators;
/// content rules (secrets in free-form params, http:// in free-form
/// values) are Dart-only by design.
final class InvalidCase {
  const InvalidCase(
    this.name,
    this.path,
    this.value,
    this.code, {
    this.errorPathOverride,
    this.base = 'minimal_event.json',
    this.schemaRejects = true,
  });

  final String name;
  final String path;
  final Object? value;
  final String code;
  final String? errorPathOverride;
  final String base;
  final bool schemaRejects;

  String get errorPath => errorPathOverride ?? path;

  Map<String, Object?> build() {
    final json = fixture(base);
    mutate(json, path, value);
    return json;
  }
}

const _org = 'minimal_organization.json';
const _spec = 'spec_example.json';

/// 31 characters.
const _tooLong = 'abcdefghijklmnopqrstuvwxyz01234';

final List<InvalidCase> invalidCases = [
  // Root
  const InvalidCase(
    'missing schemaVersion',
    'schemaVersion',
    remove,
    'required',
  ),
  const InvalidCase('schemaVersion not a string', 'schemaVersion', 1, 'type'),
  const InvalidCase(
    'unsupported schemaVersion',
    'schemaVersion',
    '2.0',
    'unsupported-schema-version',
  ),
  const InvalidCase('unknown root property', 'extra', true, 'unknown-property'),
  const InvalidCase('missing runtime', 'runtime', remove, 'required'),
  const InvalidCase('\$schema not a string', r'$schema', 1, 'type'),

  // client
  const InvalidCase('client id uppercase', 'client.id', 'Acme-app', 'pattern'),
  const InvalidCase('client id too short', 'client.id', 'ab', 'pattern'),
  const InvalidCase(
    'client id trailing hyphen',
    'client.id',
    'acme-',
    'pattern',
  ),
  const InvalidCase(
    'displayName empty',
    'client.displayName',
    '',
    'min-length',
  ),
  const InvalidCase(
    'displayName too long',
    'client.displayName',
    _tooLong,
    'max-length',
  ),
  const InvalidCase('mode unknown', 'client.mode', 'app', 'enum'),
  const InvalidCase(
    'organizationId lowercase',
    'client.organizationId',
    '01jf3q8z7y6x5w4v3t2s1r0qpn',
    'pattern',
  ),
  const InvalidCase(
    'organizationId with I (not Crockford)',
    'client.organizationId',
    '01JF3Q8Z7Y6X5W4V3T2S1R0QPI',
    'pattern',
  ),
  const InvalidCase(
    'eventId too short',
    'client.eventId',
    '01JF3QA1B2',
    'pattern',
  ),
  const InvalidCase(
    'client unknown property',
    'client.tenant',
    'x',
    'unknown-property',
  ),

  // build
  const InvalidCase(
    'applicationId com.example prefix',
    'build.android.applicationId',
    'com.example.app',
    'pattern',
  ),
  const InvalidCase(
    'applicationId exactly com.example',
    'build.android.applicationId',
    'com.example',
    'pattern',
  ),
  const InvalidCase(
    'applicationId one segment',
    'build.android.applicationId',
    'acme',
    'pattern',
  ),
  const InvalidCase(
    'applicationId segment starts with digit',
    'build.android.applicationId',
    'com.1acme.app',
    'pattern',
  ),
  const InvalidCase(
    'bundleId underscore',
    'build.ios.bundleId',
    'com.acme_co.app',
    'pattern',
  ),
  const InvalidCase(
    'version name not semver',
    'build.version.name',
    '1.2',
    'pattern',
  ),
  const InvalidCase(
    'version name leading zero',
    'build.version.name',
    '01.2.3',
    'pattern',
  ),
  const InvalidCase(
    'buildNumber zero',
    'build.version.buildNumber',
    0,
    'minimum',
  ),
  const InvalidCase(
    'buildNumber above Android limit',
    'build.version.buildNumber',
    2100000001,
    'maximum',
  ),
  const InvalidCase(
    'buildNumber string',
    'build.version.buildNumber',
    '12',
    'type',
  ),
  const InvalidCase(
    'buildNumber fractional',
    'build.version.buildNumber',
    12.5,
    'type',
  ),
  const InvalidCase(
    'icon path traversal',
    'build.launcherIcon.source',
    '../icon.png',
    'pattern',
  ),
  const InvalidCase(
    'icon absolute path',
    'build.launcherIcon.source',
    '/assets/icon.png',
    'pattern',
  ),
  const InvalidCase(
    'icon embedded traversal',
    'build.launcherIcon.source',
    'assets/a/../icon.png',
    'pattern',
  ),
  const InvalidCase(
    'icon double slash',
    'build.launcherIcon.source',
    'assets//icon.png',
    'pattern',
  ),
  const InvalidCase(
    'icon backslash',
    'build.launcherIcon.source',
    r'assets\icon.png',
    'pattern',
  ),
  const InvalidCase(
    'icon directory',
    'build.launcherIcon.source',
    'assets/launcher/',
    'pattern',
  ),
  const InvalidCase(
    'adaptive background short color',
    'build.launcherIcon.android',
    {'adaptiveBackgroundColor': '#FFF'},
    'pattern',
    errorPathOverride: 'build.launcherIcon.android.adaptiveBackgroundColor',
  ),
  const InvalidCase(
    'splash color name',
    'build.splash',
    {'backgroundColor': 'red'},
    'pattern',
    errorPathOverride: 'build.splash.backgroundColor',
  ),
  const InvalidCase(
    'demo displayName too long',
    'build.demo.displayName',
    _tooLong,
    'max-length',
    base: _org,
  ),
  const InvalidCase(
    'demo iconBadge string',
    'build.demo.iconBadge',
    'yes',
    'type',
    base: _org,
  ),
  const InvalidCase(
    'demo androidApplicationId com.example',
    'build.demo.androidApplicationId',
    'com.example.demo',
    'pattern',
    base: _org,
  ),
  const InvalidCase(
    'build missing launcherIcon',
    'build.launcherIcon',
    remove,
    'required',
  ),

  // runtime.environments
  const InvalidCase(
    'environments missing demo',
    'runtime.environments.demo',
    remove,
    'required',
  ),
  const InvalidCase('unknown environment', 'runtime.environments.qa', {
    'dataSource': 'mock',
  }, 'unknown-property'),
  const InvalidCase(
    'dataSource unknown',
    'runtime.environments.demo.dataSource',
    'remote',
    'enum',
  ),
  const InvalidCase(
    'dataSource missing',
    'runtime.environments.demo.dataSource',
    remove,
    'required',
  ),
  const InvalidCase(
    'apiBaseUrl with path',
    'runtime.environments.production.apiBaseUrl',
    'https://api.example-platform.com/v1',
    'pattern',
    base: _org,
  ),
  const InvalidCase(
    'apiBaseUrl http',
    'runtime.environments.production.apiBaseUrl',
    'http://api.example-platform.com',
    'pattern',
    base: _org,
  ),
  const InvalidCase(
    'apiBaseUrl with query',
    'runtime.environments.production.apiBaseUrl',
    'https://api.example-platform.com?x=1',
    'pattern',
    base: _org,
  ),
  const InvalidCase(
    'apiBaseUrl with credentials',
    'runtime.environments.production.apiBaseUrl',
    'https://user:pw@api.example-platform.com',
    'pattern',
    base: _org,
  ),
  const InvalidCase(
    'override key not an API module',
    'runtime.environments.development.dataSourceOverrides.chat',
    'mock',
    'invalid-key',
    base: _spec,
  ),
  const InvalidCase(
    'override key is a feature key, not a module',
    'runtime.environments.development.dataSourceOverrides.eventDirectory',
    'mock',
    'invalid-key',
    base: _spec,
  ),
  const InvalidCase(
    'override value unknown',
    'runtime.environments.development.dataSourceOverrides.community',
    'remote',
    'enum',
    base: _spec,
  ),

  // runtime.branding
  const InvalidCase(
    'light missing onPrimary',
    'runtime.branding.colors.light.onPrimary',
    remove,
    'required',
  ),
  const InvalidCase(
    'light unknown role',
    'runtime.branding.colors.light.tertiary',
    '#000000',
    'unknown-property',
  ),
  const InvalidCase(
    'light color without hash',
    'runtime.branding.colors.light.primary',
    '0B3D91',
    'pattern',
  ),
  const InvalidCase(
    'dark not an object',
    'runtime.branding.colors.dark',
    'none',
    'type',
  ),
  const InvalidCase(
    'dark missing primary',
    'runtime.branding.colors.dark.primary',
    remove,
    'required',
    base: _org,
  ),
  const InvalidCase(
    'logo missing primary',
    'runtime.branding.logo.primary',
    remove,
    'required',
  ),
  const InvalidCase(
    'fonts empty',
    'runtime.branding.typography.fonts',
    <Object?>[],
    'min-items',
    base: _spec,
  ),
  const InvalidCase(
    'font weight below range',
    'runtime.branding.typography.fonts[0].weight',
    50,
    'minimum',
    base: _spec,
  ),
  const InvalidCase(
    'font weight above range',
    'runtime.branding.typography.fonts[0].weight',
    1000,
    'maximum',
    base: _spec,
  ),
  const InvalidCase(
    'font style unknown',
    'runtime.branding.typography.fonts[1].style',
    'oblique',
    'enum',
    base: _spec,
  ),
  const InvalidCase(
    'type scale unknown',
    'runtime.branding.typography.scale',
    'huge',
    'enum',
    base: _spec,
  ),
  const InvalidCase(
    'corner radius unknown',
    'runtime.branding.shape.cornerRadius',
    'round',
    'enum',
    base: _spec,
  ),

  // runtime.localization
  const InvalidCase(
    'defaultLocale underscore',
    'runtime.localization.defaultLocale',
    'en_US',
    'pattern',
  ),
  const InvalidCase(
    'defaultLocale word',
    'runtime.localization.defaultLocale',
    'english',
    'pattern',
  ),
  const InvalidCase(
    'supportedLocales empty',
    'runtime.localization.supportedLocales',
    <Object?>[],
    'min-items',
  ),
  const InvalidCase(
    'supportedLocales duplicate',
    'runtime.localization.supportedLocales',
    ['en', 'en'],
    'unique-items',
    errorPathOverride: 'runtime.localization.supportedLocales[1]',
  ),

  // runtime.auth
  const InvalidCase(
    'realm unknown',
    'runtime.auth.realms',
    ['tenant'],
    'enum',
    errorPathOverride: 'runtime.auth.realms[0]',
  ),
  const InvalidCase(
    'realms empty',
    'runtime.auth.realms',
    <Object?>[],
    'min-items',
  ),
  const InvalidCase(
    'allowAnonymousBrowsing string',
    'runtime.auth.allowAnonymousBrowsing',
    'yes',
    'type',
  ),
  const InvalidCase(
    'realm label locale invalid',
    'runtime.auth.realmLabels.global',
    {'english': 'Platform'},
    'invalid-key',
    errorPathOverride: 'runtime.auth.realmLabels.global.english',
    base: _org,
  ),

  // runtime.features
  const InvalidCase(
    'unknown feature key',
    'runtime.features.chat',
    {'enabled': true},
    'unknown-property',
    base: _spec,
  ),
  const InvalidCase(
    'core feature key listed',
    'runtime.features.profile',
    {'enabled': true},
    'unknown-property',
    base: _spec,
  ),
  const InvalidCase(
    'feature missing enabled',
    'runtime.features.speakers.enabled',
    remove,
    'required',
    base: _spec,
  ),
  const InvalidCase(
    'feature enabled string',
    'runtime.features.speakers.enabled',
    'true',
    'type',
    base: _spec,
  ),
  const InvalidCase(
    'unknown sessions option',
    'runtime.features.sessions.options.color',
    'blue',
    'unknown-property',
    base: _spec,
  ),
  const InvalidCase(
    'option on option-less feature',
    'runtime.features.speakers.options',
    {'grid': true},
    'unknown-property',
    errorPathOverride: 'runtime.features.speakers.options.grid',
    base: _spec,
  ),
  const InvalidCase(
    'option wrong type',
    'runtime.features.cme.options.showTranscript',
    'x',
    'type',
    base: _org,
  ),

  // runtime.navigation
  const InvalidCase(
    'navigation style unknown',
    'runtime.navigation.style',
    'tabs',
    'enum',
  ),
  const InvalidCase(
    'navigation items empty',
    'runtime.navigation.items',
    <Object?>[],
    'min-items',
  ),
  const InvalidCase(
    'destination unknown',
    'runtime.navigation.items[0].destination',
    'settings',
    'enum',
  ),
  const InvalidCase(
    'workflow destination without registered workflows',
    'runtime.navigation.items[0].destination',
    'workflow:onboarding',
    'enum',
  ),
  const InvalidCase(
    'label empty object',
    'runtime.navigation.items[0].label',
    <String, Object?>{},
    'min-properties',
  ),
  const InvalidCase(
    'label locale key invalid',
    'runtime.navigation.items[0].label',
    {'en_US': 'Home'},
    'invalid-key',
    errorPathOverride: 'runtime.navigation.items[0].label.en_US',
  ),
  const InvalidCase(
    'label value empty',
    'runtime.navigation.items[0].label.en',
    '',
    'min-length',
  ),
  const InvalidCase(
    'icon key with hyphen',
    'runtime.navigation.items[0].icon',
    'home-icon',
    'pattern',
  ),
  const InvalidCase(
    'icon key capitalized',
    'runtime.navigation.items[0].icon',
    'Home',
    'pattern',
  ),
  const InvalidCase(
    'eventShell item unknown property',
    'runtime.navigation.eventShell.items[0].badge',
    true,
    'unknown-property',
    base: _org,
  ),

  // runtime.workflows
  const InvalidCase(
    'dashboard missing',
    'runtime.workflows.dashboard',
    remove,
    'required',
  ),
  const InvalidCase(
    'dashboard id unknown',
    'runtime.workflows.dashboard.id',
    'dashboard.custom',
    'enum',
  ),
  const InvalidCase(
    'dashboard id from another slot',
    'runtime.workflows.dashboard.id',
    'registration.standard',
    'enum',
  ),
  const InvalidCase(
    'params missing',
    'runtime.workflows.eventDetails.params',
    remove,
    'required',
  ),
  const InvalidCase(
    'params not an object',
    'runtime.workflows.eventDetails.params',
    <Object?>[],
    'type',
  ),
  const InvalidCase(
    'custom workflow listed',
    'runtime.workflows.custom',
    [
      {'id': 'custom.onboarding', 'params': <String, Object?>{}},
    ],
    'max-items',
    base: _spec,
  ),
  const InvalidCase('unknown workflow slot', 'runtime.workflows.onboarding', {
    'id': 'onboarding.standard',
    'params': <String, Object?>{},
  }, 'unknown-property'),

  // runtime.links
  const InvalidCase(
    'privacy url ftp',
    'runtime.links.privacyPolicyUrl',
    'ftp://example-platform.com/privacy',
    'pattern',
  ),
  const InvalidCase(
    'privacy url http',
    'runtime.links.privacyPolicyUrl',
    'http://example-platform.com/privacy',
    'pattern',
  ),
  const InvalidCase(
    'terms url with space',
    'runtime.links.termsUrl',
    'https://example platform.com',
    'pattern',
  ),
  const InvalidCase(
    'support email without domain',
    'runtime.links.supportEmail',
    'support',
    'pattern',
  ),
  const InvalidCase(
    'support email without dot',
    'runtime.links.supportEmail',
    'support@localhost',
    'pattern',
  ),
  const InvalidCase(
    'links missing termsUrl',
    'runtime.links.termsUrl',
    remove,
    'required',
  ),

  // Forbidden keys at structural positions: both validators reject; Dart
  // reports the more specific code.
  const InvalidCase('forbidden key at root', 'apiKey', 'x', 'forbidden-key'),
  const InvalidCase(
    'forbidden key in environment',
    'runtime.environments.demo.token',
    'x',
    'forbidden-key',
  ),

  // Dart-only content rules inside free-form workflow params.
  const InvalidCase(
    'forbidden key in params',
    'runtime.workflows.dashboard.params.apiKey',
    'x',
    'forbidden-key',
    schemaRejects: false,
  ),
  const InvalidCase(
    'forbidden key variant in params',
    'runtime.workflows.dashboard.params.client_secret',
    'x',
    'forbidden-key',
    schemaRejects: false,
  ),
  const InvalidCase(
    'forbidden key in nested params',
    'runtime.workflows.eventDetails.params',
    {
      'nested': {'Signing-Config': 'x'},
    },
    'forbidden-key',
    errorPathOverride:
        'runtime.workflows.eventDetails.params.nested["Signing-Config"]',
    schemaRejects: false,
  ),
  const InvalidCase(
    'http url in params',
    'runtime.workflows.dashboard.params.link',
    'HTTP://example.com',
    'insecure-url',
    schemaRejects: false,
  ),
  const InvalidCase(
    'http url in params array',
    'runtime.workflows.dashboard.params',
    {
      'links': ['https://ok.example.com', 'http://example.com'],
    },
    'insecure-url',
    errorPathOverride: 'runtime.workflows.dashboard.params.links[1]',
    schemaRejects: false,
  ),
];
