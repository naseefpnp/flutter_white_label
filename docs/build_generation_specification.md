# Build Generation Specification (Dart CLI)

Status: **Draft for review** · Owner topic: CLI commands, client directory, native preparation, signing, outputs

**[Approved]** Dart CLI, local builds first, CI/CD later. No scripts are created in Phase 0.

**Repository layout:** the Flutter app stays at the repository root (existing structure preserved). The CLI lives in `tools/wl_cli/` and the shared configuration package in `packages/client_config/` (ADR-010 accepted: both are members of the Dart pub workspace declared in the root `pubspec.yaml`; `packages/client_config` exists from Phase 1 step 3A). All app paths below are relative to the repository root.

**Demo builds:** because the backend is a separate project, early builds use the `demo` environment (`dataSource: mock`). Demo builds are fully functional with mock data, display a "Demo" badge, and are intended for internal testing and client previews (distribution channels: Q-48). Store production releases require the `production` environment with `dataSource: api`.

## 1. Goals

- Produce an independent Android and iOS app for any client from `clients/<client-id>/` and the shared codebase.
- Fail fast on invalid configuration or assets, before native compilation.
- Keep native project files **stable in git**: the CLI writes only gitignored generated files, never edits tracked files.
- Record enough metadata to reproduce and audit any build.

## 2. Native parametrization approach (Proposed, ADR-030)

Options considered:

| Option | Pros | Cons |
|--------|------|------|
| A. CLI rewrites tracked native files (gradle, Info.plist, pbxproj) per build | Easy to start | Dirty working tree, merge conflicts, fragile regex edits of `project.pbxproj`, easy to ship wrong IDs |
| B. One Flutter flavor / Xcode scheme per client | Native-tool support | Does not scale; every new client edits native projects; contradicts "no per-client project changes" |
| **C. Native projects read generated, gitignored variables (one-time setup)** | Tracked files never change per client; simple CLI output; clear separation | One-time native setup in Phase 1; prepare step is mandatory before every build |

With option C, Phase 1 changes native projects **once**:

- Android `app/build.gradle.kts` reads `android/client.properties` (generated) for `applicationId` and the app label (`manifestPlaceholders`). The Kotlin `namespace` stays a fixed platform value; it does not need to match `applicationId`.
- Android launcher icons come only from a generated resource directory added as a resource source; default template icons are removed from `main/res` to avoid duplicate resources.
- iOS `Debug.xcconfig` / `Release.xcconfig` include a generated `Client.xcconfig` that defines `WL_BUNDLE_ID`, `WL_DISPLAY_NAME`, `WL_TEAM_ID`. `PRODUCT_BUNDLE_IDENTIFIER = $(WL_BUNDLE_ID)` and `CFBundleDisplayName = $(WL_DISPLAY_NAME)`.
- iOS app icon comes from a generated asset catalog (single 1024×1024 icon, supported by current Xcode) referenced once by the Xcode project.
- Flutter assets: `pubspec.yaml` declares `assets/generated/` directories once (runtime config, branding images, fonts). Fonts are registered at runtime with `FontLoader`, so per-client fonts need no `pubspec.yaml` change.

## 3. Client directory structure

```text
clients/
└── <client-id>/
    ├── client.json                 # configuration (see configuration_specification.md)
    ├── assets/
    │   ├── branding/               # logo.png, logo_on_primary.png, splash_logo.png
    │   ├── launcher/               # icon_1024.png, adaptive_foreground_432.png, monochrome_432.png
    │   └── fonts/                  # *.ttf / *.otf + LICENSE*
    ├── native/                     # optional, non-secret native service config (depends on Q-10)
    │   ├── android/                # e.g. google-services.json if Firebase is chosen
    │   └── ios/                    # e.g. GoogleService-Info.plist
    ├── store/                      # optional store listing text and screenshots (not used by build)
    └── CHANGELOG.md                # client release notes
```

Not allowed in `clients/`: keystores, `.p12`, `.mobileprovision`, `.p8`, passwords, `key.properties`, `.env`. The CLI scans for these extensions and fails if found; a repository pre-commit check is recommended (Phase 1).

## 4. Commands (specification only)

Working name: `wl`.

