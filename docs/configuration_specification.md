# Client Configuration Specification

Status: **Draft for review (revised 2026-12-15 at the Phase 1 step 3 review: decisions D1–D12 applied; ADR-010, ADR-028, ADR-033, ADR-039, ADR-042 accepted; Phase 1 step 3B: cross-field rules, defaults, resolution and build values implemented, decisions C1–C9 applied)** · Owner topic: JSON contract, feature keys, workflow IDs, navigation destinations, validation

Schema version described: **1.0**

## 1. Principles

1. One JSON file per client application: `clients/<client-id>/client.json`.
2. JSON is **data only**. It selects approved implementations by ID and sets typed parameters. It never contains code, expressions, scripts, URLs to downloadable code, or secrets.
3. The file has two clearly separated sections:
   - `build` — consumed **only by the CLI** at build time (native IDs, version, icon). Not shipped inside the app.
   - `runtime` — validated by the CLI and **bundled into the app** as `assets/generated/runtime_config.json`.
4. Parsing and validation live in `packages/client_config` (ADR-033) and are shared by the CLI and the app. A JSON Schema file per schema version (`schemas/client-config/1.0.json`, Draft 2020-12) documents the contract and supports editor validation. It is **generated** from the same Dart structural description the validator uses and covers structural rules only; the Dart validator is authoritative for structural, content and cross-field rules (§1.2).
5. API-provided settings (client application status, accepted realms, entitlements from bootstrap) are authoritative for enforcement once a backend exists. JSON controls presentation. In mock mode the mock bootstrap mirrors the JSON.

### 1.1 Forbidden content

The validator rejects (and code review checks for):

- keys named or resembling `password`, `secret`, `apiKey`, `privateKey`, `token`, `keystore`, `p12`, `signing` anywhere in the file, including free-form workflow `params` (error). A key matches when, lowercased and with `_`, `-`, `.` and spaces removed, it contains one of these fragments (for example `client_secret`, `API-KEY`, `accessToken`);
- values that look like private keys or long random credentials (heuristic **warning**: PEM markers, or ≥ 32 characters without whitespace, at least three character classes and high entropy; `https://` and `assets/` values excluded);
- `http://` URLs anywhere (only `https://` allowed; error);
- asset paths outside the client directory: every asset path is relative and starts with `assets/`; `..`, `.`, empty segments, absolute paths, backslashes and colons are rejected by the schema. Existence, symbolic links and file formats are checked by the CLI against the file system (§4).

Signing credentials and store credentials are handled in [build_generation_specification.md](build_generation_specification.md#8-signing-and-credentials).

### 1.2 Validation model (Phase 1 step 3)

Validation runs in two phases (decision D1):

1. **Structural and content validation** of the decoded JSON. Every issue is collected (never stop at the first) with its JSON path, severity (`error` or `warning`) and a stable code (for example `required`, `unknown-property`, `pattern`, `forbidden-key`). Paths use dot notation and indices, for example `runtime.navigation.items[2].icon`; keys that are not identifiers use brackets, for example `client["my key"]`.
2. Only when phase 1 found no errors: building the typed models, then **cross-field rules** (Phase 1 step 3B), which also collect every issue.

`parseClientConfig` / `parseClientConfigJson` never throw on invalid input: they return a success (a `ValidatedClientConfig` plus warnings) or a failure listing every issue. Three layers are kept distinct: `ClientConfig` (the file as provided, never modified), `ValidatedClientConfig` (only obtainable through validation; the only input resolution accepts) and `RuntimeConfig` (the resolved configuration of one environment, §5.1). Invalid JSON is a single `invalid-json` error at the root.

**Text parsing versus file loading (byte-order mark).** `parseClientConfig` and `parseRuntimeConfig` parse **text**: text that begins with U+FEFF (a byte-order mark) is `invalid-json`, like any other character before the JSON value. `client_config` reads no files. Code that loads a configuration **file** must not let a leading UTF-8 byte-order mark disappear before parsing: Dart's UTF-8 decoding (`utf8.decode`, `File.readAsStringSync`, and therefore Flutter's `AssetBundle.loadString`) silently drops it, which would let a BOM-prefixed file pass. Every file loader therefore reads raw bytes and decodes them keeping a leading mark as U+FEFF, so the file is rejected as `invalid-json` by the parser itself (no separate rule); bytes that are not valid UTF-8 are rejected as well. Files must be saved as UTF-8 without a byte-order mark. The loaders are listed in §5.3. Objects passed to `parseClientConfigJson` must be typed `Map<String, Object?>`, as `jsonDecode` produces; a map typed otherwise (for example `Map<dynamic, dynamic>` built in code) is a `type` error whose message names its actual type.

