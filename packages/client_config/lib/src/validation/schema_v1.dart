import 'package:client_config/src/keys.dart';
import 'package:client_config/src/validation/schema_node.dart';

/// Structural description of `client.json`, schema version 1.0
/// (docs/configuration_specification.md §3).
///
/// Structural rules only: types, required and unknown properties, enums,
/// patterns, lengths and ranges. Rules that relate several fields (for
/// example `eventId` depending on `mode`, navigation limits depending on
/// `style`, mixed mock/API rules) are not structural and are validated in
/// Dart only.
abstract final class SchemaV1 {
  static const String version = '1.0';

  // -------------------------------------------------------------------------
  // Patterns (anchored; ECMAScript- and Dart-unicode-compatible)
  // -------------------------------------------------------------------------

  static const String clientIdPattern = r'^[a-z][a-z0-9-]{2,48}[a-z0-9]$';

  /// ULID in canonical upper-case Crockford base32; the first character is
  /// at most 7 so the 48-bit timestamp does not overflow.
  static const String ulidPattern = r'^[0-7][0-9A-HJKMNP-TV-Z]{25}$';

  /// Android rules (≥ 2 segments, each `[a-zA-Z][a-zA-Z0-9_]*`) and not the
  /// `com.example` placeholder namespace.
  static const String androidApplicationIdPattern =
      r'^(?!com\.example(?:\.|$))[a-zA-Z][a-zA-Z0-9_]*(?:\.[a-zA-Z][a-zA-Z0-9_]*)+$';

  /// iOS rules: reverse-DNS of `[A-Za-z0-9-]` segments.
  static const String iosBundleIdPattern =
      r'^[A-Za-z0-9-]+(?:\.[A-Za-z0-9-]+)+$';

  /// Recommended cross-platform identifier rule (warning only, Dart-only).
  static const String recommendedIdentifierPattern =
      r'^[a-z][a-z0-9]*(?:\.[a-z][a-z0-9]*)+$';

  static const String semanticVersionPattern =
      r'^(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)\.(?:0|[1-9][0-9]*)$';

  static const String colorPattern = r'^#(?:[0-9A-Fa-f]{6}|[0-9A-Fa-f]{8})$';

  /// A relative path below the client's `assets/` directory: no empty, `.`
  /// or `..` segments, no backslashes, no colons (drive letters, schemes),
  /// no trailing slash.
  static const String assetPattern =
      r'^(?!.*//)assets/(?!(?:.*/)?\.\.?(?:/|$))[^\\:]*[^\\:/]$';

  /// An https URL without user information.
  static const String httpsUrlPattern =
      r'^https://[A-Za-z0-9.-]+(?::[0-9]{1,5})?(?:[/?#][^\s]*)?$';

  /// An https base URL: no user information, no path beyond `/`, no query
  /// and no fragment (the app appends `/v1`).
  static const String apiBaseUrlPattern =
      r'^https://[A-Za-z0-9.-]+(?::[0-9]{1,5})?/?$';

  static const String emailPattern = r'^[^@\s]+@[^@\s]+\.[^@\s]+$';

  /// Simplified BCP 47 well-formedness: a 2–3 letter language followed by
  /// 1–8 character alphanumeric subtags. Whether the app ships translations
  /// for a locale is checked once localization exists (Q-16).
  static const String localePattern = r'^[A-Za-z]{2,3}(?:-[A-Za-z0-9]{1,8})*$';

  /// Icon keys are checked for syntax only until the design system defines
  /// the approved icon set.
  static const String iconKeyPattern = r'^[a-z][a-zA-Z0-9_]*$';

  // -------------------------------------------------------------------------
  // Reusable nodes
  // -------------------------------------------------------------------------

  static const StringNode _asset = StringNode(
    pattern: assetPattern,
    patternHint:
        'must be a relative path below assets/ without ".", ".." or empty '
        'segments, backslashes or colons',
  );

  static const StringNode _color = StringNode(
    pattern: colorPattern,
    patternHint: 'must be a color #RRGGBB or #AARRGGBB',
  );

  static const StringNode _ulid = StringNode(
    pattern: ulidPattern,
    patternHint: 'must be a ULID (26 upper-case Crockford base32 characters)',
  );

  static const StringNode _locale = StringNode(
    pattern: localePattern,
    patternHint: 'must be a BCP 47 language tag such as "en" or "en-GB"',
  );

  static const StringNode _httpsUrl = StringNode(
    pattern: httpsUrlPattern,
    patternHint: 'must be an https:// URL without user information',
    format: 'uri',
  );

  static const MapNode _localizedString = MapNode(
    keys: _locale,
    values: StringNode(minLength: 1),
    minProperties: 1,
    description: 'Locale → text.',
  );

  static const StringNode _dataSource = StringNode(values: ['mock', 'api']);

