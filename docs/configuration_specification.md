# Client Configuration Specification

Status: **Draft for review** · Owner topic: JSON contract, feature keys, workflow IDs, navigation destinations, validation

Schema version described: **1.0**

## 1. Principles

1. One JSON file per client application: `clients/<client-id>/client.json`.
2. JSON is **data only**. It selects approved implementations by ID and sets typed parameters. It never contains code, expressions, scripts, URLs to downloadable code, or secrets.
3. The file has two clearly separated sections:
   - `build` — consumed **only by the CLI** at build time (native IDs, version, icon). Not shipped inside the app.
   - `runtime` — validated by the CLI and **bundled into the app** as `assets/generated/runtime_config.json`.
4. Parsing and validation live in `packages/client_config` and are shared by the CLI and the app. A JSON Schema file per schema version (`schemas/client-config/1.0.json`) documents the contract and supports editor validation; the Dart validator is authoritative for cross-field rules.
5. API-provided settings (client application status, accepted realms, entitlements from bootstrap) are authoritative for enforcement once a backend exists. JSON controls presentation. In mock mode the mock bootstrap mirrors the JSON.

### 1.1 Forbidden content

The validator rejects (and code review checks for):

- keys named or resembling `password`, `secret`, `apiKey`, `privateKey`, `token`, `keystore`, `p12`, `signing` anywhere in the file;
- values that look like private keys or long random credentials (heuristic warning);
- `http://` URLs (only `https://` allowed);
- asset paths outside the client directory (`..`, absolute paths, symlinks).

