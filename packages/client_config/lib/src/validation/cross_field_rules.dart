import 'package:client_config/src/keys.dart';
import 'package:client_config/src/models/branding.dart';
import 'package:client_config/src/models/build.dart';
import 'package:client_config/src/models/client.dart';
import 'package:client_config/src/models/client_config.dart';
import 'package:client_config/src/models/navigation.dart';
import 'package:client_config/src/models/runtime.dart';
import 'package:client_config/src/models/runtime_config.dart';
import 'package:client_config/src/resolution/defaults.dart';
import 'package:client_config/src/validation/contrast.dart';
import 'package:client_config/src/validation/data_source_rules.dart';
import 'package:client_config/src/validation/issue.dart';

/// Maximum characters of a bottom-tab label (configuration spec §3.9).
const int maxTabLabelLength = 16;

/// Cross-field rules of a structurally valid `client.json` (configuration
/// spec §3; Phase 1 step 3B). Returns every issue; never changes [config].
List<ConfigIssue> checkClientConfigRules(ClientConfig config) {
  final issues = <ConfigIssue>[];
  final client = config.client;
  final runtime = config.runtime;
  final features = resolveFeatures(runtime.features, client.mode);

  _checkClient(client, issues);
  _checkBuild(client, config.build, issues);

  final environments = runtime.environments;
  for (final (name, environment) in [
    (EnvironmentName.demo, environments.demo),
    (EnvironmentName.development, environments.development),
    (EnvironmentName.staging, environments.staging),
    (EnvironmentName.production, environments.production),
  ]) {
    if (environment == null) continue;
    checkDataSourcePolicy(
      environment: name,
      dataSource: environment.dataSource,
      overrides: environment.dataSourceOverrides,
      overridesDeclared: environment.dataSourceOverrides != null,
      hasBaseUrl: environment.apiBaseUrl != null,
      path: 'runtime.environments.${name.key}',
      baseUrlKey: 'apiBaseUrl',
      unusedBaseUrlIsError: false,
      issues: issues,
    );
  }

  _checkColors(runtime.branding.colors, 'runtime.branding.colors', issues);
  _checkTypography(
    fontFamily: runtime.branding.typography?.fontFamily,
    fonts: runtime.branding.typography?.fonts ?? const [],
    path: 'runtime.branding.typography',
    issues: issues,
  );
  _checkLocalization(
    runtime.localization,
    _localizedStrings(runtime.navigation, runtime.auth.realmLabels),
    issues,
  );
  _checkRealmLabels(runtime.auth.realms, runtime.auth.realmLabels, issues);
  _checkFeatureModes(
    client.mode,
    features,
    showTranscriptDeclared:
        runtime.features?.cme?.options?.showTranscript != null,
    issues: issues,
  );
  _checkNavigation(runtime.navigation, client.mode, features, issues);
  _checkWorkflows(
    client.mode,
    features,
    [
      ('dashboard', runtime.workflows.dashboard),
      ('registration', runtime.workflows.registration),
      ('eventDetails', runtime.workflows.eventDetails),
    ],
    issues,
  );
  return issues;
}