  static const ObjectNode _workflowSelection = ObjectNode(
    {
      'id': StringNode(),
      'params': FreeObjectNode(
        description: 'Workflow parameters (typed schemas follow ADR-029).',
      ),
    },
    required: {'id', 'params'},
  );

  static ObjectNode _workflowSlot(String slot) => ObjectNode(
    {
      'id': StringNode(values: workflowIdsBySlot[slot]),
      'params': _workflowSelection.properties['params']!,
    },
    required: const {'id', 'params'},
  );

  static const ObjectNode _colorRoles = ObjectNode(
    {
      'primary': _color,
      'onPrimary': _color,
      'secondary': _color,
      'onSecondary': _color,
      'surface': _color,
      'onSurface': _color,
      'background': _color,
      'error': _color,
      'onError': _color,
    },
    required: {'primary', 'onPrimary'},
  );

  static final ObjectNode _navigationItem = ObjectNode(
    {
      'destination': StringNode(
        values: [
          ...fixedNavigationDestinations,
          for (final id in registeredCustomWorkflowIds) 'workflow:$id',
        ],
      ),
      'label': _localizedString,
      'icon': const StringNode(
        pattern: iconKeyPattern,
        patternHint: 'must be an icon key such as "home" or "calendar"',
      ),
    },
    required: const {'destination', 'label', 'icon'},
  );

  static final ArrayNode _navigationItems = ArrayNode(
    _navigationItem,
    minItems: 1,
    maxItems: 12,
  );

  static ObjectNode _feature([Map<String, SchemaNode> options = const {}]) =>
      ObjectNode(
        {
          'enabled': const BooleanNode(),
          'options': ObjectNode(options),
        },
        required: const {'enabled'},
      );

  // -------------------------------------------------------------------------
  // Document
  // -------------------------------------------------------------------------

