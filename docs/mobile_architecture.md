# Mobile Architecture (Flutter)

Status: **Draft for review (revised for Flutter-only, mock-first scope)** · Owner topic: Flutter architecture, folder structure, data layer, mock/remote data sources, routing, mode reuse

## 1. Scope and baseline

- **This repository contains only the Flutter application, its client build-generation CLI, client configurations and documentation.** The backend is a separate project ([backend_integration_requirements.md](backend_integration_requirements.md)).
- **The app must be fully functional with mock data and no backend.** Mock mode is the default during development and stays a permanent, maintained part of the codebase.
- **[Approved]** Feature-first, repository pattern, Cubit/BLoC, GoRouter, Dio, get_it, Freezed + json_serializable.

**Observed in the repository (2026-12-14):** Flutter 3.50.2 stable, Dart SDK `^3.14.2`, Flutter app at the repository root (`lib/`, `test/`, `android/`, `ios/`; the generated `web/`, `macos/`, `linux/`, `windows/` targets were removed in Phase 1 step 1), `material_ui` package for Material widgets, `flutter_lints`, iOS deployment target 15.0, placeholder IDs `com.example.flutter_white_label` / `com.example.flutterWhiteLabel`.

**The existing project structure is preserved.** Nothing is moved. New top-level folders are added beside the existing ones (section 2, ADR-010 accepted with a Dart pub workspace). The product targets Android and iOS only (Q-04 resolved). The web, Windows, Linux and macOS platform folders were removed in Phase 1 step 1 (ADR-011).

## 2. Repository layout (Accepted, ADR-010)

```text
flutter_white_label/                 # repository root = Flutter app (unchanged location)
├── lib/                             # Flutter application code (section 3)
├── test/  integration_test/
├── assets/
│   ├── shared/                      # platform assets (committed)
│   └── generated/                   # CLI output (gitignored): runtime config, logos, fonts
├── android/  ios/                   # native projects (one-time parametrization, ADR-030)
├── packages/
│   └── client_config/               # pure Dart config models, keys, validation, JSON Schema generator (app + CLI); Phase 1 step 3
├── tools/
│   └── wl_cli/                      # NEW: Dart build-generation CLI
├── clients/                         # NEW: one directory per client application (non-secret)
├── schemas/
│   └── client-config/               # generated JSON Schema per config schema version (from client_config) + CHANGELOG
├── docs/                            # planning and API contract documents
└── pubspec.yaml                     # existing app pubspec; also the pub workspace root
```

No `backend/` folder exists or will be added.

**Pub workspace (ADR-010 amendment).** The root `pubspec.yaml` lists the workspace members (`workspace: [packages/client_config]`, later `tools/wl_cli`); each member declares `resolution: workspace`. All members share the root `pubspec.lock` and `.dart_tool/`, so the app, CLI and packages resolve identical versions. Members depend on each other by package name, never through `path:` dependencies. Commands per package: `dart test` and `dart run build_runner build` run inside the member directory; the root `flutter test` covers only the app; `dart run tool/check_generated.dart` at the root checks generated code in the root and in every member (ADR-047).

## 3. Application structure (`lib/`)

```text
lib/
├── main.dart                        # production-variant entrypoint (existing file, rewritten in Phase 1); never imports lib/mock
├── main_mock.dart                   # mock-variant entrypoint (added in Phase 1); adds mock registrations
├── app/                             # composition root
│   ├── bootstrap/                   # startup sequence
│   ├── di/                          # get_it setup, DataSourcePolicy, module registration
│   ├── router/                      # GoRouter assembly, guards, route registry
│   ├── shell/                       # navigation shells (tabs, drawer), mode shells
│   └── app_widget.dart
├── core/                            # feature-agnostic infrastructure
│   ├── config/                      # load RuntimeConfig (models from packages/client_config)
│   ├── bootstrap/                   # app bootstrap data sources + repository (api/app_bootstrap.md)
│   ├── network/                     # Dio clients, interceptors, ApiResponseParser, ApiException, executor
│   ├── auth_session/                # token store, refresh coordinator, session state
│   ├── files/                       # upload service (api/files.md)
│   ├── push/                        # push abstraction (provider pending Q-10; mock implementation)
│   ├── errors/                      # AppFailure hierarchy, Result type, error mapping
│   ├── models/                      # shared models: MediaAsset, ScopeRef, PageResult, PageInfo
│   ├── scope/                       # AppScope, EventScope
│   ├── blocking/                    # BlockingState, BlockingCubit: app disabled, update required, maintenance (§11.1)
│   ├── entitlements/                # config features ∩ server modules
│   ├── storage/                     # secure storage, local cache
│   ├── l10n/  logging/
├── mock/                            # mock backend engine (section 6)
│   ├── mock_backend.dart            # in-memory store, clock, latency, scenarios, mock auth
│   ├── store/                       # per-module in-memory tables
│   ├── fixtures/                    # JSON-shaped Dart maps matching docs/api examples
│   ├── scenarios/                   # named scenarios
│   └── control_panel/               # debug/demo-only UI to change scenario, latency, clock
├── design_system/                   # tokens, theme builder, components (no business logic)
├── features/
│   ├── authentication/              # api/authentication.md
│   ├── profile/                     # api/profile.md
│   ├── organizations/               # organization home, memberships, invitations (api/organizations.md)
│   ├── events/                      # event directory, my events, event details (api/events.md)
│   ├── dashboard/                   # dashboard host; layouts come from workflows
│   ├── registration/                # api/registration.md
│   ├── sessions/                    # api/sessions.md
│   ├── speakers/                    # api/speakers.md
│   ├── community/                   # api/community.md (provisional)
│   ├── membership/                  # api/membership.md (provisional)
│   ├── cme/                         # api/cme.md (provisional)
│   ├── certificates/                # api/certificates.md
│   ├── notifications/               # api/notifications.md
│   └── legal/                       # terms, privacy, consent screens (no API module)
├── workflows/                       # approved workflow implementations + registry
│   ├── registry.dart
│   ├── dashboard/  registration/  event_details/
│   └── custom/                      # approved client-specific business workflows
└── generated/                       # CLI output (gitignored): extension registrant, build info
```