| Command | Purpose |
|---------|---------|
| `wl doctor` | Check toolchain: Flutter and Dart versions (pinned, see 10), Xcode, CocoaPods, JDK, Android SDK; report mismatches |
| `wl new-client <id> --mode event\|organization` | Scaffold `clients/<id>/` with a template `client.json` and placeholder asset list (no generated icons) |
| `wl validate <id> [--strict]` | Schema, cross-field, asset, forbidden-content and workflow validation. No file writes |
| `wl prepare <id> --env <env>` | Validate, clean generated outputs, write all generated files for this client. Records a prepare stamp |
| `wl build <id> --env <env> --platform android\|ios\|all [--build-number N] [--clean]` | Run `prepare`, then the Flutter build, collect outputs and metadata. `--env demo` produces a mock-data demo build |
| `wl run <id> --env <env> [--device <id>]` | Run `prepare`, then `flutter run` for day-to-day development (default `--env demo`) |
| `wl clean` | Remove generated files and restore the neutral state |
| `wl migrate <id> --to <schemaVersion>` | Migrate configuration between schema versions (see configuration specification §7) |
| `wl list` | List clients with mode, version, schema version |
| `wl audit-workflows` | Report which workflows each client uses |

Exit codes: `0` success; `1` validation errors; `2` environment/toolchain error; `3` build failure; `4` signing/credential error; `64` usage error.

## 5. Pipeline

```mermaid
flowchart TD
  A[wl build id --env prod --platform all] --> B[Acquire lock]
  B --> C[doctor: toolchain check]
  C --> D[validate config + assets + workflows]
  D -->|errors| X[Exit 1 with all errors]
  D --> E[clean generated outputs]
  E --> F[generate runtime_config.json<br/>resolved, selected env only]
  F --> G[copy branding assets and fonts]
  G --> H[generate extension_registrant.dart + build_info]
  H --> I[generate native vars<br/>client.properties / Client.xcconfig]
  I --> J[generate launcher icons + splash]
  J --> K[resolve signing profile]
  K --> L[flutter pub get + codegen check]
  L --> M[flutter build appbundle]
  L --> N[flutter build ipa]
  M & N --> O[collect artifacts + checksums]
  O --> P[write metadata.json]
  P --> Q[release lock]
```

### 5.1 Steps in detail

| Step | Detail |
|------|--------|
| Validation | Uses `packages/client_config`. Reports all errors at once with JSON paths |
| Asset validation | Rules in configuration specification §4. Image checks by decoding headers, not extensions |
| Runtime config | Writes the output of `resolveRuntimeConfig` (`packages/client_config`): `schemaVersion`, the selected `environment`, the `client` section and the resolved runtime section with the selected environment as `runtime.api` (`dataSource`, `baseUrl` only when a module uses the API, `dataSourceOverrides` as declared in `ApiModule` order) to `assets/generated/runtime_config.json`, encoded deterministically with `encodeRuntimeConfig`. Never writes the `build` section or other environments |
| Variant and entrypoint | From `resolveBuildTarget`: the effective module modes select the variant (any module resolving to `mock` → `--target lib/main_mock.dart`; every module `api` → `--target lib/main.dart`), the variant selects the entrypoint and the app identity (mock variant → demo identity). `production` always uses `lib/main.dart`; any other combination is refused. Recorded in metadata as `variant` |
| Import-graph check | Before compiling a production-variant build, verifies that the transitive imports of `lib/main.dart` include no `lib/mock/**` or `*_mock_datasource.dart` (exit 1 if they do) |
| App display name | Written to Android label placeholder and iOS `WL_DISPLAY_NAME`. Characters escaped for XML and xcconfig |
| Android package ID | Written to `client.properties`; Android validates again at Gradle time |
| iOS bundle ID | Written to `Client.xcconfig`; must match a provisioning profile for the signing team |
| Launcher icons | Generated from the 1024 source: Android mipmaps (legacy + adaptive + monochrome) and iOS single-size icon. Tooling choice (existing package such as `flutter_launcher_icons` invoked with a generated config, or CLI image processing with the `image` package) decided in Phase 1 (ADR-031). Output goes to gitignored directories only |
| Splash | Native launch screen colors/images generated the same way (tooling decided with icons) |
| Extension registrant | `lib/generated/extension_registrant.dart` importing selected workflows only |
| Build info | `lib/generated/build_info.dart` or a dart-define file with client ID, config hash, git commit, build time (no secrets) |
| Versions | Passed to Flutter as `--build-name` and `--build-number` |
| Dart defines | Only `WL_ENV` and the config hash. Configuration is not passed through dart-defines (they are visible in the binary anyway and harder to validate) |
| Obfuscation | `--obfuscate --split-debug-info=<output>/symbols` for release builds (Proposed); symbols kept with outputs for crash symbolication, not shipped |

