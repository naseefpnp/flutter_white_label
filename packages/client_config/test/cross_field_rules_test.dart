import 'package:client_config/client_config.dart';
import 'package:test/test.dart';

import 'support/fixtures.dart';
import 'support/validation.dart';

const _event = 'minimal_event.json';
const _org = 'minimal_organization.json';
const _spec = 'spec_example.json';

/// A change set applied to a valid fixture and the issue it must produce.
final class RuleCase {
  const RuleCase(
    this.name,
    this.changes,
    this.path,
    this.code, {
    this.base = _event,
    this.warning = false,
  });

  final String name;
  final List<(String, Object?)> changes;
  final String path;
  final String code;
  final String base;
  final bool warning;

  Map<String, Object?> build() {
    final json = fixture(base);
    for (final (path, value) in changes) {
      mutate(json, path, value);
    }
    return json;
  }
}

String _chars(int n) => 'x' * n;

Map<String, Object?> _item(String destination, {String label = 'Item'}) => {
  'destination': destination,
  'label': {'en': label},
  'icon': 'home',
};

final List<RuleCase> ruleCases = [
  // client
  const RuleCase(
    'event mode without eventId',
    [
      ('client.eventId', remove),
    ],
    'client.eventId',
    IssueCode.required,
  ),
  const RuleCase(
    'organization mode with eventId',
    [('client.eventId', '01JF3QA1B2C3D4E5F6G7H8J9KM')],
    'client.eventId',
    IssueCode.notAllowed,
    base: _org,
  ),

  // build
  const RuleCase(
    'adaptive foreground without background color',
    [
      (
        'build.launcherIcon.android',
        {'adaptiveForeground': 'assets/launcher/fg.png'},
      ),
    ],
    'build.launcherIcon.android.adaptiveBackgroundColor',
    IssueCode.required,
  ),
  const RuleCase(
    'demo Android ID equals production',
    [
      ('build.demo', {'androidApplicationId': 'com.acme.minimalevent'}),
    ],
    'build.demo.androidApplicationId',
    IssueCode.demoIdentity,
  ),
  const RuleCase(
    'demo iOS ID equals production',
    [
      ('build.demo', {'iosBundleId': 'com.acme.minimalevent'}),
    ],
    'build.demo.iosBundleId',
    IssueCode.demoIdentity,
  ),
  RuleCase(
    'default demo display name exceeds 30 characters',
    [('client.displayName', _chars(26))],
    'build.demo.displayName',
    IssueCode.maxLength,
  ),

  // environments (detailed matrix in data_source_rules_test.dart)
  const RuleCase(
    'production with mock data source',
    [('runtime.environments.production.dataSource', 'mock')],
    'runtime.environments.production.dataSource',
    IssueCode.dataSourcePolicy,
    base: _org,
  ),
  const RuleCase(
    'production with an api override',
    [
      (
        'runtime.environments.production.dataSourceOverrides',
        {'community': 'api'},
      ),
    ],
    'runtime.environments.production.dataSourceOverrides',
    IssueCode.notAllowed,
    base: _org,
  ),
  const RuleCase(
    'production with empty overrides object',
    [
      (
        'runtime.environments.production.dataSourceOverrides',
        <String, Object?>{},
      ),
    ],
    'runtime.environments.production.dataSourceOverrides',
    IssueCode.notAllowed,
    base: _org,
  ),
  const RuleCase(
    'demo with api data source',
    [
      (
        'runtime.environments.demo',
        {'dataSource': 'api', 'apiBaseUrl': 'https://api.example.com'},
      ),
    ],
    'runtime.environments.demo.dataSource',
    IssueCode.dataSourcePolicy,
  ),
  const RuleCase(
    'demo with a mock override',
    [
      (
        'runtime.environments.demo.dataSourceOverrides',
        {'community': 'mock'},
      ),
    ],
    'runtime.environments.demo.dataSourceOverrides',
    IssueCode.notAllowed,
  ),
  const RuleCase(
    'api environment without apiBaseUrl',
    [
      ('runtime.environments.staging', {'dataSource': 'api'}),
    ],
    'runtime.environments.staging.apiBaseUrl',
    IssueCode.required,
  ),
  const RuleCase(
    'all-mock environment with unused apiBaseUrl',
    [
      (
        'runtime.environments.development',
        {'dataSource': 'mock', 'apiBaseUrl': 'https://api.example.com'},
      ),
    ],
    'runtime.environments.development.apiBaseUrl',
    IssueCode.unused,
    warning: true,
  ),

  // branding
  const RuleCase(
    'fontFamily without fonts',
    [
      ('runtime.branding.typography', {'fontFamily': 'Acme'}),
    ],
    'runtime.branding.typography.fonts',
    IssueCode.required,
  ),
  const RuleCase(
    'fonts without fontFamily',
    [('runtime.branding.typography.fontFamily', remove)],
    'runtime.branding.typography.fontFamily',
    IssueCode.required,
    base: _spec,
  ),
  const RuleCase(
    'fonts without weight 400',
    [('runtime.branding.typography.fonts[0].weight', 300)],
    'runtime.branding.typography.fonts',
    IssueCode.missingRegularWeight,
    base: _spec,
  ),
  const RuleCase(
    'onPrimary contrast below 4.5:1',
    [('runtime.branding.colors.light.onPrimary', '#777777')],
    'runtime.branding.colors.light.onPrimary',
    IssueCode.contrast,
  ),
  const RuleCase(
    'onSurface contrast below 4.5:1',
    [('runtime.branding.colors.light.onSurface', '#EEEEEE')],
    'runtime.branding.colors.light.onSurface',
    IssueCode.contrast,
    base: _spec,
  ),
  const RuleCase(
    'onError contrast below 4.5:1',
    [('runtime.branding.colors.light.onError', '#C04040')],
    'runtime.branding.colors.light.onError',
    IssueCode.contrast,
    base: _spec,
  ),
  const RuleCase(
    'onSecondary contrast below 4.5:1',
    [('runtime.branding.colors.light.onSecondary', '#F0B000')],
    'runtime.branding.colors.light.onSecondary',
    IssueCode.contrast,
    base: _spec,
  ),
  const RuleCase(
    'dark onPrimary contrast below 4.5:1',
    [('runtime.branding.colors.dark.onPrimary', '#9AC4FF')],
    'runtime.branding.colors.dark.onPrimary',
    IssueCode.contrast,
    base: _org,
  ),
  const RuleCase(
    'primary against background below 3:1 is a warning',
    [('runtime.branding.colors.light.background', '#1A3D80')],
    'runtime.branding.colors.light.background',
    IssueCode.contrast,
    base: _spec,
    warning: true,
  ),
  const RuleCase(
    'translucent color is not checked',
    [('runtime.branding.colors.light.onPrimary', '#80FFFFFF')],
    'runtime.branding.colors.light.onPrimary',
    IssueCode.contrastUnchecked,
    warning: true,
  ),

  // localization
  const RuleCase(
    'defaultLocale not supported',
    [
      ('runtime.localization.supportedLocales', ['de']),
      ('runtime.navigation.items[0].label', {'en': 'Home', 'de': 'Start'}),
      ('runtime.navigation.items[1].label', {'en': 'Me', 'de': 'Ich'}),
    ],
    'runtime.localization.defaultLocale',
    IssueCode.localeNotSupported,
  ),
  const RuleCase(
    'navigation label without default locale',
    [
      ('runtime.localization.supportedLocales', ['en', 'de']),
      ('runtime.navigation.items[0].label', {'de': 'Start'}),
    ],
    'runtime.navigation.items[0].label',
    IssueCode.missingDefaultLocale,
  ),
  const RuleCase(
    'eventShell label without default locale',
    [
      ('runtime.navigation.eventShell.items[0].label', {'ar': 'نظرة'}),
    ],
    'runtime.navigation.eventShell.items[0].label',
    IssueCode.missingDefaultLocale,
    base: _org,
  ),
  const RuleCase(
    'realm label without default locale',
    [
      ('runtime.auth.realmLabels.organization', {'ar': 'حساب'}),
    ],
    'runtime.auth.realmLabels.organization',
    IssueCode.missingDefaultLocale,
    base: _org,
  ),
  const RuleCase(
    'locale matching is exact (case-sensitive)',
    [
      ('runtime.localization.defaultLocale', 'EN'),
      ('runtime.navigation.items[0].label', {'en': 'Home', 'EN': 'Home'}),
      ('runtime.navigation.items[1].label', {'en': 'Me', 'EN': 'Me'}),
    ],
    'runtime.localization.defaultLocale',
    IssueCode.localeNotSupported,
  ),

  // auth
  const RuleCase(
    'realm labels with a single realm are unused',
    [
      ('runtime.auth.realms', ['global']),
      (
        'runtime.auth.realmLabels',
        {
          'global': {'en-GB': 'Platform'},
        },
      ),
    ],
    'runtime.auth.realmLabels.global',
    IssueCode.unused,
    base: _org,
    warning: true,
  ),

  // features
  const RuleCase(
    'eventDirectory enabled in event mode',
    [
      (
        'runtime.features',
        {
          'eventDirectory': {'enabled': true},
        },
      ),
    ],
    'runtime.features.eventDirectory.enabled',
    IssueCode.notAllowed,
  ),
  const RuleCase(
    'myEvents enabled in event mode',
    [
      (
        'runtime.features',
        {
          'myEvents': {'enabled': true},
        },
      ),
    ],
    'runtime.features.myEvents.enabled',
    IssueCode.notAllowed,
  ),
  const RuleCase(
    'cme showTranscript in event mode',
    [
      (
        'runtime.features',
        {
          'cme': {
            'enabled': true,
            'options': {'showTranscript': false},
          },
        },
      ),
    ],
    'runtime.features.cme.options.showTranscript',
    IssueCode.notAllowed,
  ),

  // navigation
  RuleCase(
    'one bottom tab',
    [
      ('runtime.navigation.items', [_item('home')]),
    ],
    'runtime.navigation.items',
    IssueCode.itemCount,
  ),
  RuleCase(
    'six bottom tabs',
    [
      (
        'runtime.features',
        {
          for (final f in [
            'sessions',
            'speakers',
            'certificates',
            'notifications',
          ])
            f: {'enabled': true},
        },
      ),
      (
        'runtime.navigation.items',
        [
          _item('home'),
          _item('sessions'),
          _item('speakers'),
          _item('certificates'),
          _item('notifications'),
          _item('profile'),
        ],
      ),
    ],
    'runtime.navigation.items',
    IssueCode.itemCount,
  ),
  RuleCase(
    'duplicate destination',
    [
      ('runtime.navigation.items', [_item('home'), _item('home')]),
    ],
    'runtime.navigation.items[1].destination',
    IssueCode.duplicateDestination,
  ),
  const RuleCase(
    'destination of an unlisted (disabled) feature',
    [('runtime.navigation.items[1].destination', 'sessions')],
    'runtime.navigation.items[1].destination',
    IssueCode.featureDisabled,
  ),
  const RuleCase(
    'destination of an explicitly disabled feature',
    [
      ('runtime.features.speakers', {'enabled': false}),
    ],
    'runtime.navigation.items[2].destination',
    IssueCode.featureDisabled,
    base: _spec,
  ),
  const RuleCase(
    'eventDirectory destination in event mode',
    [('runtime.navigation.items[1].destination', 'eventDirectory')],
    'runtime.navigation.items[1].destination',
    IssueCode.notAllowed,
  ),
  RuleCase(
    'eventShell in event mode',
    [
      (
        'runtime.navigation.eventShell',
        {
          'style': 'bottomTabs',
          'items': [_item('home'), _item('profile')],
        },
      ),
    ],
    'runtime.navigation.eventShell',
    IssueCode.notAllowed,
  ),
  RuleCase(
    'eventShell with one bottom tab',
    [
      (
        'runtime.navigation.eventShell.items',
        [
          {
            'destination': 'home',
            'label': {'en-GB': 'Overview'},
            'icon': 'home',
          },
        ],
      ),
    ],
    'runtime.navigation.eventShell.items',
    IssueCode.itemCount,
    base: _org,
  ),
  RuleCase(
    'tab label longer than 16 characters',
    [('runtime.navigation.items[0].label.en', _chars(17))],
    'runtime.navigation.items[0].label.en',
    IssueCode.labelTooLong,
  ),
  RuleCase(
    'tab label too long in a non-identifier locale',
    [
      (
        'runtime.navigation.eventShell.items[0].label',
        {
          'en-GB': _chars(17),
        },
      ),
    ],
    'runtime.navigation.eventShell.items[0].label["en-GB"]',
    IssueCode.labelTooLong,
    base: _org,
  ),

  // workflows
  const RuleCase(
    'organization dashboard in event mode',
    [('runtime.workflows.dashboard.id', 'dashboard.organization_standard')],
    'runtime.workflows.dashboard.id',
    IssueCode.workflowMode,
  ),
  const RuleCase(
    'event dashboard in organization mode',
    [('runtime.workflows.dashboard.id', 'dashboard.event_standard')],
    'runtime.workflows.dashboard.id',
    IssueCode.workflowMode,
    base: _org,
  ),
  const RuleCase(
    'registration enabled without registration workflow',
    [('runtime.workflows.registration', remove)],
    'runtime.workflows.registration',
    IssueCode.required,
    base: _spec,
  ),
  const RuleCase(
    'registration workflow while registration is disabled',
    [
      (
        'runtime.workflows.registration',
        {
          'id': 'registration.standard',
          'params': <String, Object?>{},
        },
      ),
    ],
    'runtime.workflows.registration',
    IssueCode.featureDisabled,
  ),
];