## 4. Feature module structure

Every feature follows the same structure. Example for sessions:

```text
features/sessions/
├── data/
│   ├── datasources/
│   │   ├── sessions_datasource.dart          # abstract interface: the contract both sources implement
│   │   ├── sessions_mock_datasource.dart     # uses lib/mock (no network)
│   │   └── sessions_remote_datasource.dart   # uses Dio (core/network)
│   ├── models/                               # Freezed + json_serializable models (api/sessions.md §4)
│   └── repositories/
│       └── sessions_repository_impl.dart     # implements domain interface; maps exceptions → AppFailure
├── domain/
│   └── repositories/
│       └── sessions_repository.dart          # abstract interface used by Cubits
├── presentation/
│   ├── cubit/                                # Cubits/BLoCs and Freezed states
│   ├── screens/
│   └── widgets/
├── sessions_feature.dart                     # FeatureModule: DI registration, routes, destinations
└── sessions.dart                             # public API (exports for other features)
```

### 4.1 One model set (Proposed, ADR-036)

Each module has **one** set of Freezed models in `data/models/`, matching the API document field tables exactly. They are used by both data sources, the repository and the presentation layer.

- Trade-off: separate DTO and domain entities would isolate the UI from API shape changes, but they double the model code and mapping tests for little benefit while the contract is owned by this repository. If a later API diverges from what the UI needs, a mapping layer can be introduced for that module only.
- There are no mock-only models. Mock data sources return the same types.

### 4.2 Data source contract

```text
abstract interface class SessionsDataSource {
  Future<PageResult<SessionSummary>> getSessions(String eventId, SessionQuery query, PageRequest page);
  Future<SessionDetail> getSession(String eventId, String sessionId);
  Future<PersonalSchedule> addToSchedule(String eventId, String sessionId);
  …
}
```

(Illustrative signature for documentation, not implementation code.)

Rules:

- Both implementations return the same model types and throw the **same exception type**, `ApiException { int status; String code; String? detail; Map<String, List<FieldError>> fieldErrors; Duration? retryAfter; }`, or `NetworkException`.
- The mock implementation reproduces documented status codes, error codes, validation, pagination, filtering and sorting.
- The repository implementation depends only on the `SessionsDataSource` interface. It does **not** decide which implementation it gets; DI decides (section 7).

### 4.3 Data flow

```mermaid
flowchart LR
  UI[Screen / Widget] --> C[Cubit / BLoC]
  C --> R[Repository interface<br/>domain/repositories]
  R -.implemented by.-> RI[RepositoryImpl<br/>data/repositories]
  RI --> DS[DataSource interface]
  DS -.mock mode.-> M[MockDataSource<br/>lib/mock store]
  DS -.api mode.-> RM[RemoteDataSource<br/>Dio]
```

Screens and Cubits never import data sources, Dio or `lib/mock`. The import-boundary check enforces this (rule `presentation-no-data-access`, ADR-046).

## 5. Layer responsibilities

