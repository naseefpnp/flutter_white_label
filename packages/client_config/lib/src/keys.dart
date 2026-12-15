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