**Duplicate keys** are rejected before anything else is interpreted: a key that occurs more than once in the same object, at any nesting level (including objects inside arrays and free-form `params`), is a `duplicate-key` error at that property's path, even when the values are identical. Keys are compared after decoding escapes (`"id"` and `"\u0069d"` are the same key). No value is selected: standard JSON decoders silently keep the last value, which would make the effective configuration ambiguous, so a document with duplicate keys is reported with all its duplicates and not validated further. This needs the source text, so it is part of `parseClientConfig`; an already decoded map passed to `parseClientConfigJson` cannot contain duplicates.

General structural rules:

- **Unknown properties are errors in every object** (D3), including feature options and environment objects. The only exception is free-form workflow `params` (§3.10). The root may contain an optional `$schema` string (an editor hint pointing at the JSON Schema); it is ignored.
- **Schema version gate** (D9): `schemaVersion` must be `"1.0"`. Any other string produces one `unsupported-schema-version` error and validation stops, because the rest cannot be interpreted. Migrations are deferred (§7).
- Integers follow JSON Schema Draft 2020-12: any number with a zero fractional part is an integer. `12`, `12.0` and `1.2e1` are accepted and read as the Dart `int` 12; `12.5` is rejected (`type`). Minimum and maximum limits apply unchanged (`0.0` and `2100000001.0` are rejected for `build.version.buildNumber`). Both validators agree, which the tests check.
- Lengths count Unicode characters (code points), not UTF-16 units, in both validators.

Which validator enforces what (requirement: keep the consistency tests honest):

| Rule kind | Dart validator | JSON Schema | Step |
|-----------|----------------|-------------|------|
| Types, required properties, unknown properties, enums, lengths, ranges, array sizes and uniqueness | ✓ | ✓ (same structural description; tested for agreement) | 3A |
| Formats (URLs, email, color, ULID, semantic version, locale, asset path, identifiers) | ✓ as patterns | ✓ as `pattern`; `format` is an annotation only, because Draft 2020-12 validators do not assert formats by default | 3A |
| Content rules (§1.1): secret-like keys and `http://` inside free-form `params`, credential heuristic, recommended identifier rule | ✓ | — (Dart-only; listed explicitly in the tests) | 3A |
| Duplicate object keys | ✓ (on source text) | — (JSON Schema validates decoded data, where duplicates are already lost) | 3A |
| Cross-field and semantic rules (mode-dependent fields, defaults, feature/navigation/workflow consistency, environment and mixed mock/API rules, `localizedString` contains `defaultLocale`, contrast) | ✓ | — (Dart-only) | 3B (implemented) |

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

Types: `string`, `integer`, `boolean`, `color` (string `#RRGGBB` or `#AARRGGBB`), `asset` (path relative to the client directory, starting with `assets/`; see §1.1), `ulid` (26-character Crockford base32 in canonical uppercase, first character `0`–`7`), `localizedString` (object locale → non-empty string, at least one entry; keys follow the locale syntax of §3.6).