  /// The root node of `client.json`.
  static final ObjectNode document = ObjectNode(
    {
      r'$schema': const StringNode(
        description: 'Optional editor hint pointing at this JSON Schema.',
      ),
      'schemaVersion': const StringNode(values: [version]),
      'client': const ObjectNode(
        {
          'id': StringNode(
            pattern: clientIdPattern,
            patternHint:
                'must be 4–50 characters of a-z, 0-9 and "-", starting with '
                'a letter and not ending with "-"',
          ),
          'displayName': StringNode(minLength: 1, maxLength: 30),
          'mode': StringNode(values: ['event', 'organization']),
          'organizationId': _ulid,
          'eventId': _ulid,
        },
        required: {'id', 'displayName', 'mode', 'organizationId'},
      ),
      'build': const ObjectNode(
        {
          'android': ObjectNode(
            {
              'applicationId': StringNode(
                pattern: androidApplicationIdPattern,
                patternHint:
                    'must be an Android application ID with at least two '
                    'segments and must not use the com.example namespace',
              ),
            },
            required: {'applicationId'},
          ),
          'ios': ObjectNode(
            {
              'bundleId': StringNode(
                pattern: iosBundleIdPattern,
                patternHint: 'must be a reverse-DNS iOS bundle ID',
              ),
            },
            required: {'bundleId'},
          ),
          'version': ObjectNode(
            {
              'name': StringNode(
                pattern: semanticVersionPattern,
                patternHint: 'must be MAJOR.MINOR.PATCH',
              ),
              'buildNumber': IntegerNode(minimum: 1, maximum: 2100000000),
            },
            required: {'name', 'buildNumber'},
          ),
          'launcherIcon': ObjectNode(
            {
              'source': _asset,
              'android': ObjectNode({
                'adaptiveForeground': _asset,
                'adaptiveBackgroundColor': _color,
                'monochrome': _asset,
              }),
            },
            required: {'source'},
          ),
          'splash': ObjectNode({'backgroundColor': _color, 'image': _asset}),
          'demo': ObjectNode({
            'androidApplicationId': StringNode(
              pattern: androidApplicationIdPattern,
              patternHint:
                  'must be an Android application ID with at least two '
                  'segments and must not use the com.example namespace',
            ),
            'iosBundleId': StringNode(
              pattern: iosBundleIdPattern,
              patternHint: 'must be a reverse-DNS iOS bundle ID',
            ),
            'displayName': StringNode(minLength: 1, maxLength: 30),
            'iconBadge': BooleanNode(),
          }),
        },
        required: {'android', 'ios', 'version', 'launcherIcon'},
      ),
      'runtime': ObjectNode(
        {
          'environments': ObjectNode(
            {
              for (final environment in EnvironmentName.values)
                environment.key: ObjectNode(
                  {
                    'dataSource': _dataSource,
                    'apiBaseUrl': const StringNode(
                      pattern: apiBaseUrlPattern,
                      patternHint:
                          'must be an https:// origin without user '
                          'information, path, query or fragment',
                      format: 'uri',
                    ),
                    'dataSourceOverrides': MapNode(
                      keys: StringNode(
                        values: [for (final m in ApiModule.values) m.key],
                      ),
                      values: _dataSource,
                    ),
                  },
                  required: const {'dataSource'},
                ),
            },
            required: {EnvironmentName.demo.key},
          ),
          'branding': const ObjectNode(
            {
              'colors': ObjectNode(
                {'light': _colorRoles, 'dark': NullableNode(_colorRoles)},
                required: {'light'},
              ),
              'logo': ObjectNode(
                {'primary': _asset, 'onPrimary': _asset},
                required: {'primary'},
              ),
              'typography': ObjectNode({
                'fontFamily': StringNode(minLength: 1),
                'fonts': ArrayNode(
                  ObjectNode(
                    {
                      'asset': _asset,
                      'weight': IntegerNode(minimum: 100, maximum: 900),
                      'style': StringNode(values: ['normal', 'italic']),
                    },
                    required: {'asset', 'weight', 'style'},
                  ),
                  minItems: 1,
                ),
                'scale': StringNode(values: ['compact', 'default', 'large']),
              }),
              'shape': ObjectNode({
                'cornerRadius': StringNode(
                  values: ['none', 'small', 'medium', 'large'],
                ),
              }),
            },
            required: {'colors', 'logo'},
          ),
          'localization': const ObjectNode(
            {
              'defaultLocale': _locale,
              'supportedLocales': ArrayNode(
                _locale,
                minItems: 1,
                uniqueItems: true,
              ),
            },
            required: {'defaultLocale', 'supportedLocales'},
          ),
          'auth': const ObjectNode(
            {
              'realms': ArrayNode(
                StringNode(values: ['global', 'organization']),
                minItems: 1,
                uniqueItems: true,
              ),
              'allowAnonymousBrowsing': BooleanNode(),
              'realmLabels': ObjectNode({
                'global': _localizedString,
                'organization': _localizedString,
              }),
            },
            required: {'realms'},
          ),
          'features': ObjectNode({
            FeatureKey.sessions.key: _feature(const {
              'showTracks': BooleanNode(),
              'personalSchedule': BooleanNode(),
            }),
            FeatureKey.speakers.key: _feature(),
            FeatureKey.registration.key: _feature(),
            FeatureKey.community.key: _feature(),
            FeatureKey.membership.key: _feature(),
            FeatureKey.cme.key: _feature(const {
              'showTranscript': BooleanNode(),
            }),
            FeatureKey.certificates.key: _feature(),
            FeatureKey.notifications.key: _feature(const {
              'inbox': BooleanNode(),
            }),
            FeatureKey.eventDirectory.key: _feature(const {
              'showPastEvents': BooleanNode(),
            }),
            FeatureKey.myEvents.key: _feature(),
          }),
          'navigation': ObjectNode(
            {
              'style': const StringNode(values: ['bottomTabs', 'drawer']),
              'items': _navigationItems,
              'eventShell': ObjectNode(
                {
                  'style': const StringNode(values: ['bottomTabs', 'drawer']),
                  'items': _navigationItems,
                },
                required: const {'style', 'items'},
              ),
            },
            required: const {'style', 'items'},
          ),
          'workflows': ObjectNode(
            {
              'dashboard': _workflowSlot('dashboard'),
              'registration': _workflowSlot('registration'),
              'eventDetails': _workflowSlot('eventDetails'),
              'custom': ArrayNode(
                ObjectNode(
                  {
                    // While none are registered, maxItems: 0 is the gate and
                    // no (empty) enum is emitted.
                    'id': StringNode(
                      values: registeredCustomWorkflowIds.isEmpty
                          ? null
                          : registeredCustomWorkflowIds,
                    ),
                    'params': _workflowSelection.properties['params']!,
                  },
                  required: const {'id', 'params'},
                ),
                maxItems: registeredCustomWorkflowIds.length,
                maxItemsHint: registeredCustomWorkflowIds.isEmpty
                    ? 'No custom workflows are registered in the codebase yet.'
                    : null,
              ),
            },
            required: const {'dashboard', 'eventDetails'},
          ),
          'links': const ObjectNode(
            {
              'privacyPolicyUrl': _httpsUrl,
              'termsUrl': _httpsUrl,
              'supportEmail': StringNode(
                pattern: emailPattern,
                patternHint: 'must be an email address',
                format: 'email',
              ),
            },
            required: {'privacyPolicyUrl', 'termsUrl', 'supportEmail'},
          ),
        },
        required: const {
          'environments',
          'branding',
          'localization',
          'auth',
          'navigation',
          'workflows',
          'links',
        },
      ),
    },
    required: const {'schemaVersion', 'client', 'build', 'runtime'},
  );
}
