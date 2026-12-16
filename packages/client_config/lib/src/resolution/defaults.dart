import 'package:client_config/src/models/branding.dart';
import 'package:client_config/src/models/build.dart';
import 'package:client_config/src/models/client.dart';
import 'package:client_config/src/models/features.dart';
import 'package:client_config/src/models/runtime.dart';
import 'package:client_config/src/models/runtime_config.dart';

/// Documented defaults of schema 1.0 (configuration spec §3, §5). This is
/// the only place defaults are defined; the app and the CLI never
/// reimplement them.
abstract final class Defaults {
  static const bool allowAnonymousBrowsing = false;
  static const TypeScale typeScale = TypeScale.standard;
  static const CornerRadius cornerRadius = CornerRadius.medium;

  static const bool sessionsShowTracks = true;
  static const bool sessionsPersonalSchedule = true;
  static const bool cmeShowTranscript = false;
  static const bool notificationsInbox = true;
  static const bool eventDirectoryShowPastEvents = true;

  /// Suffix of the default demo application and bundle IDs.
  static const String demoIdSuffix = '.demo';

  /// Suffix of the default demo display name.
  static const String demoDisplayNameSuffix = ' Demo';
  static const bool demoIconBadge = true;
}

/// Features with defaults applied: unlisted features are disabled, except
/// `eventDirectory` and `myEvents`, which default to enabled in
/// organization mode. Explicit values always win.
RuntimeFeatures resolveFeatures(Features? features, AppMode mode) {
  final organization = mode == AppMode.organization;
  RuntimeToggleFeature toggle(
    ToggleFeature? feature, {
    bool fallback = false,
  }) => RuntimeToggleFeature(enabled: feature?.enabled ?? fallback);

  return RuntimeFeatures(
    sessions: RuntimeSessionsFeature(
      enabled: features?.sessions?.enabled ?? false,
      options: RuntimeSessionsOptions(
        showTracks:
            features?.sessions?.options?.showTracks ??
            Defaults.sessionsShowTracks,
        personalSchedule:
            features?.sessions?.options?.personalSchedule ??
            Defaults.sessionsPersonalSchedule,
      ),
    ),
    speakers: toggle(features?.speakers),
    registration: toggle(features?.registration),
    community: toggle(features?.community),
    membership: toggle(features?.membership),
    cme: RuntimeCmeFeature(
      enabled: features?.cme?.enabled ?? false,
      options: RuntimeCmeOptions(
        showTranscript:
            features?.cme?.options?.showTranscript ??
            Defaults.cmeShowTranscript,
      ),
    ),
    certificates: toggle(features?.certificates),
    notifications: RuntimeNotificationsFeature(
      enabled: features?.notifications?.enabled ?? false,
      options: RuntimeNotificationsOptions(
        inbox:
            features?.notifications?.options?.inbox ??
            Defaults.notificationsInbox,
      ),
    ),
    eventDirectory: RuntimeEventDirectoryFeature(
      enabled: features?.eventDirectory?.enabled ?? organization,
      options: RuntimeEventDirectoryOptions(
        showPastEvents:
            features?.eventDirectory?.options?.showPastEvents ??
            Defaults.eventDirectoryShowPastEvents,
      ),
    ),
    myEvents: toggle(features?.myEvents, fallback: organization),
  );
}

/// Branding with defaults applied. Colors are copied as declared: missing
/// roles are derived by the design system, not here (D7).
RuntimeBranding resolveBranding(Branding branding) => RuntimeBranding(
  colors: branding.colors,
  logo: RuntimeLogo(
    primary: branding.logo.primary,
    onPrimary: branding.logo.onPrimary ?? branding.logo.primary,
  ),
  typography: RuntimeTypography(
    fontFamily: branding.typography?.fontFamily,
    fonts: [...?branding.typography?.fonts],
    scale: branding.typography?.scale ?? Defaults.typeScale,
  ),
  shape: RuntimeShape(
    cornerRadius: branding.shape?.cornerRadius ?? Defaults.cornerRadius,
  ),
);

RuntimeAuth resolveAuth(AuthSettings auth) => RuntimeAuth(
  realms: [...auth.realms],
  allowAnonymousBrowsing:
      auth.allowAnonymousBrowsing ?? Defaults.allowAnonymousBrowsing,
  realmLabels: auth.realmLabels,
);

RuntimeWorkflows resolveWorkflows(WorkflowSelections workflows) =>
    RuntimeWorkflows(
      dashboard: workflows.dashboard,
      registration: workflows.registration,
      eventDetails: workflows.eventDetails,
      custom: [...?workflows.custom],
    );

/// Demo-build Android application ID: explicit, else production + `.demo`.
String demoAndroidApplicationId(BuildConfig build) =>
    build.demo?.androidApplicationId ??
    '${build.android.applicationId}${Defaults.demoIdSuffix}';

/// Demo-build iOS bundle ID: explicit, else production + `.demo`.
String demoIosBundleId(BuildConfig build) =>
    build.demo?.iosBundleId ?? '${build.ios.bundleId}${Defaults.demoIdSuffix}';

/// Demo-build display name: explicit, else `client.displayName + " Demo"`.
String demoDisplayName(ClientInfo client, BuildConfig build) =>
    build.demo?.displayName ??
    '${client.displayName}${Defaults.demoDisplayNameSuffix}';

bool demoIconBadge(BuildConfig build) =>
    build.demo?.iconBadge ?? Defaults.demoIconBadge;

/// Native splash background: explicit, else the light primary color.
String splashBackgroundColor(BuildConfig build, Branding branding) =>
    build.splash?.backgroundColor ?? branding.colors.light.primary;