### 5.2 Demo and production variants

"Demo build" means a **mock-variant** build (`BuildVariant.mock` in `client_config`, recorded as `metadata.variant = "demo"` per ADR-039); "production build" means a **production-variant** build (`BuildVariant.production`, `metadata.variant = "production"`). The `demo` environment is only one source of demo builds. Terms and the environment → variant → identity table: [configuration_specification.md §5.2](configuration_specification.md#52-build-values-variant-entrypoint-and-app-identity).

| Aspect | Demo build (mock variant) | Production build (production variant) |
|--------|-----------|------------------|
| Environment | `demo` (also `development`/`staging` with any module resolving to `mock` → "internal mock build") | `production` (also `staging`/`development` when every module resolves to `api`) |
| Entrypoint | `lib/main_mock.dart` | `lib/main.dart` (mock code not in the program) |
| App identity | `build.demo` IDs (default `<id>.demo`) and demo display name for **every** mock-variant build (identity follows the variant), so it can never replace or update the production app | Configured `build.android.applicationId` / `build.ios.bundleId` |
| Launcher icon | "DEMO" band when `build.demo.iconBadge` (default true) | Client icon |
| In-app | Persistent "Demo" badge; About shows variant and environment; mock control panel available | No badge, no control panel route, startup assertion requires every module to resolve to `api` (and the `production` environment rule: `dataSource: api`, no overrides) |
| Artifacts | `…/<env>-demo-<timestamp>/`, file names end in `-demo`, `metadata.variant = "demo"` | `…/<env>-<timestamp>/`, `metadata.variant = "production"` |
| Post-build verification | Bundle/app ID equals the demo ID | Bundle/app ID equals the production ID; mock sentinel scan finds no marker |
| Signing | Debug signing for local installs, or a separate demo signing profile for distribution (Q-48) | Client's production signing profile |
| Store use | Never a production release candidate. Store testing tracks would need separate app records for the `.demo` IDs (Q-48) | Release candidate |

**Production identity outside `production` (D4).** A `staging` or `development` build in which every module resolves to `api` is a production build: it uses the configured production application ID, bundle ID and display name, has no demo badge, and installing it replaces an installed production app (and vice versa), subject to signing. The table's "Release candidate" describes the variant; whether the CLI accepts a non-`production` environment's production-variant artifact as a store release candidate is to be settled with the release flow (Phase 1 step 7).

**Sentinel scan (production variant).** `MockBackend` uses a unique marker string at runtime. After building, the CLI searches the compiled Dart app library (`lib/<abi>/libapp.so` inside the AAB, `App.framework/App` inside the IPA) for the marker. Finding it fails the build (exit 3) and deletes the artifact. This is a backstop to the import-graph check, which is the primary guarantee: finding the marker proves mock code is present, but not finding it is not proof of absence on its own.

## 6. Android build process

1. `flutter build appbundle --release` with build name and number.
2. Signing via a local Gradle signing config that reads paths and passwords from environment variables or a local file **outside the repository** (section 8).
3. Output `.aab` for Play; optional `--apk` for internal testing.
4. Recommended: Google Play App Signing per app, so the local key is an upload key (lower impact if lost).
5. Verify: `applicationId` in the output matches config (CLI inspects the bundle manifest).

## 7. iOS build process

1. Requires macOS with pinned Xcode version.
2. `flutter build ipa --release --export-options-plist=<generated>` with the client's team ID and export method (`app-store`, `ad-hoc`, `development`).
3. Signing: Xcode automatic signing with the client's team, or manual profiles installed locally (decision Q-44). Each client app normally lives in **the client's own Apple Developer account** (risk R-01), so the operator needs access to each team.
4. Capabilities (push notifications, associated domains) must be enabled per bundle ID in the developer portal; entitlements files are generated per client when these are added (Q-10, Q-11).
5. Verify: bundle ID and display name in the built `Info.plist` match config.

## 8. Signing and credentials

| Credential | Storage (local phase) | Never |
|-----------|----------------------|-------|
| Android upload keystore + passwords | Operator machine, outside repo: `~/.wl/credentials/<client-id>/android/` with passwords in the OS keychain or a password manager; referenced by environment variables at build time | In repo, in `clients/`, in `client.json`, in logs |
| Apple signing certificates | macOS Keychain | Exported files in repo |
| Provisioning profiles | Installed locally (`~/Library/MobileDevice/...`) | In repo |
| App Store Connect API key (`.p8`) | Only needed for uploads (later phase); keychain or secret manager | In repo |
| Apple team ID | Local signing profile `~/.wl/credentials/<client-id>/ios.json` (not secret, but operator-specific) | — |

- A **signing profile** per client maps the client ID to credentials locations. The CLI checks they exist before building and fails with code 4 if not.
- Logs redact any value read from credential sources.
- Credential ownership: who owns keystores and Apple accounts for each client is a business decision (Q-44).

## 9. Output directory conventions

```text
build_output/                                  # gitignored
└── <client-id>/
    └── <versionName>+<buildNumber>/
        └── <env>-<yyyyMMdd-HHmmss>/
            ├── android/<client-id>-<version>+<build>.aab
            ├── ios/<client-id>-<version>+<build>.ipa
            ├── symbols/                       # split debug info
            ├── logs/prepare.log, android.log, ios.log
            └── metadata.json
```

### 9.1 Build metadata (`metadata.json`)

| Field | Example |
|-------|---------|
| `clientId`, `mode`, `env` | |
| `version.name`, `version.buildNumber`, `buildNumberOverridden` | |
| `schemaVersion` | `1.0` |
| `configHash` | SHA-256 over `client.json` and all referenced assets |
| `gitCommit`, `gitDirty` | from the local git repository (Q-45 resolved: git is initialized before Phase 1). Required for production-variant builds; the CLI refuses a production build outside a git repository |
| `variant` | `demo` (mock variant, `BuildVariant.mock`) or `production` (production variant) |
| `toolchain` | Flutter, Dart, Xcode, JDK, Gradle, CocoaPods versions |
| `features`, `workflows` | resolved lists |
| `dataSource`, `dataSourceOverrides` | data source policy of the build |
| `verification` | results of import-graph check, ID check and sentinel scan |
| `artifacts[]` | path, SHA-256, size |
| `startedAt`, `finishedAt`, `durationSeconds` | |
| `cliVersion` | |

No personal data or secrets in metadata.

## 10. Predictability rules

- Toolchain versions pinned in a repository file (Flutter version via FVM or a version file, Xcode version documented, JDK version). `wl doctor` blocks on mismatch for release builds.
- `pubspec.lock` committed for the app and CLI.
- Production-variant builds refuse a dirty working tree for tracked files unless `--allow-dirty` (recorded in metadata; never allowed for store release candidates). Demo builds record `gitDirty` but do not refuse.
- `.gitignore` (updated in Phase 1) excludes `assets/generated/`, `lib/generated/`, native generated variable files, generated icon resources, `build_output/` and any credential file patterns.
- Generated files are fully recreated on every `prepare` (no incremental leftovers from another client).
- A lock file prevents concurrent prepares in one working copy. Parallel client builds need separate working copies (worktrees) or CI runners.

## 11. Error handling

| Failure | Behavior |
|---------|---------|
| Validation errors | List all, exit 1, no files written |
| Missing toolchain | Explain required version, exit 2 |
| Missing credentials | Name the missing item (not its value), exit 4 |
| Flutter/Gradle/Xcode failure | Save full log, print the last relevant lines and log path, exit 3; leave generated files for inspection until next `prepare`/`clean` |
| Interrupted build | Lock released; next run cleans generated state first |
| Output verification mismatch (IDs) | Fail and delete the produced artifact |

## 12. Clean build behavior

- `prepare` always deletes and recreates: `assets/generated/`, `lib/generated/`, native generated variable files, generated icon and splash resources.
- `--clean` additionally runs `flutter clean` and removes iOS `Pods`/derived build products for the app, used when switching between clients with different native capabilities.
- `wl clean` restores the neutral state, in which the app does not build (intentionally) until a client is prepared. A **development client** (`clients/dev-sandbox/`) provides a default for everyday development.

## 13. CI/CD integration (future phase)

- The same CLI runs in CI; no CI-specific logic in the app.
- Pipeline per change: analyze, test (all tests run without a backend), `wl validate` for **all** clients (catches shared changes that break any client's configuration), sample builds for a representative event-mode and organization-mode client.
- Release pipeline per client: macOS runner for iOS, Linux for Android; credentials from the CI secret store or a signing service (for example fastlane match for iOS); artifacts and metadata archived; optional upload to Play internal track and TestFlight.
- Build numbers from CI run counters or a stored per-client counter.
- Provider choice deferred (Q-46).

## 14. Testing the CLI

See [testing_strategy.md](testing_strategy.md#213-build-generation-tests): unit tests for validators and generators with fixture clients, golden tests of generated files, and an end-to-end smoke build in CI later.