Signing credentials and store credentials are handled in [build_generation_specification.md](build_generation_specification.md#8-signing-and-credentials).

## 2. Complete example

```json
{
  "schemaVersion": "1.0",
  "client": {
    "id": "acme-summit-2027",
    "displayName": "Acme Summit 2027",
    "mode": "event",
    "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN",
    "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM"
  },
  "build": {
    "android": { "applicationId": "com.acme.summit2027" },
    "ios": { "bundleId": "com.acme.summit2027" },
    "version": { "name": "1.2.0", "buildNumber": 12 },
    "launcherIcon": {
      "source": "assets/launcher/icon_1024.png",
      "android": {
        "adaptiveForeground": "assets/launcher/adaptive_foreground_432.png",
        "adaptiveBackgroundColor": "#0B3D91",
        "monochrome": "assets/launcher/monochrome_432.png"
      }
    },
    "splash": { "backgroundColor": "#0B3D91", "image": "assets/branding/splash_logo.png" }
  },
  "runtime": {
    "environments": {
      "demo": { "dataSource": "mock" },
      "development": { "dataSource": "api", "apiBaseUrl": "https://api.dev.example-platform.com", "dataSourceOverrides": { "community": "mock", "cme": "mock" } },
      "staging": { "dataSource": "api", "apiBaseUrl": "https://api.staging.example-platform.com" },
      "production": { "dataSource": "api", "apiBaseUrl": "https://api.example-platform.com" }
    },
    "branding": {
      "colors": {
        "light": {
          "primary": "#0B3D91", "onPrimary": "#FFFFFF",
          "secondary": "#F2A900", "onSecondary": "#1A1A1A",
          "surface": "#FFFFFF", "onSurface": "#1A1A1A",
          "background": "#F6F7F9", "error": "#B3261E", "onError": "#FFFFFF"
        },
        "dark": null
      },
      "logo": {
        "primary": "assets/branding/logo.png",
        "onPrimary": "assets/branding/logo_on_primary.png"
      },
      "typography": {
        "fontFamily": "AcmeSans",
        "fonts": [
          { "asset": "assets/fonts/AcmeSans-Regular.ttf", "weight": 400, "style": "normal" },
          { "asset": "assets/fonts/AcmeSans-SemiBold.ttf", "weight": 600, "style": "normal" }
        ],
        "scale": "default"
      },
      "shape": { "cornerRadius": "medium" }
    },
    "localization": { "defaultLocale": "en", "supportedLocales": ["en"] },
    "auth": {
      "realms": ["global"],
      "allowAnonymousBrowsing": true
    },
    "features": {
      "sessions": { "enabled": true, "options": { "showTracks": true, "personalSchedule": true } },
      "speakers": { "enabled": true },
      "registration": { "enabled": true },
      "community": { "enabled": false },
      "cme": { "enabled": false },
      "certificates": { "enabled": true },
      "notifications": { "enabled": true }
    },
    "navigation": {
      "style": "bottomTabs",
      "items": [
        { "destination": "home", "label": { "en": "Home" }, "icon": "home" },
        { "destination": "sessions", "label": { "en": "Agenda" }, "icon": "calendar" },
        { "destination": "speakers", "label": { "en": "Speakers" }, "icon": "people" },
        { "destination": "profile", "label": { "en": "Me" }, "icon": "person" }
      ]
    },
    "workflows": {
      "dashboard": { "id": "dashboard.event_standard", "params": { "showCountdown": true, "sections": ["hero", "announcements", "nextSessions", "quickLinks"] } },
      "registration": { "id": "registration.standard", "params": {} },
      "eventDetails": { "id": "eventDetails.standard", "params": {} },
      "custom": []
    },
    "links": {
      "privacyPolicyUrl": "https://example-platform.com/legal/privacy",
      "termsUrl": "https://example-platform.com/legal/terms",
      "supportEmail": "support@example-platform.com"
    }
  }
}
```

## 3. Property reference

Types: `string`, `integer`, `boolean`, `color` (string `#RRGGBB` or `#AARRGGBB`), `asset` (relative path inside the client directory), `ulid` (26-char Crockford base32), `localizedString` (object locale → string).

### 3.1 Root

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `schemaVersion` | string `MAJOR.MINOR` | ✓ | Must be a version supported by the CLI and the app |
| `client` | object | ✓ | |
| `build` | object | ✓ | CLI-only |
| `runtime` | object | ✓ | Bundled |

### 3.2 `client`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `id` | string | ✓ | `^[a-z][a-z0-9-]{2,48}[a-z0-9]$`; equals directory name; must equal the client application key registered in the future backend (sent as `X-Client-App`); immutable once published |
| `displayName` | string | ✓ | 1–30 characters (home screen label limit; longer names are truncated by launchers). Used for Android `android:label` and iOS `CFBundleDisplayName` |
| `mode` | enum | ✓ | `event` or `organization` |
| `organizationId` | ulid | ✓ | The owning organization. **A client application is not an organization** (Q-01 resolved): one organization may own several client applications (an organization app and any number of event apps), each with its own `client.id`, store identity and configuration directory |
| `eventId` | ulid | event mode: ✓; organization mode: must be absent | |

`client` is included in the bundled runtime config (the app needs mode and IDs) and is also read by the CLI.

### 3.3 `build` (CLI-only, never bundled)

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `android.applicationId` | string | ✓ | Android rules: ≥2 segments, each `[a-zA-Z][a-zA-Z0-9_]*`. **Recommended** platform rule: lowercase `^[a-z][a-z0-9]*(\.[a-z][a-z0-9]*)+$`, which is valid on both platforms. Must not start with `com.example` |
| `ios.bundleId` | string | ✓ | iOS rules: `[A-Za-z0-9.-]`, reverse-DNS. Same recommended rule. May differ from Android ID |
| `version.name` | string | ✓ | Semantic version `MAJOR.MINOR.PATCH` |
| `version.buildNumber` | integer | ✓ | 1 – 2,100,000,000 (Android `versionCode` limit). Must increase for each store upload; the CLI can override with `--build-number` (recorded in metadata) |
| `launcherIcon.source` | asset | ✓ | PNG, exactly 1024×1024, sRGB, **no alpha channel** (App Store requirement) |
| `launcherIcon.android.adaptiveForeground` | asset | recommended | PNG 432×432 with transparent background; content within the central 66% safe zone |
| `launcherIcon.android.adaptiveBackgroundColor` | color | with foreground | |
| `launcherIcon.android.monochrome` | asset | optional | Android 13+ themed icon |
| `splash.backgroundColor` | color | optional | Default: `branding.colors.light.primary` |
| `splash.image` | asset | optional | PNG; the platform splash rules apply |
| `demo.androidApplicationId` | string | optional | Demo-build application ID. Default: `android.applicationId` + `.demo`. Must differ from the production ID |
| `demo.iosBundleId` | string | optional | Demo-build bundle ID. Default: `ios.bundleId` + `.demo`. Must differ from the production ID |
| `demo.displayName` | string | optional | Default: `displayName` + ` Demo`; must be ≤ 30 characters, otherwise set explicitly (validation error) |
| `demo.iconBadge` | boolean | optional | Default `true`: generated demo launcher icons carry a "DEMO" corner band so demo installs are visually distinct |

Native capabilities (push entitlements, associated domains for deep links) depend on Q-10 and Q-11 and will be added in a later schema minor version.

### 3.4 `runtime.environments`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `<envName>` | object | `demo` ✓ (until a backend exists); `production` ✓ before a store release | Environment names: `demo`, `development`, `staging`, `production` |
| `<envName>.dataSource` | enum `mock` \| `api` | ✓ | Default data source for all modules ([mobile_architecture.md §7](mobile_architecture.md#7-centralized-data-source-selection-and-production-isolation)) |
| `<envName>.apiBaseUrl` | string | when `dataSource` is `api` or any override is `api` | `https://` only; no path beyond `/` (the app appends `/v1`); no credentials or query string |
| `<envName>.dataSourceOverrides` | object (feature key or `authentication`/`profile`/`bootstrap`/`files` → `mock`\|`api`) | optional | **Not allowed in `production`**. Supports incremental backend integration |

Rules:

- `production` must use `dataSource: api` and no overrides.
- `demo` must use `dataSource: mock` (client previews and demonstrations without a backend).
- The CLI bundles **only the selected environment** as `runtime.api = { dataSource, baseUrl, dataSourceOverrides }`, so a build never contains other environments' URLs.
- The environment determines the build variant: any `mock` module → mock variant (`lib/main_mock.dart`); all `api` → production variant (`lib/main.dart`, which cannot contain mock code). See [mobile_architecture.md §7.1–7.2](mobile_architecture.md#71-build-variants-and-entrypoints-accepted-adr-041).
- Mixed configurations must satisfy the dependency-group rules in [mobile_architecture.md §7.4](mobile_architecture.md#74-mixed-mockapi-configurations-proposed-adr-042): identity group (`bootstrap`, `authentication`, `profile`) uses one mode; if identity is `mock`, all modules are `mock`; `files` is `api` whenever an `api` module accepts file IDs. Violations are errors; split context, program or participation groups are warnings.

### 3.5 `runtime.branding`

| Property | Type | Required | Rules / default |
|---------|------|----------|----------------|
| `colors.light.*` | color | `primary`, `onPrimary` ✓ | Missing roles are derived from `primary` with Material color-scheme generation |
| `colors.dark` | object or null | optional | null → app is light-only (Q-40: dark mode required?) |
| `logo.primary` | asset | ✓ | PNG (≥ 3× resolution, transparent) or SVG if SVG rendering is approved (ADR-027) |
| `logo.onPrimary` | asset | optional | For use on primary-colored surfaces; default `logo.primary` |
| `typography.fontFamily` | string | optional | Default: platform font (Roboto / SF Pro) |
| `typography.fonts[]` | array | with `fontFamily` | Each `{asset (TTF/OTF), weight 100–900, style normal/italic}`; at least weight 400. License confirmation required (Q-41) |
| `typography.scale` | enum | optional | `compact`, `default`, `large`; default `default` |
| `shape.cornerRadius` | enum | optional | `none`, `small`, `medium`, `large`; default `medium` |

Validation: contrast ratio of each `on*`/base pair must be ≥ 4.5:1 (error) and `primary` vs `background` ≥ 3:1 for non-text UI (warning).

### 3.6 `runtime.localization`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `defaultLocale` | string (BCP 47) | ✓ | Must be in `supportedLocales` |
| `supportedLocales` | string[] | ✓ | Each must be a locale the app ships translations for |

All `localizedString` values must include `defaultLocale`.

### 3.7 `runtime.auth`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `realms` | enum[] | ✓ | Non-empty subset of `global`, `organization`. Presentation only; the API (bootstrap) is authoritative. In mock mode these realms are offered |
| `allowAnonymousBrowsing` | boolean | optional | Default `false`. Server visibility rules still apply (Q-23) |
| `realmLabels` | object `{ global?: localizedString, organization?: localizedString }` | optional | Labels for the realm choice when both realms are accepted (Q-51). Default: generic platform strings |

### 3.8 `runtime.features`

Feature keys (schema 1.0):

| Key | Allowed modes | Default | Options (typed) |
|-----|---------------|---------|-----------------|
| `sessions` | both | disabled | `showTracks: bool = true`, `personalSchedule: bool = true` |
| `speakers` | both | disabled | — |
| `registration` | both | disabled | — |
| `community` | both | disabled | pending Q-09 |
| `membership` | organization (event: Q-06) | disabled | pending Q-12 |
| `cme` | both | disabled | `showTranscript: bool` (organization mode only) |
| `certificates` | both | disabled | — |
| `notifications` | both | disabled | `inbox: bool = true` |
| `eventDirectory` | organization | enabled in organization mode | `showPastEvents: bool = true` |
| `myEvents` | organization | enabled in organization mode | — |

Core features (`authentication`, `profile`, `events` details, `legal`) cannot be listed here; they are always on. (The internal key for the agenda feature is `sessions` — confirmed, ADR-040. The user-visible label is set in `navigation.items[].label` and may remain "Agenda".) Unknown feature keys are an **error**. Options not listed in the feature's options schema are an **error**.

### 3.9 `runtime.navigation`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `style` | enum | ✓ | `bottomTabs` or `drawer` |
| `items[]` | array | ✓ | 2–5 items for `bottomTabs`; 1–12 for `drawer` |
| `items[].destination` | enum | ✓ | From the destination list below. Unique |
| `items[].label` | localizedString | ✓ | ≤ 16 characters for tabs |
| `items[].icon` | enum | ✓ | From the approved icon set (named keys mapped to icons in the design system) |
| `eventShell` | object | organization mode only, optional | Same shape as top-level navigation; used inside `/events/:eventId` |

Destinations (schema 1.0): `home`, `eventDirectory`, `myEvents`, `sessions`, `speakers`, `registration`, `community`, `membership`, `cme`, `certificates`, `notifications`, `profile`, and `workflow:<customWorkflowId>`.

Rules:

- A destination whose feature is disabled is an **error**.
- `profile` must be reachable (as an item or from the home app bar, per dashboard workflow).
- Event mode: `eventDirectory` and `myEvents` are errors.
- At runtime, items whose feature is not entitled by the server are hidden; if fewer than 2 tab items remain, the shell falls back to a single-page layout.

### 3.10 `runtime.workflows`

| Slot | Required | Allowed IDs (initial) |
|------|----------|----------------------|
| `dashboard` | ✓ | `dashboard.event_standard` (event mode), `dashboard.organization_standard` (organization mode) |
| `registration` | if `registration` enabled | `registration.standard`, `registration.approval_required` |
| `eventDetails` | ✓ | `eventDetails.standard` |
| `custom[]` | optional | IDs of approved custom workflows registered in the codebase |

Each entry is `{ "id": string, "params": object }`. Each workflow ID declares its allowed modes and a typed parameter schema in the workflow registry. Validation fails when the ID is unknown, not allowed for the mode, requires a disabled feature, or params do not match. See [extension_architecture.md](extension_architecture.md).

### 3.11 `runtime.links`

| Property | Type | Required |
|---------|------|----------|
| `privacyPolicyUrl` | https URL | ✓ (store requirement) |
| `termsUrl` | https URL | ✓ |
| `supportEmail` | email | ✓ |

## 4. Asset validation

| Check | Rule |
|-------|------|
| Location | Inside `clients/<id>/assets/`; no `..`, no symlinks, no absolute paths |
| Existence | Every referenced asset exists |
| Format | Detected by file signature, not extension: PNG, TTF/OTF, (SVG if approved) |
| Dimensions | Launcher 1024×1024; adaptive foreground 432×432; logos ≥ 3× intended display size (warning) |
| Alpha | iOS launcher source must have no alpha channel |
| Size | Per-asset limit (Proposed 2 MB) and total bundled branding limit (Proposed 10 MB) |
| Fonts | Valid font file; family name matches or is mapped; license file present `assets/fonts/LICENSE*` (warning until Q-41 resolved) |
| Unused assets | Warning |

## 5. Default behavior

- Optional properties take defaults documented above. Defaults live in `packages/client_config` only.
- The bundled `runtime_config.json` is the **resolved** configuration (defaults applied), so the app does not reimplement defaults. The app still validates the resolved file.
- Features default to disabled, except organization-mode directory features.

## 6. Invalid configuration handling

| Where | Behavior |
|-------|----------|
| CLI `validate` / `prepare` | Fails with a non-zero exit code, lists **all** errors with JSON paths (for example `runtime.navigation.items[2].destination: feature "community" is disabled`). Warnings do not fail unless `--strict` |
| App at runtime | If the bundled config fails validation: show a neutral "This app cannot start" screen, log details in non-production builds, report to crash reporting. No network calls |
| Server mismatch at runtime | Not a config error. Server entitlements narrow features; app hides them |

## 7. Versioning, compatibility and migration

- `schemaVersion` = `MAJOR.MINOR`.
  - **Minor**: additive, optional properties with defaults; older files remain valid.
  - **Major**: removing or renaming properties, changing meaning or type.
- The CLI and app declare the range they support (for example `1.0`–`1.x`).
- The app only needs to support the schema version the CLI bundles, because the CLI always writes a resolved file in the app's current schema version. This keeps runtime compatibility simple.
- Migrations: the CLI provides `migrate` that converts a file from version N to N+1 with explicit, tested steps (one migration function per step, chained). Migrations never guess business values; if a new required value has no safe default, migration stops and reports what to fill in.
- Each schema version has a JSON Schema file and a changelog entry in `schemas/client-config/CHANGELOG.md`.

## 8. Runtime vs build-time summary

| Setting | Build-time (native) | Runtime (bundled JSON) | Server |
|---------|--------------------|-----------------------|--------|
| App display name | ✓ (native label) | ✓ (in-app titles) | display name for support |
| Android package ID / iOS bundle ID | ✓ | — | ✓ (for push and audit) |
| Version name / build number | ✓ | via build info | min supported version |
| Launcher icon, splash | ✓ | — | — |
| Client ID, mode, organization ID, event ID | — | ✓ | ✓ authoritative binding |
| API base URL | — | ✓ (selected environment) | — |
| Data source mode (`mock`/`api`) and overrides | Build variant / entrypoint chosen by the CLI | ✓ (selected environment) | — |
| Demo app identity (`build.demo`) | ✓ (demo builds only) | variant shown in About | — |
| Colors, logo, fonts | fonts and logos copied as assets | ✓ | — |
| Features, navigation, workflows | extension registrant generated | ✓ | entitlements authoritative |
| Accepted realms | — | ✓ (UI) | ✓ authoritative |
| Secrets, signing keys | never | never | server secrets in server environment only |
