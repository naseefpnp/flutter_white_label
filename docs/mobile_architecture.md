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
│   ├── network/                     # ApiConfig, API Dio, interceptors, ApiClient, ApiResponseParser, DataSourceException types, RequestContext, device ID
│   ├── auth_session/                # AuthTokens, token store, SessionController/SessionReader, SessionRefreshCoordinator, AuthenticatedExecutor
│   ├── files/                       # upload service (api/files.md)
│   ├── push/                        # push abstraction (provider pending Q-10; mock implementation)
│   ├── errors/                      # Result, AppFailure hierarchy, ErrorMapper, RepositoryGuard, GlobalFailureHandler
│   ├── models/                      # shared models: MediaAsset, ScopeRef, PageResult, PageInfo
│   ├── scope/                       # AppScope, EventScope
│   ├── blocking/                    # BlockingState, BlockingCubit: app disabled, update required, maintenance (§11.1)
│   ├── entitlements/                # config features ∩ server modules
│   ├── storage/                     # SecureKeyValueStore (only importer of flutter_secure_storage); local cache later
│   ├── time/                        # Clock (SystemClock; tests use a fake clock)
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

- Both implementations return the same model types and throw the **same exception types**: the sealed `DataSourceException` family in `core/network/data_source_exception.dart` (implemented in Phase 1 step 5):
  - `ApiException { int status; String? code; String? detail; String? requestId; Map<String, List<FieldError>> fieldErrors; Duration? retryAfter; }`: an error response. `code` is null when the body has no problem details (for example an HTML error page);
  - `NetworkException(kind)`: no usable response. `NetworkErrorKind`: `connection`, `connectionTimeout`, `sendTimeout`, `receiveTimeout` (retryable), `badCertificate`, `other` (not retryable);
  - `UnexpectedResponseException`: a response that does not match the contract (for example a `2xx` body that is not JSON or lacks the `data` envelope).
- Cancellation by the caller is `RequestCancelledException` (`core/network/api_client.dart`). It is deliberately not a `DataSourceException`, so it is never mapped to a failure.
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

Features use the session only through `SessionReader` and `SessionState` (read-only state) and `AuthenticatedExecutor`. `AuthTokens`, `SessionController`, the token stores, refresh and the access-token source stay inside `core/auth_session` (rule `features-no-session-internals`, Phase 1 step 5).

## 5. Layer responsibilities

| Layer | Responsibilities | Must not |
|-------|------------------|----------|
| Remote data source | Build requests (paths, query, body), call `ApiClient` (the only code that uses Dio), parse envelope with `ApiResponseParser`; failures surface as `DataSourceException` (§4.2) | Hold state, contain business rules, catch and hide errors |
| Mock data source | Simulate the API: read/write mock store, apply filters/sort/pagination, validate input, apply scenario errors and latency, parse fixtures through the same `fromJson` | Use the network, return types other than the contract models |
| Repository | Call the data source through `AuthenticatedExecutor` (calls that use the session) or `RepositoryGuard`, which map `DataSourceException` to `AppFailure` and return `Result<T>`; apply scope (event ID), local caching | Know which data source is active, touch widgets |
| Cubit/BLoC | Screen and flow state, orchestration, optimistic updates, validation feedback | Call Dio or data sources, read config files, check `clientId` or data source mode |
| Screen/widget | Render state, dispatch intents, use design-system components | Call repositories, make authorization decisions beyond showing/hiding by capabilities |
| Workflow | Compose screens and Cubits into an approved flow variant | Bypass repositories |

`Result<T>` is a small sealed type in `core/errors` (`Success<T>` holding the value, `Failure<T>` holding an `AppFailure`); no functional-programming dependency. Only `DataSourceException` becomes a `Failure`: cancellation (`RequestCancelledException`) and programming errors (for example `StateError`, `ArgumentError`) propagate unchanged (Phase 1 step 5).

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

In an all-mock configuration, no Dio client for the API is registered. Any accidental remote call fails immediately instead of reaching a network. Implemented in Phase 1 step 5: the network and session services are registered only when at least one module uses the API (§9), so an all-mock configuration also has no secure store, token store or session services and never touches secure storage. The memory-only mock token store comes with the mock engine in step 6.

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

## 8. Networking core (`core/network`, `core/auth_session`, `core/errors`)