| Layer | Responsibilities | Must not |
|-------|------------------|----------|
| Remote data source | Build requests (paths, query, body), call Dio, parse envelope with `ApiResponseParser`, throw `ApiException` | Hold state, contain business rules, catch and hide errors |
| Mock data source | Simulate the API: read/write mock store, apply filters/sort/pagination, validate input, apply scenario errors and latency, parse fixtures through the same `fromJson` | Use the network, return types other than the contract models |
| Repository | Call data source, map exceptions to `AppFailure`, return `Result<T>`, apply scope (event ID), local caching | Know which data source is active, touch widgets |
| Cubit/BLoC | Screen and flow state, orchestration, optimistic updates, validation feedback | Call Dio or data sources, read config files, check `clientId` or data source mode |
| Screen/widget | Render state, dispatch intents, use design-system components | Call repositories, make authorization decisions beyond showing/hiding by capabilities |
| Workflow | Compose screens and Cubits into an approved flow variant | Bypass repositories |

`Result<T>` is a small sealed type in `core/errors` (`Success<T>`, `Failure<AppFailure>`); no functional-programming dependency.

**Cubit vs BLoC:** Cubit by default; BLoC where event ordering matters (search with debounce, authentication session state).

## 6. Mock data sources

The mock layer behaves like the documented backend. It is used for development, demos, client previews, widget and integration tests, offline development and regression testing.

### 6.1 Mock backend engine (`lib/mock/`)

