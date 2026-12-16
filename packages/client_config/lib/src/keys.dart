/// Central key catalogs for schema 1.0.
library;

/// The 14 API modules documented in `docs/api/` (one document each).
///
/// These are the only valid keys of `dataSourceOverrides` and the units of
/// the mixed mock/API dependency groups (ADR-042). The key of each module is
/// its enum name.
enum ApiModule {
  bootstrap,
  authentication,
  profile,
  organizations,
  events,
  registration,
  sessions,
  speakers,
  community,
  membership,
  cme,
  certificates,
  notifications,
  files;

  /// The JSON key, for example `bootstrap`.
  String get key => name;
}

/// Optional feature keys of `runtime.features` (configuration spec §3.8).
///
/// Core features (authentication, profile, event details, legal) are always
/// on and cannot be listed.
enum FeatureKey {
  sessions,
  speakers,
  registration,
  community,
  membership,
  cme,
  certificates,
  notifications,
  eventDirectory,
  myEvents;

  /// The JSON key, for example `eventDirectory`.
  String get key => name;
}

/// Environment names (configuration spec §3.4).
enum EnvironmentName {
  demo,
  development,
  staging,
  production;

  /// The JSON key, for example `production`.
  String get key => name;
}

/// Navigation destinations of schema 1.0 (configuration spec §3.9), apart
/// from `workflow:<customWorkflowId>`, which is only valid for registered
/// custom workflows.
const List<String> fixedNavigationDestinations = [
  'home',
  'eventDirectory',
  'myEvents',
  'sessions',
  'speakers',
  'registration',
  'community',
  'membership',
  'cme',
  'certificates',
  'notifications',
  'profile',
];

/// Workflow IDs allowed per slot in schema 1.0 (configuration spec §3.10).
///
/// Interim catalog until the workflow registry exists (ADR-029); typed
/// workflow parameters and mode restrictions are validated later.
const Map<String, List<String>> workflowIdsBySlot = {
  'dashboard': ['dashboard.event_standard', 'dashboard.organization_standard'],
  'registration': ['registration.standard', 'registration.approval_required'],
  'eventDetails': ['eventDetails.standard'],
};

/// Approved custom workflows registered in the codebase. None exist yet, so
/// any `workflows.custom` entry or `workflow:` destination is invalid.
const List<String> registeredCustomWorkflowIds = [];

// ---------------------------------------------------------------------------
// Data source dependency groups (ADR-042, mobile_architecture.md §7.4)
// ---------------------------------------------------------------------------

/// The identity group: these modules must always share one data source
/// mode. If they are `mock`, every module must be `mock`, because a real API
/// can never accept mock tokens.
const List<ApiModule> identityModules = [
  ApiModule.bootstrap,
  ApiModule.authentication,
  ApiModule.profile,
];

/// Modules whose API accepts file IDs (`docs/api/profile.md`
/// `avatarFileId`, `registration.md` file answers, `community.md`
/// `imageFileIds`). When any of them uses the API, `files` must use the API
/// too, so mock file IDs never reach the API.
const List<ApiModule> fileIdConsumerModules = [
  ApiModule.profile,
  ApiModule.registration,
  ApiModule.community,
];

/// Groups whose modules should switch between mock and API together. A
/// split is allowed but reported as a warning.
const Map<String, List<ApiModule>> softDependencyGroups = {
  'context': [ApiModule.organizations, ApiModule.events],
  'program': [ApiModule.sessions, ApiModule.speakers],
  'participation': [
    ApiModule.registration,
    ApiModule.certificates,
    ApiModule.cme,
  ],
};

// ---------------------------------------------------------------------------
// Feature, navigation and workflow relationships (configuration spec §3.8–10)
// ---------------------------------------------------------------------------

/// The feature each navigation destination requires. `home` and `profile`
/// are always available and are not listed.
const Map<String, FeatureKey> featureForDestination = {
  'eventDirectory': FeatureKey.eventDirectory,
  'myEvents': FeatureKey.myEvents,
  'sessions': FeatureKey.sessions,
  'speakers': FeatureKey.speakers,
  'registration': FeatureKey.registration,
  'community': FeatureKey.community,
  'membership': FeatureKey.membership,
  'cme': FeatureKey.cme,
  'certificates': FeatureKey.certificates,
  'notifications': FeatureKey.notifications,
};

/// Features that may only be enabled in organization mode.
///
/// `membership` is listed in the specification as "organization (event:
/// Q-06)"; it is deliberately not restricted here while Q-06 is open.
const List<FeatureKey> organizationOnlyFeatures = [
  FeatureKey.eventDirectory,
  FeatureKey.myEvents,
];

/// Destinations that are invalid in event mode (configuration spec §3.9).
const List<String> organizationOnlyDestinations = [
  'eventDirectory',
  'myEvents',
];

/// Interim mode restriction of workflow IDs (configuration spec §3.10)
/// until the workflow registry declares allowed modes (ADR-029). IDs not
/// listed are allowed in both modes. Values are `client.mode` keys.
const Map<String, String> workflowRequiredMode = {
  'dashboard.event_standard': 'event',
  'dashboard.organization_standard': 'organization',
};

/// Workflow slots that require a feature: the slot must be present when the
/// feature is enabled and must be absent when it is disabled.
const Map<String, FeatureKey> featureForWorkflowSlot = {
  'registration': FeatureKey.registration,
};