### 3.1 Root

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `$schema` | string | optional | Editor hint (for example `../../schemas/client-config/1.0.json`); ignored |
| `schemaVersion` | string `MAJOR.MINOR` | ✓ | Must be a version supported by the CLI and the app; schema 1.0 supports only `"1.0"` (§1.2) |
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
| `android.applicationId` | string | ✓ | Android rules: ≥2 segments, each `[a-zA-Z][a-zA-Z0-9_]*`. **Recommended** platform rule: lowercase `^[a-z][a-z0-9]*(\.[a-z][a-z0-9]*)+$`, which is valid on both platforms; not following it is a warning. Must not be `com.example` or start with `com.example.` |
| `ios.bundleId` | string | ✓ | iOS rules: `[A-Za-z0-9.-]`, reverse-DNS (≥ 2 non-empty segments). Same recommended rule (warning). May differ from Android ID. The `com.example` ban is specified for Android only (open point for review) |
| `version.name` | string | ✓ | Semantic version `MAJOR.MINOR.PATCH` |
| `version.buildNumber` | integer | ✓ | 1 – 2,100,000,000 (Android `versionCode` limit). Must increase for each store upload; the CLI can override with `--build-number` (recorded in metadata) |
| `launcherIcon.source` | asset | ✓ | PNG, exactly 1024×1024, sRGB, **no alpha channel** (App Store requirement) |
| `launcherIcon.android.adaptiveForeground` | asset | recommended | PNG 432×432 with transparent background; content within the central 66% safe zone |
| `launcherIcon.android.adaptiveBackgroundColor` | color | with foreground | |
| `launcherIcon.android.monochrome` | asset | optional | Android 13+ themed icon |
| `splash.backgroundColor` | color | optional | Default: `branding.colors.light.primary` |
| `splash.image` | asset | optional | PNG; the platform splash rules apply |
| `demo.androidApplicationId` | string | optional | Demo-build application ID; same syntax rules as `android.applicationId`. Default: `android.applicationId` + `.demo`. Must differ from the production ID |
| `demo.iosBundleId` | string | optional | Demo-build bundle ID; same syntax rules as `ios.bundleId`. Default: `ios.bundleId` + `.demo`. Must differ from the production ID |
| `demo.displayName` | string | optional | 1–30 characters. Default: `displayName` + ` Demo`; if that default exceeds 30 characters, the value must be set explicitly (validation error) |
| `demo.iconBadge` | boolean | optional | Default `true`: generated demo launcher icons carry a "DEMO" corner band so demo installs are visually distinct |

The demo identity is used by **every mock-variant build** (the `demo` environment and any `development`/`staging` build in which a module resolves to `mock`); app identity follows the build variant, never the environment name directly (§5.2). `launcherIcon.android.adaptiveForeground` without `adaptiveBackgroundColor` is an error. The demo IDs are compared with the production IDs after defaults are applied (`demo-identity` error).

`build.demo` is part of schema 1.0 (ADR-039). Native capabilities (push entitlements, associated domains for deep links) depend on Q-10 and Q-11 and will be added in a later schema minor version.