| Component | Responsibility |
|-----------|----------------|
| `MockBackend` | Single instance (registered in get_it in mock mode) holding the store, clock, latency profile, active scenario and random seed |
| Mock store | In-memory tables per module, seeded from fixtures; supports create/update/delete |
| Fixtures | Dart maps shaped **exactly** like API JSON (copied from `docs/api` examples and extended), parsed through the models' `fromJson`. Parsing failures fail tests, keeping mocks and contracts aligned |
| Mock auth | Seeded accounts, OTP code `123456`, token issuance and expiry, refresh rotation and reuse detection, linked accounts and switching ([api/authentication.md §6](api/authentication.md#6-mock-implementation-behavior)) |
| Mock clock | Current time (real by default, can be pinned or shifted) so event timing (upcoming, live, ended) can be demonstrated |
| Latency profiles | `none` (tests), `fast` (100–300 ms), `realistic` (300–1200 ms, default), `slow` (2–4 s) |
| Failure injection | Optional probability of `NetworkException` or `500 internal_error` per call (default 0) |
| Scenarios | Named switches documented per module (`event_minimal`, `sessions_empty`, `short_session`, `app_disabled`, …) |
| Persistence | In-memory by default (reset on restart). Optional snapshot persistence to local storage for demos (Proposed) |
| Control panel | Mock variant only: choose scenario, latency, failure rate, clock offset, reset store, quick sign-in as seeded accounts. Not present in production-variant builds (section 7.2) |

### 6.2 Behavior requirements

Every mock data source must support, where the API document defines it:

- simulated latency,
- success responses identical in shape to the documented examples,
- validation errors (`422` with field errors) using the documented validation rules,
- authentication errors (`401 unauthenticated` when the mock token is missing or expired; `403` where documented),
- empty responses (via scenario or natural data),
- server errors (via scenario or failure injection),
- filtering, sorting and cursor pagination,
- create, update and delete operations persisted in the mock store,
- idempotency keys for creating endpoints.

Each API module document lists its mock behavior in "Mock implementation behavior".

### 6.3 Determinism

Tests use latency `none`, a fixed random seed and a pinned clock. Demos use `realistic` latency and the real clock.

## 7. Centralized data source selection and production isolation

### 7.1 Build variants and entrypoints (Accepted, ADR-041)

The app has **two entrypoints**. Which one is compiled decides whether mock code can exist in the binary at all.

| Variant | Entrypoint | Environments | `lib/mock/` and `*_mock_datasource.dart` in the program |
|---------|-----------|--------------|------------------------------------------------------|
| **Production variant** | `lib/main.dart` | `production`; `staging` or `development` when every module resolves to `api` | **No.** Not imported, directly or transitively |
| **Mock variant** | `lib/main_mock.dart` | `demo`; `development` or `staging` when any module uses `mock` | Yes |

- The CLI chooses the entrypoint from the selected environment's **effective module modes** (each module's override, else the environment's `dataSource`). If any module resolves to `mock`, it builds the mock variant; if every module resolves to `api`, it builds the production variant, whatever the literal declaration (for example `development` with `dataSource: mock` and all 14 modules overridden to `api`). The `production` environment can **only** be built with `lib/main.dart`, and additionally must declare `dataSource: api` with no overrides; the CLI refuses any other combination. The calculation is `resolveBuildTarget` in `packages/client_config` (Phase 1 step 3B), which keeps environment, variant, entrypoint and app identity as separate values derived by explicit rules.
- `lib/main.dart` already exists as the default scaffold. It is rewritten in Phase 1, and `lib/main_mock.dart` is added then too. Neither is touched in Phase 0.

### 7.2 How production builds exclude mock code

**What the guarantee rests on.** A Dart program contains only the libraries reachable through imports from its entrypoint. A library outside that closure is never compiled, so its code, fixtures and strings cannot be in the binary. This is a property of the program structure. It does not depend on optimizer behavior.

**What it does not rest on.** Earlier drafts relied on a compile-time flag (`WL_MOCK_ENABLED`) and on tree-shaking of branches behind a constant `false`. Release (AOT) builds do usually remove such dead branches. But that is optimizer behavior that one stray reference can defeat, such as a factory map, a test helper imported from `lib/`, or a registry. **That approach is withdrawn as the guarantee.**

Guarantee chain for production builds:

| # | Control | Type |
|---|---------|------|
| 1 | Feature modules register **only remote** data sources. Mock registrations live in `lib/mock/registrations/` and replace remote registrations in the mock entrypoint only | Structure |
| 2 | Import rule: only the mock side (`lib/mock/**`, `lib/main_mock.dart` and `*_mock_datasource.dart` files) may import mock-side files; `test/**` is unrestricted. Enforced by the import-boundary check (ADR-046) from Phase 1 step 2 | Static check |
| 3 | Import-graph verification: the import-boundary checker (ADR-046; in the test suite from Phase 1 step 2, reused by `wl validate` from step 7) computes the transitive closure of `lib/main.dart` over imports, exports, all conditional-import URIs and part files, and fails if any forbidden path is reachable or any URI cannot be resolved | Static check (authoritative) |
| 4 | Production entrypoint startup assertion (implemented in Phase 1 step 4): if any module of the bundled runtime config resolves to `mock`, or the bundled file fails validation (which includes the `production` environment rule: `dataSource: api` and no overrides), the app stops with a configuration error before registering any service and makes no data calls | Runtime check |
| 5 | Post-build sentinel scan: `MockBackend` uses a unique marker string at runtime. After a production-variant build, the CLI searches the compiled app library (`libapp.so` per ABI on Android, `App.framework` on iOS) for that marker and fails the build if it is found | Backstop (finding the marker proves inclusion; not finding it is strong evidence but not proof on its own) |

**Symmetric variant check.** The startup assertion runs in both entrypoints (Phase 1 step 4): the mock entrypoint likewise rejects a bundled configuration in which every module resolves to `api`, because such a file belongs to a production-variant build ([configuration_specification.md §5.3](configuration_specification.md#53-deferred-to-later-steps)). In both cases the configuration error app is shown before any service is registered.

What this keeps out of production builds: mock data sources, the mock store and fixtures, seeded accounts and their OTP rules, mock token issuance, scenarios, and the mock control panel. The control panel's `/_mock` route is registered by the mock registrations, so the production router has no such route.

What remains in production builds: data source **interfaces**, remote implementations, repositories and the rest of the app. Test code is never part of app binaries.

Debug builds follow the same rule: `flutter run -t lib/main.dart` contains no mock code. Developers use the mock entrypoint (`wl run`, default environment `demo`) for daily work.

### 7.3 Policy and registration

`DataSourcePolicy` (in `app/di`) is built once at startup from `runtime.api`:

| Setting | Source | Values |
|---------|--------|--------|
| Default mode | `runtime.api.dataSource` | `mock` \| `api` |
| Per-module overrides | `runtime.api.dataSourceOverrides` (never in `production` or `demo`; elsewhere kept as declared, so an all-`api` override set can appear in a production-variant build) | e.g. `{ "community": "mock" }` |

Registration (illustrative):

```text
// in sessions_feature.dart (both variants)
registerRemote<SessionsDataSource>(() => SessionsRemoteDataSource(apiClient));

// in lib/mock/registrations/sessions_mock_registration.dart (mock variant only)
overrideIfMock<SessionsDataSource>('sessions', () => SessionsMockDataSource(mockBackend));
```

Repositories receive the interface. Screens and Cubits never see which implementation is active.

In an all-mock configuration, no Dio client for the API is registered. Any accidental remote call fails immediately instead of reaching a network.

### 7.4 Mixed mock/API configurations (Accepted, ADR-042)

Mixed configurations exist to integrate the backend module by module, and are only allowed in the mock variant. Modules depend on each other, so mixing follows rules.

**Dependency groups**

| Group | Modules | Rule |
|-------|---------|------|
| Identity | `bootstrap`, `authentication`, `profile` | Must all use the same mode (**error** otherwise) |
| Files | `files` | Must be `api` if any `api` module accepts file IDs (`profile`, `registration`, `community`); **error** otherwise |
| Context | `organizations`, `events` | Should switch together (**warning** if split) |
| Program | `sessions`, `speakers` | Should switch together (warning) |
| Participation | `registration`, `certificates`, `cme` | Should switch together (warning) |
| Independent | `notifications`, `membership`, `community` | Free |

**Hard rules** (CLI validation errors):

1. **If the identity group is `mock`, every module must be `mock`.** A real API cannot accept mock tokens, and mock tokens must never leave the device. The only valid mixed shape is therefore "identity on API, some modules mocked".
2. Identity group modules share one mode.
3. The files rule above. Mock file IDs must never be sent to the API.
4. `production` allows no mock modules at all.

**How a mocked module behaves when identity is on the API ("attached mock")**

| Concern | Behavior |
|---------|---------|
| Authentication | The mock data source does not issue or validate tokens. It reads only the current **account ID** and signed-in state from `SessionReader` (`core/auth_session`). It never receives the real access token. With no session it returns `401 unauthenticated`, as the contract says |
| Session expiry | Handled by the real authentication path. `AuthenticatedExecutor` refreshes expired real tokens before invoking any data source, including mock ones |
| Account data | The mock store keys data by the real account ID and creates per-account mock state on first use (empty personal data plus deterministic sample data where the module needs content) |
| IDs from API modules | When the context group is on the API, mocked modules accept any real organization or event ID and generate deterministic content seeded by that ID instead of using fixed fixture IDs |
| Writes | Mock writes stay in memory and never reach the API. API modules never receive IDs created by mock modules (files rule; groups) |
| Cross-group effects | Not simulated across the boundary. For example, a mocked registration does not grant real event access. The control panel lists such limitations for the current configuration |
| Caches | Cache keys include the module's mode. Changing a module's mode clears its cache |

### 7.5 Switching a module to the real API

When the backend implements and verifies a module's contract ([api_contract.md §11](api_contract.md#11-contract-lifecycle-approval-and-change-management)), switching is a configuration change: set the module to `api` in `development`/`staging`, respecting the group rules. Once every module is `api`, the environment builds with the production variant. No UI, Cubit or repository code changes.

### 7.6 Demo builds versus production builds

Terms ([configuration_specification.md §5.2](configuration_specification.md#52-build-values-variant-entrypoint-and-app-identity)): a **demo build** is any **mock-variant** build (`BuildVariant.mock`, metadata `variant: "demo"`), meaning any build in which at least one module resolves to `mock`. That is every build of the **`demo` environment** (which must be all `mock`) and every `development` or `staging` build with at least one mocked module ("internal mock builds", which may mix `mock` and `api` within the §7.4 rules). The all-`mock` requirement belongs to the `demo` environment, not to demo builds in general. A **production build** is any **production-variant** build: every module resolves to `api`.

**App identity follows the build variant**, never the environment name:

- Every mock-variant build uses the **demo identity**, so a build that contains mock code can never replace or update the production app.
- Every production-variant build uses the **production identity**, including `development` and `staging` builds in which every module resolves to `api`. Such builds share the production application ID and bundle ID, so installing one **replaces an installed production app** (and vice versa), subject to signing. This is the approved behavior (C1); it is tested for `staging` with literal production identifiers.

Mock-variant builds are distinguished in several independent ways ([build_generation_specification.md §5.2](build_generation_specification.md#52-demo-and-production-variants)):

- **Separate app identity:** application ID and bundle ID with a `.demo` suffix by default, and a demo display name. A demo build can never replace or update the production app and can be installed beside it.
- **In-app markers:** a persistent "Demo" badge that cannot be dismissed, and the variant and environment shown in About.
- **Artifacts:** a `variant: demo` field in build metadata, `-demo` in artifact names, and a separate output folder.
- **Release flow:** the CLI never treats a demo artifact as a production release candidate.

## 8. Networking core (`core/network`, `core/auth_session`)

| Responsibility | Component |
|----------------|-----------|
| API endpoint configuration | `ApiConfig` from runtime config (`baseUrl` + `/v1`, timeouts) |
| Dio client | One authenticated `Dio` for the API; one plain `Dio` for signed upload URLs |
| Headers | Interceptor adds `X-Client-App`, `X-App-Version`, `X-Device-Id`, `X-Platform`, `Accept-Language`, `X-Request-Id`, `Authorization` |
| Token handling | `TokenStore` (secure storage + memory), `RefreshCoordinator` (single in-flight refresh; others wait) |
| Refresh and retry | `AuthenticatedExecutor` wraps calls in **both** remote and mock data sources: on `401 unauthenticated` it refreshes once and retries; on `refresh_token_invalid` it ends the session. Mock and api modes therefore exercise the same session-expiry path |
| Response parsing | `ApiResponseParser.single / page`, problem-details parsing into `ApiException` |
| Error mapping | `ErrorMapper` (`ApiException`/`NetworkException` → `AppFailure`, per [api_contract.md §7.1](api_contract.md#71-common-error-codes)); global handling of `426`, `client_app_disabled`, `maintenance` |
| Secure storage | `flutter_secure_storage` (Proposed, ADR-026; added in Phase 1 step 5) |
| Retries | GETs only, with backoff; POSTs only with idempotency keys |
| ETag | Remote data sources send `If-None-Match` and return cached data on `304` |

The mock data sources do not need a network connection or Dio.

## 9. Application initialization

Target sequence of the complete app (Phase 1 step 4 implements part of it; see below):

```mermaid
sequenceDiagram
  participant M as main()
  participant C as ConfigLoader
  participant DI as get_it
  participant B as BootstrapRepository
  participant R as Router
  M->>C: load assets/generated/runtime_config.json
  C->>C: parse + validate (packages/client_config)
  alt invalid
    C-->>M: ConfigError → minimal error app
  end
  M->>DI: build DataSourcePolicy; register core (MockBackend in mock mode, Dio in api mode)
  M->>DI: register enabled FeatureModules + workflows (generated registrant)
  M->>M: load bundled fonts (FontLoader), build ThemeData
  M->>DI: restore tokens from secure storage
  M->>B: load bootstrap (mock or remote; cached fallback)
  alt disabled / update required / maintenance
    M->>R: blocking route
  end
  M->>R: build GoRouter from mode + navigation + entitlements
```

Bootstrap is cached so the app can start offline with the last known entitlements (Q-19).

**Implemented in Phase 1 step 4.** Both entrypoints run the same sequence; only the compiled variant differs:

1. Initialize the Flutter binding.
2. Load `assets/generated/runtime_config.json` from the asset bundle as raw bytes.
3. Decode them as UTF-8, keeping a leading byte-order mark so that `parseRuntimeConfig` rejects it ([configuration_specification.md §1.2](configuration_specification.md#12-validation-model-phase-1-step-3)).
4. Parse and validate the text with `parseRuntimeConfig` (`packages/client_config`), including duplicate keys.
5. Check that the configuration agrees with the compiled variant in both directions (§7.2).
6. On any failure in steps 2–5: show the configuration error app, which needs no service locator or router, and stop. Nothing is registered and no data call is made.
7. On success: create a new service locator and register the foundation services: `RuntimeConfig`, `DataSourcePolicy`, `AppScope` and `BlockingCubit`. The mock entrypoint then calls its mock-registration seam, which stays empty until step 6.
8. Build the app widget, which builds the router once (§11), with the persistent "DEMO" indicator in the mock variant (§7.6).

Not implemented yet: the network core and token restore (step 5), `MockBackend`, mock registrations and the bootstrap repository with its blocking results (step 6), the generated feature and workflow registrant, fonts and the theme built from branding tokens (Phase 2 and the feature phases). The app uses a neutral Material theme until then.

## 10. Configuration, mode and theme

- `RuntimeConfig` (immutable) singleton; read-only.
- `AppMode` from `client.mode`; `AppScope` holds `organizationId` and, in event mode, the fixed `eventId`.
- `ThemeBuilder` turns branding tokens into `ThemeData`; widgets read colors only from the theme.
- `EntitlementService.isEnabled(featureKey, scope)` = configuration enabled **and** bootstrap/event `modules` include it. In mock mode, the mock bootstrap entitles all configured features (scenarios can remove some).

## 11. Routing (GoRouter)

Each `FeatureModule` contributes routes, navigation destinations and DI registrations. Routes exist only for enabled features; deep links to disabled features show a "not available" page.

| Path | Screen |
|------|--------|
| `/` | Mode home: event dashboard (event mode) or organization dashboard (organization mode) |
| `/events` | Event directory (organization mode) |
| `/events/:eventId` | Event home/details |
| `/events/:eventId/sessions` · `/sessions/:sessionId` | Sessions |
| `/events/:eventId/speakers` · `/speakers/:speakerId` | Speakers |
| `/events/:eventId/register` | Registration workflow |
| `/events/:eventId/community/...` | Community |
| `/me/...` | Profile, registrations, certificates, CME transcript, notifications, linked accounts |
| `/auth/...` | Sign in, sign up, recovery, link flow |
| `/invite/:token` | Invitation preview |
| `/w/:workflowId/...` | Approved custom workflows |
| `/_mock` | Mock control panel (mock variant only; route not registered in the production variant) |
| `/select-event/:destination` | Organization mode: "Select an event first" for an event destination opened without an event; offers the event directory when it is enabled (Phase 1 step 4) |
| `/blocked` | Blocking screen: app disabled, update required or maintenance (§11.1). Reachable only while a blocking state is active (Phase 1 step 4) |

Guards (UX only; the API enforces access): blocking states → authentication → feature enabled → mode (organization-only routes redirect to `/` in event mode). In event mode, `/events/:eventId` with an ID other than the fixed event redirects to `/`, and so does `/events/<fixed event>` without a destination, because the fixed event's home is `/`.

Shells: `StatefulShellRoute` from `navigation.items`; organization mode can nest an event shell under `/events/:eventId` (`navigation.eventShell`).

**Implemented in Phase 1 step 4** (all pages are placeholders):

- The router is built once by the app widget from `RuntimeConfig` and `AppScope`. Routes exist for every fixed destination, so deep links are always guarded: a disabled feature shows "not available", a destination not allowed in the mode or an unknown path goes to `/`. Navigation items with unknown or `workflow:` destinations, disabled features or duplicates are left out of the shells.
- Top-level redirect, in this order: the blocking gate (§11.1), then the authentication guard, a no-op until Phase 3. The feature, mode, event-ID and select-event checks follow as route-level redirects.
- Organization mode: the event context under `/events/:eventId` uses a plain `ShellRoute` built from `navigation.eventShell`, beside the organization shell (not nested in it). A `StatefulShellRoute` is not used there: its branches would need a concrete event ID as their initial location, and would keep pages of a previously opened event. Its items for `home` (the event home) and event destinations open inside the event; app and account items open their organization-level page, which leaves the event. Event pages that are not items, and all event pages when no `eventShell` is configured, are standalone pages. Every event page has an action back to the organization (`/events` when the event directory is enabled, else `/`).

### 11.1 Blocking states (Phase 1 step 4)

States in `core/blocking`: none, app disabled (optional message), update required (optional store URL) and maintenance (optional message). `BlockingCubit` holds the state and starts with none; nothing sets another state in step 4.

- **Precedence:** while a state other than none is active, every location (including deep links, typed URLs, event routes and unknown paths) redirects to `/blocked`, which is never redirected again. The router follows the cubit through a listenable gate (`refreshListenable`) and is not rebuilt.
- **Restoring:** the gate remembers the latest location the user tried to reach while blocked, in memory only (never persisted, never in a URL). When the state returns to none, `/blocked` redirects there once (or to `/`), and that location passes through all other guards again.
- **Screens** (basic Material until Phase 2; [design_system.md §4](design_system.md#4-navigation-patterns)): server messages are shown as plain text with neutral defaults. The update screen shows the store URL as selectable text only if it is a valid `https` URL. No screen has an action.
- The persistent "DEMO" indicator stays visible over the blocking screen in the mock variant (§7.6).

Application behavior recorded at the step 4 review. The API contract documents ([api/app_bootstrap.md](api/app_bootstrap.md), [api_contract.md](api_contract.md)) are **unchanged**; aligning their wording with these points needs the contract change procedure ([api_contract.md §11.4](api_contract.md#114-change-procedure)):

- **Store link:** opening the store URL and any fallback to a platform store search are deferred. They need a URL-launch capability (a new dependency and native configuration) that is not part of Phase 1. The app never constructs a store URL; the update screen stays informational.
- **Maintenance retry:** retrying means repeating the bootstrap request, so it needs the bootstrap repository (step 6) on the step 5 data layer. Until then the maintenance screen is informational.
- **HTTP 503:** a `503` response alone never activates the global blocking state; it is an ordinary, retryable failure. A response with the designated `maintenance` error code may activate the maintenance state. Step 5 defines where and how API errors are mapped (§8).
- **`client_app_unknown`:** not one of the blocking states above and not handled by the configuration error app. Its runtime handling (with a bootstrap `clientId` or `mode` mismatch) is a separate decision for steps 5 and 6.
- **Configuration error app:** used only for local startup failures: an unreadable or invalid bundled `runtime_config.json`, or a variant mismatch (§9). It runs before the service locator and the router exist.

## 12. How both modes reuse the same features

```mermaid
flowchart TB
  subgraph Event mode
    EH1["/ → Event dashboard (eventId = fixed)"]
  end
  subgraph Organization mode
    OH["/ → Organization dashboard"] --> ED["/events"] --> EH2["/events/:id → Event home (eventId = route)"]
  end
  EH1 --> F[Sessions · Speakers · Registration · CME · Certificates · Community]
  EH2 --> F
```

Event features receive an `EventScope` (event ID plus loaded summary) from the event route. Event mode provides it from the fixed event; organization mode from the route parameter. Screens, Cubits, repositories and data sources are identical; only shells, home screens and navigation differ, selected by configuration and mode.

**Implemented in Phase 1 step 4:**

- `AppScope` (`core/scope`, a foundation service) represents the configured application mode: an event app with its organization and fixed event, or an organization app with its organization.
- `EventScope` currently holds only the event ID. Event pages receive it from the route through the widget tree; it is never registered as a service and never persisted. The loaded event summary and checking that the event exists come with the events feature (Phase 4); until then a placeholder page says that the event's details are not loaded or verified.
- Event IDs are opaque ([api_contract.md](api_contract.md)): any non-empty ID in the route is accepted, without parsing it as a UUID, ULID or any other format.
- In organization mode the event comes only from the URL, as opened by the user. No route, navigation item or redirect selects an event automatically, and the selection is not stored. Until the event directory exists, an event can only be opened by its URL.

## 13. Authentication in the app

Frontend flows are specified in [authentication_and_identity.md](authentication_and_identity.md). Implementation points:

- `AuthSessionBloc` states: `unknown`, `unauthenticated`, `authenticated(account)`, `switching`, `reauthRequired`, `expired`.
- Switching accounts and signing out reset all user-scoped Cubits, caches and the push token registration.
- `reauthentication_required` errors open the re-authentication sheet and retry the original action after success.

## 14. Authorization in the app

`GET /me/capabilities` (mock or remote) per scope drives what the UI shows (for example the staff check-in entry). Capabilities are cached per account and scope and cleared on switch and sign-out. A `403`/`404` from the data source always wins.

## 15. Caching and offline

- Read-through cache for event detail, sessions, speakers, personal schedule, registration QR payload (storage technology decided in Phase 1; Q-19).
- Cache keys include account ID, event ID and data source mode (mock and api caches never mix).
- Writes require connectivity (no offline queue in MVP) unless Q-19 says otherwise.

## 16. Shared widgets

`design_system/` holds branded, business-agnostic components. Feature-specific composites (for example `SessionCard`) live in the owning feature and are exported only if needed elsewhere. See [design_system.md](design_system.md).

## 17. Client-specific extensions

Only through the workflow registry ([extension_architecture.md](extension_architecture.md)). Shared code never checks `clientId`; the import-boundary check flags `clientId` identifiers outside `core/config` and `core/logging` (rule `no-client-id-checks`, ADR-046). Custom workflows also need mock behavior for any API they use.

## 18. Dependencies

Versions approved and added in Phase 1 step 2 (2026-12-15). `pubspec.yaml` uses caret ranges; the committed `pubspec.lock` pins exact versions.

| Purpose | Package | Range (locked) | Status |
|---------|---------|----------------|--------|
| State management | `flutter_bloc` | `^9.1.3` (9.1.3; `bloc` 9.2.3) | Added (step 2) |
| Routing | `go_router` | `^18.2.1` (18.2.1) | Added (step 2) |
| HTTP | `dio` | `^5.11.1` (5.11.1) | Added (step 2) |
| DI | `get_it` | `^9.3.0` (9.3.0) | Added (step 2) |
| Models (runtime) | `freezed_annotation`, `json_annotation` | `^3.1.0` (3.1.0), `^4.12.0` (4.12.0) | Added (step 2) |
| Models (dev) | `build_runner`, `freezed`, `json_serializable` | `^2.17.1` (2.17.1), `^4.0.3` (4.0.3), `^6.15.2` (6.15.2) | Added (step 2) |
| Testing (dev) | `bloc_test`, `mocktail` | `^10.0.2` (10.0.2), `^1.0.5` (1.0.5) | Added (step 2) |
| Architecture checks (dev) | `analyzer` | `^14.7.0` (14.7.0) | Added (step 2, ADR-046) |
| `client_config` package (runtime) | `freezed_annotation`, `json_annotation` | same ranges as the app (shared lockfile) | Added (step 3A) |
| `client_config` package (dev) | `build_runner`, `freezed`, `json_serializable`, `test`, `json_schema` | same generator ranges; `test` `^1.32.0` (1.32.0); `json_schema` `^5.2.2` (5.2.2; used only by tests to check the generated JSON Schema, Draft 2020-12) | Added (step 3A) |
| HTTP test adapter | `http_mock_adapter` or a custom Dio `HttpClientAdapter` | — | Deferred to step 5 |
| Secure storage | `flutter_secure_storage` | — | Proposed (ADR-026); step 5 |
| Localization | `flutter_localizations`, `intl` | — | Proposed |
| Push | depends on Q-10 | — | Open |
| Crash reporting | depends on Q-20 | — | Open |
| Local cache | depends on Q-19 | — | Open |

- `equatable` is not used: Freezed provides value equality.
- `client_config` is pure Dart: no Flutter dependency, so the CLI can use it. `json_schema` is a development dependency only; the app and CLI validate with the Dart validator, never a JSON Schema engine.
- Compatibility with Flutter 3.50.2 / Dart 3.14.2 was verified before adding. `package:flutter/material.dart` is deprecated in favor of `material_ui`; `go_router` 18 imports `material_ui` and `cupertino_ui`, and `flutter_bloc` uses only `flutter/widgets.dart`, so no package pulls in the deprecated library.
- Freezed 4 no longer accepts `final` inside constructor parameters (a Dart 3.13 language change).
- The mock layer requires no additional dependencies. The import-boundary checker (ADR-046) uses the analyzer parser; generated code is committed and checked (ADR-047).