void main() {
  group('valid fixtures pass every cross-field rule', () {
    for (final name in validFixtures) {
      test(name, () {
        final result = parseClientConfigJson(fixture(name));
        expect(errorsOf(result), isEmpty);
      });
    }
  });

  group('rule cases', () {
    for (final c in ruleCases) {
      test('${c.name} -> ${c.code} at ${c.path}', () {
        final result = parseClientConfigJson(c.build());
        final issues = c.warning ? warningsOf(result) : errorsOf(result);
        expect(issues, contains((c.path, c.code)), reason: '${result.issues}');
        if (c.warning) {
          expect(errorsOf(result), isEmpty);
          expect(result, isA<ConfigParseSuccess<ValidatedClientConfig>>());
        } else {
          // Each case violates exactly one rule.
          expect(errorsOf(result), hasLength(1), reason: '${result.issues}');
          expect(result, isA<ConfigParseFailure<ValidatedClientConfig>>());
        }
      });
    }
  });

  group('boundaries and allowed variants', () {
    void valid(
      String name,
      List<(String, Object?)> changes, {
      String base = _event,
    }) {
      test(name, () {
        final json = fixture(base);
        for (final (path, value) in changes) {
          mutate(json, path, value);
        }
        final result = parseClientConfigJson(json);
        expect(errorsOf(result), isEmpty, reason: '${result.issues}');
      });
    }

    valid('default demo display name of exactly 30 characters', [
      ('client.displayName', _chars(25)),
    ]);
    valid('long display name with explicit demo name', [
      ('client.displayName', _chars(30)),
      ('build.demo', {'displayName': 'Short Demo'}),
    ]);
    valid('adaptive foreground with background color', [
      (
        'build.launcherIcon.android',
        {
          'adaptiveForeground': 'assets/launcher/fg.png',
          'adaptiveBackgroundColor': '#FFFFFF',
        },
      ),
    ]);
    valid('tab label of exactly 16 characters', [
      ('runtime.navigation.items[0].label.en', _chars(16)),
    ]);
    valid('drawer labels are not limited to 16 characters', [
      ('runtime.navigation.style', 'drawer'),
      ('runtime.navigation.items[0].label.en', _chars(40)),
    ]);
    valid('drawer with a single item', [
      ('runtime.navigation.style', 'drawer'),
      ('runtime.navigation.items', [_item('home')]),
    ]);
    valid('exactly two bottom tabs', []);
    valid('exactly five bottom tabs', [
      (
        'runtime.features',
        {
          for (final f in ['sessions', 'speakers', 'certificates'])
            f: {'enabled': true},
        },
      ),
      (
        'runtime.navigation.items',
        [
          _item('home'),
          _item('sessions'),
          _item('speakers'),
          _item('certificates'),
          _item('profile'),
        ],
      ),
    ]);
    valid('the same destination in the main shell and the eventShell', [
      ('runtime.navigation.items[0].destination', 'home'),
    ], base: _org);
    valid('organization-only features listed as disabled in event mode', [
      (
        'runtime.features',
        {
          'eventDirectory': {'enabled': false},
          'myEvents': {'enabled': false},
        },
      ),
    ]);
    valid('membership in event mode is not restricted (Q-06 open)', [
      (
        'runtime.features',
        {
          'membership': {'enabled': true},
        },
      ),
      ('runtime.navigation.items[1].destination', 'membership'),
    ]);
    valid('organization mode features default to enabled', [
      ('runtime.features.eventDirectory', remove),
      ('runtime.features.myEvents', remove),
    ], base: _org);
    valid('missing color roles are not checked (derived later)', [
      (
        'runtime.branding.colors.light',
        {
          'primary': '#0B3D91',
          'onPrimary': '#FFFFFF',
          'surface': '#FFFFFF',
        },
      ),
    ]);
    valid('opaque #FFRRGGBB colors are checked like #RRGGBB', [
      ('runtime.branding.colors.light.onPrimary', '#FFFFFFFF'),
    ]);
    valid('dark colors may be null', [
      ('runtime.branding.colors.dark', null),
    ]);
    valid('realm labels with both realms', [], base: _org);
    valid('registration workflow is optional while the feature is off', [
      ('runtime.workflows.registration', remove),
      ('runtime.features.registration', remove),
    ], base: _org);
  });

  test('multiple cross-field errors are collected in one run', () {
    final json = fixture(_event);
    mutate(json, 'client.eventId', remove);
    mutate(json, 'runtime.navigation.items[1].destination', 'sessions');
    mutate(
      json,
      'runtime.workflows.dashboard.id',
      'dashboard.organization_standard',
    );
    mutate(json, 'runtime.environments.staging', {'dataSource': 'api'});
    mutate(json, 'runtime.branding.colors.light.onPrimary', '#777777');
    final result = parseClientConfigJson(json);
    expect(
      errorsOf(result),
      unorderedEquals([
        ('client.eventId', IssueCode.required),
        ('runtime.navigation.items[1].destination', IssueCode.featureDisabled),
        ('runtime.workflows.dashboard.id', IssueCode.workflowMode),
        ('runtime.environments.staging.apiBaseUrl', IssueCode.required),
        ('runtime.branding.colors.light.onPrimary', IssueCode.contrast),
      ]),
    );
  });

  test('cross-field rules run only after structural validation passes', () {
    final json = fixture(_event);
    mutate(json, 'client.eventId', remove); // cross-field
    mutate(json, 'client.mode', 'app'); // structural
    final result = parseClientConfigJson(json);
    expect(errorsOf(result), [('client.mode', IssueCode.enumValue)]);
  });

  test('ValidatedClientConfig.validate applies the same rules to typed '
      'configurations', () {
    final config = validatedFixture(_event).config;
    expect(
      ValidatedClientConfig.validate(config),
      isA<ConfigParseSuccess<ValidatedClientConfig>>(),
    );
    final invalid = config.copyWith(
      client: config.client.copyWith(eventId: null),
    );
    expect(errorsOf(ValidatedClientConfig.validate(invalid)), [
      ('client.eventId', IssueCode.required),
    ]);
    // Structural rules too: a typed config cannot bypass patterns.
    final badId = config.copyWith(
      client: config.client.copyWith(id: 'Not Valid'),
    );
    expect(errorsOf(ValidatedClientConfig.validate(badId)), [
      ('client.id', IssueCode.pattern),
    ]);
  });

  test('validation is deterministic', () {
    for (final c in ruleCases) {
      expect(
        parseClientConfigJson(c.build()).issues,
        parseClientConfigJson(c.build()).issues,
        reason: c.name,
      );
    }
  });
}