### 3.4 `runtime.environments`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `<envName>` | object | `demo` ✓ (until a backend exists); `production` ✓ before a store release | Environment names: `demo`, `development`, `staging`, `production`; any other name is an error |
| `<envName>.dataSource` | enum `mock` \| `api` | ✓ | Default data source for all modules ([mobile_architecture.md §7](mobile_architecture.md#7-centralized-data-source-selection-and-production-isolation)) |
| `<envName>.apiBaseUrl` | string | when `dataSource` is `api` or any override is `api` | `https://` only; host and optional port; no path beyond `/` (the app appends `/v1`); no credentials, query string or fragment. If every module resolves to `mock`, a declared `apiBaseUrl` is unused: **warning**, and it is omitted from the resolved runtime config (D11) |
| `<envName>.dataSourceOverrides` | object (API module key → `mock`\|`api`) | optional | Keys are exactly the 14 API module keys below (D4). **Not allowed in `production` or `demo`**. Supports incremental backend integration |

API module keys (schema 1.0; one per contract document in [docs/api/](api/), defined centrally as `ApiModule` in `client_config`): `bootstrap` ([app_bootstrap.md](api/app_bootstrap.md)), `authentication`, `profile`, `organizations`, `events`, `registration`, `sessions`, `speakers`, `community`, `membership`, `cme`, `certificates`, `notifications`, `files`. Feature keys such as `eventDirectory` or `myEvents` are not module keys: those features are served by the `events` and `organizations` modules. Any other key is an error.

Rules:

- **Production must always use API data sources:** `production` must use `dataSource: api`, and any `dataSourceOverrides` in `production` (even `api` values) is rejected as an **error** (ADR-042).
- `demo` must use `dataSource: mock` and must not declare `dataSourceOverrides` (D10; client previews and demonstrations without a backend).
- Resolution of the selected environment (effective mode per module, variant, entrypoint) is **deterministic**: identical inputs always produce an identical resolved configuration. Every object in the resolved file is written in a fixed key order (§5.1): API module maps in `ApiModule` order, every other map with sorted keys, so the order in which keys appear in `client.json` never changes the output.
- The CLI bundles **only the selected environment** as `runtime.api = { dataSource, baseUrl, dataSourceOverrides }`, so a build never contains other environments' URLs.
- The environment determines the build variant: any `mock` module → mock variant (`lib/main_mock.dart`); all `api` → production variant (`lib/main.dart`, which cannot contain mock code). See [mobile_architecture.md §7.1–7.2](mobile_architecture.md#71-build-variants-and-entrypoints-accepted-adr-041).
- **Every declared environment is validated**, not only the one being built, so a file is either valid for all its environments or rejected.
- The build variant follows the **effective mode of every module** (its override, else `dataSource`): `development` with `dataSource: mock` and every module overridden to `api` builds the production variant. The overrides are kept as declared; they are never rewritten. The stricter `production` rule (`dataSource: api`, no overrides at all) applies in addition.
- Mixed configurations must satisfy the dependency-group rules in [mobile_architecture.md §7.4](mobile_architecture.md#74-mixed-mockapi-configurations-accepted-adr-042): identity group (`bootstrap`, `authentication`, `profile`) uses one mode; if identity is `mock`, all modules are `mock`; `files` is `api` whenever an `api` module accepts file IDs. Violations are errors; split context, program or participation groups are warnings. Issue codes: `data-source-policy` (production not `api`, demo not `mock`), `not-allowed` (overrides in production or demo), `mixed-mode-identity`, `mixed-mode-identity-mock`, `mixed-mode-files`, `mixed-mode-group-split` (warning), `required` (missing `apiBaseUrl`), `unused` (warning). The file-ID consumers are `profile` (`avatarFileId`), `registration` (file answers) and `community` (`imageFileIds`); because `profile` is in the identity group, real identity always requires `files` on the API.
- What configuration cannot enforce: that attached mocks receive only the account ID (never a token), never write to API-backed modules and simulate no cross-boundary effects. These are behaviors of the mock engine (Phase 1 step 6, mobile_architecture.md §7.4); the rules above make every configuration that would require breaking them invalid.

### 3.5 `runtime.branding`

| Property | Type | Required | Rules / default |
|---------|------|----------|----------------|
| `colors.light.*` | color | `primary`, `onPrimary` ✓ | Roles (schema 1.0): `primary`, `onPrimary`, `secondary`, `onSecondary`, `surface`, `onSurface`, `background`, `error`, `onError`; other role names are errors. Missing roles stay **unresolved** in the configuration (the resolved file does not fill them in); the design system derives them from `primary` with Material color-scheme generation (D7) |
| `colors.dark` | object or null | optional | Same roles and rules as `light` (`primary`, `onPrimary` required). null or absent → app is light-only (Q-40: dark mode required?) |
| `logo.primary` | asset | ✓ | PNG (≥ 3× resolution, transparent) or SVG if SVG rendering is approved (ADR-027) |
| `logo.onPrimary` | asset | optional | For use on primary-colored surfaces; default `logo.primary` |
| `typography.fontFamily` | string | optional | Default: platform font (Roboto / SF Pro) |
| `typography.fonts[]` | array | with `fontFamily` | Each `{asset (TTF/OTF), weight 100–900, style normal/italic}`; at least weight 400. License confirmation required (Q-41) |
| `typography.scale` | enum | optional | `compact`, `default`, `large`; default `default` |
| `shape.cornerRadius` | enum | optional | `none`, `small`, `medium`, `large`; default `medium` |

Validation: contrast ratio of each `on*`/base pair (`primary`/`onPrimary`, `secondary`/`onSecondary`, `surface`/`onSurface`, `error`/`onError`) must be ≥ 4.5:1 (error) and `primary` vs `background` ≥ 3:1 for non-text UI (warning), in `light` and in `dark`. Contrast checks apply to declared pairs only, because derived roles are computed by the design system (D7). Ratios use the WCAG relative-luminance formula. A pair in which either color is translucent (`#AARRGGBB` with alpha below `FF`) is not checked and produces a `contrast-unchecked` warning (C4). `typography.fontFamily` and a non-empty `fonts` list must be given together, and the fonts must include weight 400 (errors).

### 3.6 `runtime.localization`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `defaultLocale` | string (BCP 47) | ✓ | Must be in `supportedLocales` |
| `supportedLocales` | string[] | ✓ | Non-empty, unique. Each must be a locale the app ships translations for (checked once app localization exists) |

Locale values are compared exactly (case-sensitive; `EN` does not match `en`). Locale values are checked for **syntax only** (D8), with a simplified BCP 47 pattern: a 2–3 letter language subtag followed by optional `-`-separated subtags of 1–8 letters or digits (`en`, `en-GB`, `zh-Hant-TW`). Underscores (`en_US`) are rejected. Registry validity of subtags is not checked.

All `localizedString` values must include `defaultLocale`.

### 3.7 `runtime.auth`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `realms` | enum[] | ✓ | Non-empty subset of `global`, `organization`, without duplicates. Presentation only; the API (bootstrap) is authoritative. In mock mode these realms are offered |
| `allowAnonymousBrowsing` | boolean | optional | Default `false`. Server visibility rules still apply (Q-23) |
| `realmLabels` | object `{ global?: localizedString, organization?: localizedString }` | optional | Labels for the realm choice when both realms are accepted (Q-51); with a single realm they are unused (warning). Default: generic platform strings |

### 3.8 `runtime.features`

Feature keys (schema 1.0):

| Key | Allowed modes | Default | Options (typed) |
|-----|---------------|---------|-----------------|
| `sessions` | both | disabled | `showTracks: bool = true`, `personalSchedule: bool = true` |
| `speakers` | both | disabled | — |
| `registration` | both | disabled | — |
| `community` | both | disabled | pending Q-09 |
| `membership` | organization (event: Q-06) | disabled | pending Q-12 |
| `cme` | both | disabled | `showTranscript: bool = false` (organization mode only; setting it in event mode is an error) |
| `certificates` | both | disabled | — |
| `notifications` | both | disabled | `inbox: bool = true` |
| `eventDirectory` | organization | enabled in organization mode | `showPastEvents: bool = true` |
| `myEvents` | organization | enabled in organization mode | — |

Core features (`authentication`, `profile`, `events` details, `legal`) cannot be listed here; they are always on. (The internal key for the agenda feature is `sessions` — confirmed, ADR-040. The user-visible label is set in `navigation.items[].label` and may remain "Agenda".) Unknown feature keys are an **error**. Each listed feature is `{ "enabled": boolean (required), "options": object (optional) }`. Options not listed in the feature's options schema are an **error**; features without options accept `options` absent or `{}`. Unlisted features take the defaults above in the resolved configuration. Enabling `eventDirectory` or `myEvents` in event mode is an error. **Deferred:** `membership` in event mode is not restricted while Q-06 is open (C6).

### 3.9 `runtime.navigation`

| Property | Type | Required | Rules |
|---------|------|----------|-------|
| `style` | enum | ✓ | `bottomTabs` or `drawer` |
| `items[]` | array | ✓ | 2–5 items for `bottomTabs`; 1–12 for `drawer` (`item-count` error) |
| `items[].destination` | enum | ✓ | From the destination list below. Unique within each shell (`duplicate-destination` error) |
| `items[].label` | localizedString | ✓ | ≤ 16 characters per locale for tabs (`label-too-long` error) |
| `items[].icon` | string | ✓ | Icon key from the approved icon set (named keys mapped to icons in the design system). Until the design system defines the set, keys are checked for **syntax only** (D6): `^[a-z][a-zA-Z0-9_]*$` |
| `eventShell` | object | organization mode only, optional | Same shape as top-level navigation; used inside `/events/:eventId` |

Destinations (schema 1.0): `home`, `eventDirectory`, `myEvents`, `sessions`, `speakers`, `registration`, `community`, `membership`, `cme`, `certificates`, `notifications`, `profile`, and `workflow:<customWorkflowId>`. While no custom workflows are registered in the codebase, any `workflow:` destination is an error (D5).

Rules:

- A destination whose feature is disabled is an **error**.
- `profile` must be reachable (as an item or from the home app bar, per dashboard workflow). **Deferred** until the workflow registry declares what each dashboard provides (ADR-029, C5); not checked yet.
- Event mode: `eventShell` is an error.
- Event mode: `eventDirectory` and `myEvents` are errors.
- At runtime, items whose feature is not entitled by the server are hidden; if fewer than 2 tab items remain, the shell falls back to a single-page layout.

### 3.10 `runtime.workflows`

| Slot | Required | Allowed IDs (initial) |
|------|----------|----------------------|
| `dashboard` | ✓ | `dashboard.event_standard` (event mode), `dashboard.organization_standard` (organization mode) |
| `registration` | if `registration` enabled | `registration.standard`, `registration.approval_required` |
| `eventDetails` | ✓ | `eventDetails.standard` |
| `custom[]` | optional | IDs of approved custom workflows registered in the codebase |

Each entry is `{ "id": string, "params": object }`; both properties are required.

**Interim rules until the workflow registry exists (D5, ADR-029):** the allowed IDs per slot are the table above (defined centrally in `client_config`); an ID from another slot or an unknown ID is an error; `params` must be an object and is otherwise free-form (it is still scanned by the content rules of §1.1); `custom` must be empty, because no custom workflows are registered, so any custom ID is an error. Mode-dependent checks: `dashboard.event_standard` is allowed only in event mode and `dashboard.organization_standard` only in organization mode (`workflow-mode` error). The `registration` slot is required when the `registration` feature is enabled and is an error (`feature-disabled`) when it is disabled. Typed parameter schemas replace the free-form check when the registry is implemented. Each workflow ID declares its allowed modes and a typed parameter schema in the workflow registry. Validation fails when the ID is unknown, not allowed for the mode, requires a disabled feature, or params do not match. See [extension_architecture.md](extension_architecture.md).

### 3.11 `runtime.links`

| Property | Type | Required |
|---------|------|----------|
| `privacyPolicyUrl` | https URL (no credentials or whitespace) | ✓ (store requirement) |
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

- Optional properties take defaults documented above. Defaults live in `packages/client_config` only (`Defaults` and `resolution/defaults.dart`).
- The bundled `runtime_config.json` is the **resolved** configuration (defaults applied), so the app does not reimplement defaults. The app still validates the resolved file.
- Features default to disabled, except organization-mode directory features.

| Default | Value |
|---------|-------|
| `auth.allowAnonymousBrowsing` | `false` |
| `branding.logo.onPrimary` | `branding.logo.primary` |
| `branding.typography` | no `fontFamily` (platform font), `fonts: []`, `scale: "default"` |
| `branding.shape.cornerRadius` | `medium` |
| Feature `enabled` | `false`; `eventDirectory` and `myEvents` `true` in organization mode |
| Feature options | `sessions.showTracks` and `sessions.personalSchedule` `true`; `cme.showTranscript` `false`; `notifications.inbox` `true`; `eventDirectory.showPastEvents` `true` |
| `workflows.custom` | `[]` |
| Color roles | **not** defaulted: missing roles stay absent and are derived by the design system (D7) |
| `build.demo` (build values, §5.2) | IDs: production ID + `.demo`; display name: `client.displayName` + ` Demo`; `iconBadge: true` |
| `build.splash.backgroundColor` (build values) | `branding.colors.light.primary` |

Explicit values always take precedence over defaults.

### 5.1 Resolved runtime configuration

`resolveRuntimeConfig(ValidatedClientConfig, environment)` produces the `RuntimeConfig` that the CLI writes as `assets/generated/runtime_config.json` (ADR-028; loading in the app is Phase 1 step 4):

```text
{ "schemaVersion": "1.0", "environment": "<selected>",
  "client": { id, displayName, mode, organizationId, eventId? },
  "runtime": {
    "api": { "dataSource", "baseUrl"?, "dataSourceOverrides": { …as declared, in ApiModule order; {} when none } },
    "branding": { colors (as declared), logo { primary, onPrimary }, typography { fontFamily?, fonts, scale }, shape { cornerRadius } },
    "localization", "auth": { realms, allowAnonymousBrowsing, realmLabels? },
    "features": { all 10 keys, each { enabled, options (fully defaulted, only for features with options) } },
    "navigation", "workflows": { dashboard, registration?, eventDetails, custom }, "links" } }
```

- Only the selected environment; never `build`, never another environment's URL. `baseUrl` is present exactly when a module uses the API (D11).
- Requesting an undeclared environment fails (`environment-not-declared`).
- Deterministic: equal inputs give an equal model and byte-identical JSON, whatever the key order of the input. `encodeRuntimeConfig` writes a canonical form derived from the runtime structural description: properties in schema order; API module maps (`dataSourceOverrides`) in `ApiModule` order; locale maps (navigation `label`, `realmLabels.*`) with sorted keys; workflow `params` with sorted keys at every depth, including objects inside arrays. Array element order is kept, values are never changed, and keys are compared by UTF-16 code units. Two-space indentation and a trailing newline.
- Immutable: the validated and resolved models share no mutable state with the caller. Decoded input is copied into deeply unmodifiable collections before the models are built (`parseClientConfigJson`, `parseRuntimeConfigJson`), and typed models passed to `ValidatedClientConfig.validate` or `validateRuntimeConfig` are rebuilt from such a copy. Changing the caller's document afterwards, or attempting to modify any nested map or list (including inside workflow `params`), cannot change what was validated or resolved.
- The resolved configuration is validated with `validateRuntimeConfig` before it is returned; an invalid result is a failure, never a partially resolved configuration. The input is never modified.
- `parseRuntimeConfig` validates a resolved file the way the app will: duplicate keys, a Dart structural description in which unknown properties are errors and every defaulted value is required, then the semantic rules above, including the environment and mixed-mode rules on `runtime.api` (`production`: `dataSource: api`, no overrides, `baseUrl` present). In the resolved form an unused `baseUrl` is an error. No separate JSON Schema is published for this internal file (R2).

### 5.2 Build values: variant, entrypoint and app identity

`resolveBuildTarget(ValidatedClientConfig, environment)` calculates build values for the CLI without reading or writing files. Environment, variant, entrypoint and identity are separate values derived by explicit rules, never from each other by name:

1. **Environment → effective modes:** each module's override, else the environment's `dataSource`.
2. **Effective modes → variant:** every module `api` → `production`; any module `mock` → `mock` (C2).
3. **Variant → entrypoint:** `production` → `lib/main.dart`; `mock` → `lib/main_mock.dart`.
4. **Variant → app identity:** `production` → `build.android.applicationId`, `build.ios.bundleId`, `client.displayName`; `mock` → the demo identity with its defaults (C1).

The `production` environment must result in the production variant; any other outcome is a failure. The result also carries `build.version` and the splash background color with its default.

Terms (used consistently in all documents): the **`demo` environment** is one environment name (mock data only, no overrides). The **mock variant** (`BuildVariant.mock`; recorded in build metadata as `variant: "demo"`, ADR-039) is any build in which at least one module resolves to `mock`; such builds are also called **demo builds** and always use the **demo identity**. The **production variant** (`BuildVariant.production`, metadata `variant: "production"`) is any build in which every module resolves to `api`, and always uses the **production identity** (`build.android.applicationId`, `build.ios.bundleId`, `client.displayName`).

| Environment | Effective modes | Variant | Entrypoint | App identity |
|-------------|-----------------|---------|-----------|--------------|
| `demo` | all `mock` (required) | mock | `lib/main_mock.dart` | demo |
| `development` / `staging` | any module `mock` | mock | `lib/main_mock.dart` | demo |
| `development` / `staging` | every module `api` | production | `lib/main.dart` | **production** |
| `production` | every module `api`, no overrides (required) | production | `lib/main.dart` | production |

**Consequence of identity following the variant (D4):** a `development` or `staging` build in which every module resolves to `api` uses the production application ID, bundle ID and display name. It is indistinguishable from the production app to the operating system and the stores, so installing it **replaces (updates) an installed production app** on the same device, subject to signing, and the reverse. Testers who need both side by side must use a build in which some module is mocked (demo identity) or a separate device. Whether such builds may be submitted as store release candidates is decided by the CLI release flow (Phase 1 step 7, [build_generation_specification.md §5.2](build_generation_specification.md#52-demo-and-production-variants)), not by configuration.

### 5.3 Deferred to later steps

Recorded by the Step 3B audit; not implemented in `client_config` (the app and tools implement them as noted):

- **Variant agreement at startup (implemented, Step 4):** `parseRuntimeConfig` validates a runtime file on its own terms; nothing binds it to the binary. The app therefore checks at startup, before registering any service, that the file's effective modes agree with the variant it was compiled as, in both directions: the production entrypoint rejects a file in which any module resolves to `mock`, and the mock entrypoint rejects a file in which every module resolves to `api` (that file belongs to a production-variant build). Either mismatch shows the configuration error screen (§6; [mobile_architecture.md §7.2](mobile_architecture.md#72-how-production-builds-exclude-mock-code)).
- **Load the original text (implemented, Step 4):** the app passes the text of `runtime_config.json` to `parseRuntimeConfig`, so repeated keys are rejected (§1.2). `parseRuntimeConfigJson` receives an already decoded map, which cannot reveal them, and is not used by the app.
- **Base URL joining (implemented, Step 5):** `apiBaseUrl` may end in `/` (for example `https://api.example.com/`) and is bundled as written. `ApiConfig` removes trailing slashes and appends `/v1` exactly once, so joining never produces `//v1`; the port is kept ([mobile_architecture.md §8](mobile_architecture.md#8-networking-core-corenetwork-coreauth_session-coreerrors)).
- **Byte-order mark in configuration files** (rule in §1.2; text parsing is unchanged and `client_config` reads no files):
  - *App, Flutter asset loading (implemented, Step 4):* `loadRuntimeConfig` reads `runtime_config.json` with `AssetBundle.load` (bytes, not `loadString`) and keeps a leading mark, so a BOM-prefixed bundled file fails startup with `invalid-json` and the configuration error screen. Invalid UTF-8 also fails startup.
  - *Development generator (implemented, Step 4):* `tool/generate_dev_runtime_config.dart` reads `clients/dev-sandbox/client.json` with `readAsBytesSync` and keeps a leading mark, so a BOM-prefixed file fails with `invalid-json` and no runtime configuration is written.
  - *Build CLI (Step 7, required):* every command that reads `client.json` (`validate`, `prepare`, `build`) must read bytes and keep a leading mark the same way, so a BOM-prefixed file fails with `invalid-json` and nothing is generated. Stripping the mark silently is not allowed; a more specific message is allowed if the file is still rejected.

## 6. Invalid configuration handling

| Where | Behavior |
|-------|----------|
| CLI `validate` / `prepare` | Fails with a non-zero exit code, lists **all** errors with JSON paths (for example `runtime.navigation.items[2].destination: feature "community" is disabled`). Warnings do not fail unless `--strict` |
| App at startup | If the bundled config fails validation, or its effective modes do not match the compiled variant (§5.3): show a neutral "This app cannot start" screen (the configuration error app), before any service is registered and with no network calls. Details are shown and logged only in mock-variant and non-release builds. Reporting to crash reporting is not implemented yet (crash reporting is undecided, Q-20) |
| Server entitlements at runtime | Not a config error. Server entitlements narrow features; app hides them |
| Server does not recognize the app at runtime | Not a bundled-file error and not handled by the configuration error app: `client_app_unknown` ([api_contract.md §7.1](api_contract.md#71-common-error-codes)), like a bootstrap `clientId` or `mode` that differs from the bundled configuration, is a server-side identity or configuration mismatch found only at runtime. Its handling is decided with the Phase 1 step 5 error handling and the step 6 bootstrap ([mobile_architecture.md §11.1](mobile_architecture.md#111-blocking-states-phase-1-step-4)). **Step 5:** an API error with this code is mapped to `AppConfigurationFailure` only, with no global handling; the handling at bootstrap remains open for step 6 |

## 7. Versioning, compatibility and migration

- `schemaVersion` = `MAJOR.MINOR`.
  - **Minor**: additive, optional properties with defaults; older files remain valid.
  - **Major**: removing or renaming properties, changing meaning or type.
- The CLI and app declare the range they support (for example `1.0`–`1.x`).
- The app only needs to support the schema version the CLI bundles, because the CLI always writes a resolved file in the app's current schema version. This keeps runtime compatibility simple.
- **Schema 1.0 (D9):** only a version gate is implemented: unsupported versions are rejected with one clear error (§1.2). No migration code exists until a second schema version does.
- Migrations: the CLI provides `migrate` that converts a file from version N to N+1 with explicit, tested steps (one migration function per step, chained). Migrations never guess business values; if a new required value has no safe default, migration stops and reports what to fill in.
- Each schema version has a JSON Schema file and a changelog entry in `schemas/client-config/CHANGELOG.md`. The JSON Schema file is generated by `dart run tool/generate_json_schema.dart` in `packages/client_config` and must not be edited by hand; a package test fails when the committed file differs from the generator output.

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