/// Semantic rules of a structurally valid resolved runtime configuration.
/// The same rules as for `client.json` where they apply, with the stricter
/// resolved-form variants (an unused base URL is an error).
List<ConfigIssue> checkRuntimeConfigRules(RuntimeConfig config) {
  final issues = <ConfigIssue>[];
  final client = config.client;
  final runtime = config.runtime;
  final api = runtime.api;

  _checkClient(client, issues);
  checkDataSourcePolicy(
    environment: config.environment,
    dataSource: api.dataSource,
    overrides: api.dataSourceOverrides,
    overridesDeclared: api.dataSourceOverrides.isNotEmpty,
    hasBaseUrl: api.baseUrl != null,
    path: 'runtime.api',
    baseUrlKey: 'baseUrl',
    unusedBaseUrlIsError: true,
    issues: issues,
  );
  _checkColors(runtime.branding.colors, 'runtime.branding.colors', issues);
  _checkTypography(
    fontFamily: runtime.branding.typography.fontFamily,
    fonts: runtime.branding.typography.fonts,
    path: 'runtime.branding.typography',
    issues: issues,
  );
  _checkLocalization(
    runtime.localization,
    _localizedStrings(runtime.navigation, runtime.auth.realmLabels),
    issues,
  );
  _checkRealmLabels(runtime.auth.realms, runtime.auth.realmLabels, issues);
  _checkFeatureModes(
    client.mode,
    runtime.features,
    showTranscriptDeclared: runtime.features.cme.options.showTranscript,
    issues: issues,
  );
  _checkNavigation(runtime.navigation, client.mode, runtime.features, issues);
  _checkWorkflows(
    client.mode,
    runtime.features,
    [
      ('dashboard', runtime.workflows.dashboard),
      ('registration', runtime.workflows.registration),
      ('eventDetails', runtime.workflows.eventDetails),
    ],
    issues,
  );
  return issues;
}

// ---------------------------------------------------------------------------
// client and build
// ---------------------------------------------------------------------------

void _checkClient(ClientInfo client, List<ConfigIssue> issues) {
  switch (client.mode) {
    case AppMode.event when client.eventId == null:
      issues.add(
        const ConfigIssue.error(
          path: 'client.eventId',
          code: IssueCode.required,
          message: 'eventId is required in event mode.',
        ),
      );
    case AppMode.organization when client.eventId != null:
      issues.add(
        const ConfigIssue.error(
          path: 'client.eventId',
          code: IssueCode.notAllowed,
          message:
              'eventId must be absent in organization mode; the app is not '
              'bound to one event.',
        ),
      );
    case AppMode.event || AppMode.organization:
      break;
  }
}