**Implemented in Phase 1 step 5** (checkpoints 1–6, not yet committed). The behavior follows [api_contract.md](api_contract.md) and [api/authentication.md](api/authentication.md), which are unchanged.

| Responsibility | Component |
|----------------|-----------|
| API endpoint configuration | `ApiConfig` from `runtime.api.baseUrl`: absolute `https` with a host; no whitespace, credentials, query, fragment or empty path segment (a violation is a `StateError`, which startup turns into a startup failure). Trailing `/` removed and `/v1` appended exactly once; an existing base path and the port are kept. Fixed timeouts: connect 10 s, send 30 s, receive 30 s |
| Dio client | `createApiDio`: one `Dio` for the API, used only by `ApiClient`. Responses are read as bytes; only `2xx` is success; redirects are not followed |
| Interceptors (in order) | `ApiOriginGuardInterceptor` (refuses any final URL outside `{apiBaseUrl}/v1` with a `StateError` that never contains the URL) → `RequestHeadersInterceptor` → `AccessTokenInterceptor` → `ApiLoggingInterceptor` (only when a log sink is given) |
| Headers | `RequestContext`: `X-Client-App`, `X-App-Version` (installed version through `package_info_plus`), `X-Device-Id`, `X-Platform`, `Accept-Language` (device locale) and a new ULID `X-Request-Id` for every request. `Authorization: Bearer …` comes from `AccessTokenSource` when each request is sent, so a retry carries the current token; a request sent with `attachAccessToken: false` (the token refresh) has none |
| Device ID | `SecureDeviceIdProvider`: a random UUID v4 from `Random.secure()`, kept in secure storage under `wl.device.id` and loaded once per process. A read failure gives an in-memory ID for this process and writes nothing; if writing a new ID fails, it is still used for this process; an invalid stored value is replaced |
| Request client | `ApiClient` (`get`, `post`, `put`, `patch`, `delete`) returns the decoded JSON, or null for `204`. The path is validated before anything is sent: it must start with `/` and may not contain `//`, a trailing `/`, a query, fragment, backslash, whitespace or control character, a `.` or `..` segment (also percent-encoded), an encoded `/` or `\`, or broken percent-encoding. An unsafe path is an `ArgumentError` whose message never repeats the path |
| Error conversion | In `ApiClient`: non-`2xx` → `ApiException` (problem details, or only the status with a null code); a `2xx` body that is not JSON → `UnexpectedResponseException`; no usable response → `NetworkException(kind)`; cancellation through `ApiCancelToken` → `RequestCancelledException`. An error thrown by an interceptor or provider is rethrown unchanged. Dio reports that this setup makes impossible (transform timeout, unknown error without a cause, bad response without a response) become a `StateError`, never a retryable failure |
| Response parsing | `ApiResponseParser.decodeJson`, `.single` and `.page` (envelope `{data}`; `page` returns `PageResult`), `ProblemDetails`. A body that does not match → `UnexpectedResponseException` |
| Logging | `ApiLoggingInterceptor`: one line per request, `METHOD → outcome (ms) [requestId]`. Never the URL or path, headers, bodies or error messages. Enabled only in debug builds and the mock variant (`apiLoggingAllowed`) |
| Error mapping | `ErrorMapper` (stateless; `DataSourceException` → `AppFailure`, [api_contract.md §7.1](api_contract.md#71-common-error-codes)). A recognized code decides first, whatever the status: for example `maintenance` → `ServiceUnavailableFailure`, `client_app_unknown` → `AppConfigurationFailure`, `unauthenticated`, `auth_token_client_mismatch` and `refresh_token_invalid` → `SessionExpiredFailure`, `reauthentication_required` → `ReauthenticationRequiredFailure`, `client_app_disabled` → `AppDisabledFailure`, `app_version_unsupported` → `UpdateRequiredFailure`. Otherwise the status: `404`, `409`, `422`, `429`, `503`, other `5xx`; anything else → `UnexpectedFailure`. `NetworkException` → `NetworkFailure` (retryable as its kind); `UnexpectedResponseException` → `UnexpectedResponseFailure`. Every failure keeps code, status, detail and request ID |
| Global handling | `GlobalFailureHandler`, by code only, before mapping: `app_version_unsupported` → blocking state "update required", `client_app_disabled` → "app disabled", both without a store URL or message. `maintenance`, other `503`s and `client_app_unknown` do not block (§11.1) |
| Repository boundary | `RepositoryGuard.run`: a value → `Success`; a `DataSourceException` → global handling, then `ErrorMapper` → `Failure`. Nothing else is caught |
| Token storage | `TokenStore`, implemented by `SecureTokenStore` on `SecureKeyValueStore` (`FlutterSecureKeyValueStore`; Android `resetOnError` off, so undecryptable data is reported instead of erased). The session is one JSON entry under `wl.api.session`: `format`, the binding (environment and `{apiBaseUrl}/v1`), account ID and `AuthTokens` |
| Session state | `SessionController`, which implements the read-only `SessionReader`: `SessionUnknown` → `SessionActive(accountId, generation)` or `SessionSignedOut(none \| expired \| storageUnavailable)`. Every activation and token rotation starts a new generation; store operations run one at a time |
| Refresh | `SessionRefreshCoordinator` with `RemoteTokenRefresher` (`POST /auth/token/refresh`, [api/authentication.md §5.7](api/authentication.md)) |
| Request execution | `AuthenticatedExecutor` (below) |
| Secure storage dependency | `flutter_secure_storage` 11.2.0, added in step 5 under the approved step 5 instruction. ADR-026 is still **Proposed** |

**Stored sessions: storage layer and session layer.**

- *Storage layer* (`SecureTokenStore`) reports what it finds and never deletes on its own:
  - no entry → `NoStoredSession`;
  - an entry that is not in the expected format → `StoredSessionUnusable(malformed)`;
  - a session saved for another environment or API base URL → `StoredSessionUnusable(bindingMismatch)`;
  - a storage read failure → `TokenStorageUnavailable`; the stored data is left in place;
  - a failed write or clear throws `TokenStoreException`; it is never reported as success.
- *Session layer* (`SessionController`) decides when a stored session is cleared:
  - **restore** (once at startup, one read, no network request): a usable session → `SessionActive`; nothing stored → `SessionSignedOut(none)`; a malformed session or a binding mismatch → the stored session is **cleared**, then `SessionSignedOut(none)`; a storage read failure → `SessionSignedOut(storageUnavailable)`, and the stored data is kept;
  - **expiry**: the tokens are dropped from memory, the state becomes `SessionSignedOut(expired)` and the stored session is **cleared**. This happens when a refresh answers `refresh_token_invalid` or `auth_token_client_mismatch`, when the refresh token has already expired by the device clock, and when a request is rejected again after a refresh (below);
  - a failed clear or write is reported to the caller (`TokenStoreUpdate`); the in-memory state has already changed and stays changed.

**Refresh** (`SessionRefreshCoordinator`):

- Single flight per session generation: concurrent callers with the same generation share one request, and the tokens and generation change once. A caller whose generation is already outdated gets `RefreshAlreadyDone` without a request.
- A refresh token that has expired by the device clock ends the session without a request.
- `refresh_token_invalid` or `auth_token_client_mismatch` ends the session (stored session cleared, `SessionSignedOut(expired)`).
- A `401 unauthenticated` from the refresh endpoint is not a response the contract specifies: it is reported as an unexpected response (`UnexpectedResponseFailure`), and the session and stored tokens are kept.
- Any other failure (network, server, other codes, malformed response) is returned as that failure; the session is kept.
- New tokens are saved under a new generation. If the session was replaced or ended while the refresh ran, they are discarded.

**Request execution** (`AuthenticatedExecutor.run`; data source → executor → `GlobalFailureHandler` → `ErrorMapper`):

1. **Early refresh:** with an active session whose access token expires within 60 seconds (inclusive), the tokens are refreshed first. If that refresh fails for a reason that does not end the session while the access token has not yet expired, the call still goes ahead.
2. **`401 unauthenticated`:** not signed in → `SignInRequiredFailure`, no refresh; the session generation changed since the call was sent → one retry without refreshing; otherwise one refresh (shared with concurrent callers), then **one** retry.
3. Rejected again with `401 unauthenticated` after the tokens were replaced → the session ends (`SessionExpiredFailure`). There is never a second refresh or retry.
4. Every other `DataSourceException` (including `401 reauthentication_required`) goes to `RepositoryGuard` without a refresh. Cancellation and programming errors propagate.

The design (unchanged) has mock data sources run through the same executor, so both modes exercise the same session-expiry path (ADR-037). That becomes testable with the mock token store and the mock engine in step 6.

**Retries.** There are no automatic retries: apart from the single retry after a token refresh, no request is repeated. `AppFailure.isRetryable` only tells callers whether trying again may help (`ServerFailure`, `ServiceUnavailableFailure`, `RateLimitedFailure`, and `NetworkFailure` for connection and timeout kinds). Automatic retries with backoff (GETs only; POSTs only with idempotency keys) are **deferred**, not decided against.

**Deferred** (not implemented in step 5; no decision is taken here):

- the plain `Dio` for signed upload URLs (files service, Phase 6);
- automatic retries with backoff and `Idempotency-Key` handling (feature phases);
- ETag: sending `If-None-Match` and returning cached data on `304` (feature phases, for example sessions in Phase 5);
- the mock token store and refresher, the mock engine and mock registrations (step 6);
- the bootstrap call and blocking driven by bootstrap, including maintenance (step 6);
- the public API through which Phase 3 sign-in starts a session (§13; unresolved);
- clearing Keychain tokens left by a previous installation (ADR-026; unresolved);
- certificate pinning (Q-17).

The mock data sources do not need a network connection or Dio.

## 9. Application initialization

Target sequence of the complete app (Phase 1 steps 4 and 5 implement part of it; see below):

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
7. On success: create a new service locator and register the foundation services: `RuntimeConfig`, `DataSourcePolicy`, `AppScope` and `BlockingCubit`. After the step 5 services below, the mock entrypoint calls its mock-registration seam, which stays empty until step 6.
8. Build the app widget, which builds the router once (§11), with the persistent "DEMO" indicator in the mock variant (§7.6).

**Added in Phase 1 step 5** (not yet committed), after the foundation services:

1. Register error handling in every configuration: `GlobalFailureHandler` (on `BlockingCubit`) and `RepositoryGuard`.
2. If any module uses the API (`DataSourcePolicy.usesAnyApi`), register the network and session services (`registerNetworkServices`): `ApiConfig` and the secure store immediately; `RequestContext`, `Dio` (closed when the locator is reset) and `ApiClient` on first use; and the session services (`SessionController` as `SessionReader`, `AccessTokenSource`, `SessionRefreshCoordinator`, `AuthenticatedExecutor`) with a `SecureTokenStore` and a `RemoteTokenRefresher`. Registering reads no storage and sends no request. An all-mock configuration registers none of them and never touches secure storage.
3. If a `SessionController` is registered, restore the session (§8): one secure-storage read, no network request. A storage failure only signs out (`storageUnavailable`); startup continues.
4. Log the restore outcome category (never a token, the account ID, a storage key or a storage error message), only where configuration error details are shown: the mock variant and non-release builds.

A `StateError` while registering (possible only for a configuration that skipped validation) discards the locator and shows the configuration error app as an unexpected startup failure. Any other error, including during restore, is a programming error and propagates. Platform-backed services (secure storage factory, HTTP adapter, clock, app version) come from `PlatformServices` (`app/bootstrap/platform_services.dart`), which tests replace.

Not implemented yet: `MockBackend`, the mock token store and refresher, mock registrations and the bootstrap repository with its blocking results (step 6), the generated feature and workflow registrant, fonts and the theme built from branding tokens (Phase 2 and the feature phases). The app uses a neutral Material theme until then.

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

States in `core/blocking`: none, app disabled (optional message), update required (optional store URL) and maintenance (optional message). `BlockingCubit` holds the state and starts with none; nothing sets another state in step 4. From step 5, `GlobalFailureHandler` sets "update required" or "app disabled" when an API error with `app_version_unsupported` or `client_app_disabled` passes through `RepositoryGuard` or `AuthenticatedExecutor` (§8), without a store URL or message. The mechanism is implemented and tested, but no current feature repository or startup data call invokes it, so these blocking states are not yet triggered by the running application. The first callers may be introduced by step 6 bootstrap work or later feature phases. Nothing sets maintenance yet.

- **Precedence:** while a state other than none is active, every location (including deep links, typed URLs, event routes and unknown paths) redirects to `/blocked`, which is never redirected again. The router follows the cubit through a listenable gate (`refreshListenable`) and is not rebuilt.
- **Restoring:** the gate remembers the latest location the user tried to reach while blocked, in memory only (never persisted, never in a URL). When the state returns to none, `/blocked` redirects there once (or to `/`), and that location passes through all other guards again.
- **Screens** (basic Material until Phase 2; [design_system.md §4](design_system.md#4-navigation-patterns)): server messages are shown as plain text with neutral defaults. The update screen shows the store URL as selectable text only if it is a valid `https` URL. No screen has an action.
- The persistent "DEMO" indicator stays visible over the blocking screen in the mock variant (§7.6).

Application behavior recorded at the step 4 review. The API contract documents ([api/app_bootstrap.md](api/app_bootstrap.md), [api_contract.md](api_contract.md)) are **unchanged**; aligning their wording with these points needs the contract change procedure ([api_contract.md §11.4](api_contract.md#114-change-procedure)):

- **Store link:** opening the store URL and any fallback to a platform store search are deferred. They need a URL-launch capability (a new dependency and native configuration) that is not part of Phase 1. The app never constructs a store URL; the update screen stays informational.
- **Maintenance retry:** retrying means repeating the bootstrap request, so it needs the bootstrap repository (step 6) on the step 5 data layer. Until then the maintenance screen is informational.
- **HTTP 503:** a `503` response alone never activates the global blocking state; it is an ordinary, retryable failure. A response with the designated `maintenance` error code may activate the maintenance state. Step 5 defines where and how API errors are mapped (§8). **Step 5:** `maintenance`, like any other `503`, is mapped to a retryable `ServiceUnavailableFailure` and does not activate the maintenance state; activation comes with the bootstrap in step 6.
- **`client_app_unknown`:** not one of the blocking states above and not handled by the configuration error app. Its runtime handling (with a bootstrap `clientId` or `mode` mismatch) is a separate decision for steps 5 and 6. **Step 5:** it is mapped to `AppConfigurationFailure` only, with no global handling; the runtime handling remains open for step 6.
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
- **Core session (Phase 1 step 5):** the implemented state is `SessionState` in `core/auth_session` (`SessionUnknown`, `SessionActive(accountId, generation)`, `SessionSignedOut(none | expired | storageUnavailable)`), read through `SessionReader`. The `AuthSessionBloc` states above are Phase 3 presentation states built on it. Features cannot import `AuthTokens` or `SessionController` (rule `features-no-session-internals`), so starting a session after sign-in needs a narrow public session-activation API. Phase 3 designs it; it is not decided yet.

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

Versions approved and added in Phase 1 step 2 (2026-12-15), with the step 5 additions marked. `pubspec.yaml` uses caret ranges; the committed `pubspec.lock` pins exact versions.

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
| HTTP test adapter (dev) | none: custom `FakeHttpAdapter`, a Dio `HttpClientAdapter` in `test/support/fake_http_adapter.dart` | — (`http_mock_adapter` not added) | Implemented (step 5) |
| Secure storage | `flutter_secure_storage` | `^11.2.0` (11.2.0) | Added (step 5) under the approved step 5 instruction; ADR-026 remains Proposed |
| Installed app version | `package_info_plus` | `^10.2.2` (10.2.2) | Added (step 5) for `X-App-Version` |
| Localization | `flutter_localizations`, `intl` | — | Proposed |
| Push | depends on Q-10 | — | Open |
| Crash reporting | depends on Q-20 | — | Open |
| Local cache | depends on Q-19 | — | Open |

- `equatable` is not used: Freezed provides value equality.
- `client_config` is pure Dart: no Flutter dependency, so the CLI can use it. `json_schema` is a development dependency only; the app and CLI validate with the Dart validator, never a JSON Schema engine.
- Compatibility with Flutter 3.50.2 / Dart 3.14.2 was verified before adding. `package:flutter/material.dart` is deprecated in favor of `material_ui`; `go_router` 18 imports `material_ui` and `cupertino_ui`, and `flutter_bloc` uses only `flutter/widgets.dart`, so no package pulls in the deprecated library.
- Freezed 4 no longer accepts `final` inside constructor parameters (a Dart 3.13 language change).
- `flutter_secure_storage` is imported only by `lib/core/storage/secure_key_value_store.dart` (rule `secure-storage-confined`); the rest of the app uses `SecureKeyValueStore`. Both step 5 plugins bring transitive platform packages into `pubspec.lock`.
- The mock layer requires no additional dependencies. The import-boundary checker (ADR-046) uses the analyzer parser; generated code is committed and checked (ADR-047).