void _checkBuild(
  ClientInfo client,
  BuildConfig build,
  List<ConfigIssue> issues,
) {
  final androidIcon = build.launcherIcon.android;
  if (androidIcon?.adaptiveForeground != null &&
      androidIcon?.adaptiveBackgroundColor == null) {
    issues.add(
      const ConfigIssue.error(
        path: 'build.launcherIcon.android.adaptiveBackgroundColor',
        code: IssueCode.required,
        message: 'adaptiveBackgroundColor is required with adaptiveForeground.',
      ),
    );
  }

  // Demo identity (ADR-039): defaults applied, then compared.
  final demoAndroid = demoAndroidApplicationId(build);
  if (demoAndroid == build.android.applicationId) {
    issues.add(
      const ConfigIssue.error(
        path: 'build.demo.androidApplicationId',
        code: IssueCode.demoIdentity,
        message:
            'The demo application ID must differ from the production ID, so '
            'a demo build can never replace the production app.',
      ),
    );
  }
  final demoIos = demoIosBundleId(build);
  if (demoIos == build.ios.bundleId) {
    issues.add(
      const ConfigIssue.error(
        path: 'build.demo.iosBundleId',
        code: IssueCode.demoIdentity,
        message:
            'The demo bundle ID must differ from the production ID, so a '
            'demo build can never replace the production app.',
      ),
    );
  }
  final demoName = demoDisplayName(client, build);
  if (build.demo?.displayName == null && demoName.runes.length > 30) {
    issues.add(
      ConfigIssue.error(
        path: 'build.demo.displayName',
        code: IssueCode.maxLength,
        message:
            'The default demo display name "$demoName" is longer than 30 '
            'characters; set build.demo.displayName explicitly.',
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// branding
// ---------------------------------------------------------------------------

void _checkColors(BrandColors colors, String path, List<ConfigIssue> issues) {
  checkContrast(colors.light, '$path.light', issues);
  if (colors.dark case final dark?) {
    checkContrast(dark, '$path.dark', issues);
  }
}

void _checkTypography({
  required String? fontFamily,
  required List<BrandFont> fonts,
  required String path,
  required List<ConfigIssue> issues,
}) {
  if (fontFamily != null && fonts.isEmpty) {
    issues.add(
      ConfigIssue.error(
        path: '$path.fonts',
        code: IssueCode.required,
        message: 'fonts are required when fontFamily is set.',
      ),
    );
  }
  if (fontFamily == null && fonts.isNotEmpty) {
    issues.add(
      ConfigIssue.error(
        path: '$path.fontFamily',
        code: IssueCode.required,
        message: 'fontFamily is required when fonts are listed.',
      ),
    );
  }
  if (fonts.isNotEmpty && !fonts.any((font) => font.weight == 400)) {
    issues.add(
      ConfigIssue.error(
        path: '$path.fonts',
        code: IssueCode.missingRegularWeight,
        message: 'At least one font with weight 400 is required.',
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// localization and auth
// ---------------------------------------------------------------------------

/// Every localizedString with its path, in document order.
List<(String, Map<String, String>)> _localizedStrings(
  NavigationConfig navigation,
  RealmLabels? realmLabels,
) => [
  for (final (i, item) in navigation.items.indexed)
    ('runtime.navigation.items[$i].label', item.label),
  if (navigation.eventShell case final shell?)
    for (final (i, item) in shell.items.indexed)
      ('runtime.navigation.eventShell.items[$i].label', item.label),
  if (realmLabels?.global case final global?)
    ('runtime.auth.realmLabels.global', global),
  if (realmLabels?.organization case final organization?)
    ('runtime.auth.realmLabels.organization', organization),
];

void _checkLocalization(
  LocalizationConfig localization,
  List<(String, Map<String, String>)> localizedStrings,
  List<ConfigIssue> issues,
) {
  final defaultLocale = localization.defaultLocale;
  if (!localization.supportedLocales.contains(defaultLocale)) {
    issues.add(
      ConfigIssue.error(
        path: 'runtime.localization.defaultLocale',
        code: IssueCode.localeNotSupported,
        message:
            'defaultLocale "$defaultLocale" must be one of supportedLocales.',
      ),
    );
  }
  for (final (path, value) in localizedStrings) {
    if (!value.containsKey(defaultLocale)) {
      issues.add(
        ConfigIssue.error(
          path: path,
          code: IssueCode.missingDefaultLocale,
          message: 'Missing text for the default locale "$defaultLocale".',
        ),
      );
    }
  }
}

void _checkRealmLabels(
  List<Realm> realms,
  RealmLabels? labels,
  List<ConfigIssue> issues,
) {
  if (labels == null) return;
  final both =
      realms.contains(Realm.global) && realms.contains(Realm.organization);
  for (final (realm, label) in [
    (Realm.global, labels.global),
    (Realm.organization, labels.organization),
  ]) {
    if (label == null) continue;
    if (!both) {
      issues.add(
        ConfigIssue.warning(
          path: 'runtime.auth.realmLabels.${realm.name}',
          code: IssueCode.unused,
          message:
              'Realm labels are shown only when both realms are accepted; '
              'this label is unused.',
        ),
      );
    }
  }
}

// ---------------------------------------------------------------------------
// features, navigation, workflows
// ---------------------------------------------------------------------------

void _checkFeatureModes(
  AppMode mode,
  RuntimeFeatures features, {
  required bool showTranscriptDeclared,
  required List<ConfigIssue> issues,
}) {
  if (mode != AppMode.event) return;
  for (final key in organizationOnlyFeatures) {
    if (features.isEnabled(key)) {
      issues.add(
        ConfigIssue.error(
          path: 'runtime.features.${key.key}.enabled',
          code: IssueCode.notAllowed,
          message: '${key.key} is available in organization mode only.',
        ),
      );
    }
  }
  if (showTranscriptDeclared) {
    issues.add(
      const ConfigIssue.error(
        path: 'runtime.features.cme.options.showTranscript',
        code: IssueCode.notAllowed,
        message: 'showTranscript applies to organization mode only.',
      ),
    );
  }
}

void _checkNavigation(
  NavigationConfig navigation,
  AppMode mode,
  RuntimeFeatures features,
  List<ConfigIssue> issues,
) {
  const path = 'runtime.navigation';
  _checkShell(
    navigation.style,
    navigation.items,
    path,
    mode,
    features,
    issues,
  );
  if (navigation.eventShell case final shell?) {
    if (mode == AppMode.event) {
      issues.add(
        const ConfigIssue.error(
          path: '$path.eventShell',
          code: IssueCode.notAllowed,
          message:
              'eventShell is used inside events of an organization app; it is '
              'not allowed in event mode.',
        ),
      );
    } else {
      _checkShell(
        shell.style,
        shell.items,
        '$path.eventShell',
        mode,
        features,
        issues,
      );
    }
  }
}

void _checkShell(
  NavigationStyle style,
  List<NavigationItemConfig> items,
  String path,
  AppMode mode,
  RuntimeFeatures features,
  List<ConfigIssue> issues,
) {
  if (style == NavigationStyle.bottomTabs &&
      (items.length < 2 || items.length > 5)) {
    issues.add(
      ConfigIssue.error(
        path: '$path.items',
        code: IssueCode.itemCount,
        message:
            'bottomTabs needs 2–5 items; found ${items.length}. Use the '
            'drawer style for more.',
      ),
    );
  }
  final seen = <String>{};
  for (final (i, item) in items.indexed) {
    final itemPath = '$path.items[$i]';
    final destination = item.destination;
    if (!seen.add(destination)) {
      issues.add(
        ConfigIssue.error(
          path: '$itemPath.destination',
          code: IssueCode.duplicateDestination,
          message: 'Destination "$destination" is listed more than once.',
        ),
      );
    }
    if (mode == AppMode.event &&
        organizationOnlyDestinations.contains(destination)) {
      issues.add(
        ConfigIssue.error(
          path: '$itemPath.destination',
          code: IssueCode.notAllowed,
          message: '"$destination" is available in organization mode only.',
        ),
      );
    } else if (featureForDestination[destination] case final feature?
        when !features.isEnabled(feature)) {
      issues.add(
        ConfigIssue.error(
          path: '$itemPath.destination',
          code: IssueCode.featureDisabled,
          message:
              'Destination "$destination" requires the "${feature.key}" '
              'feature, which is disabled.',
        ),
      );
    }
    if (style == NavigationStyle.bottomTabs) {
      for (final MapEntry(key: locale, value: text) in item.label.entries) {
        if (text.runes.length > maxTabLabelLength) {
          issues.add(
            ConfigIssue.error(
              path: JsonPath.property('$itemPath.label', locale),
              code: IssueCode.labelTooLong,
              message:
                  'Tab labels are limited to $maxTabLabelLength characters; '
                  '"$text" has ${text.runes.length}.',
            ),
          );
        }
      }
    }
  }
}

void _checkWorkflows(
  AppMode mode,
  RuntimeFeatures features,
  List<(String, WorkflowSelection?)> slots,
  List<ConfigIssue> issues,
) {
  const path = 'runtime.workflows';
  for (final (slot, selection) in slots) {
    final feature = featureForWorkflowSlot[slot];
    if (feature != null) {
      final enabled = features.isEnabled(feature);
      if (enabled && selection == null) {
        issues.add(
          ConfigIssue.error(
            path: '$path.$slot',
            code: IssueCode.required,
            message:
                'The $slot workflow is required because the "${feature.key}" '
                'feature is enabled.',
          ),
        );
      } else if (!enabled && selection != null) {
        issues.add(
          ConfigIssue.error(
            path: '$path.$slot',
            code: IssueCode.featureDisabled,
            message:
                'The $slot workflow requires the "${feature.key}" feature, '
                'which is disabled.',
          ),
        );
      }
    }
    if (selection == null) continue;
    final requiredMode = workflowRequiredMode[selection.id];
    if (requiredMode != null && requiredMode != mode.name) {
      issues.add(
        ConfigIssue.error(
          path: '$path.$slot.id',
          code: IssueCode.workflowMode,
          message:
              'Workflow "${selection.id}" is for $requiredMode mode; this '
              'client is in ${mode.name} mode.',
        ),
      );
    }
  }
}
