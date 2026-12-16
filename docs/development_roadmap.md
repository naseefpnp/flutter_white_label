# Development Roadmap — Flutter Frontend and Build Tooling

Status: **Draft for review (revised 2026-12-15)** · Owner topic: phase sequence and exit criteria for this repository

**Scope:** Flutter app (both modes), mock data layer, API-ready remote data sources, client configuration and the build CLI. **The backend is a separate project and is not a prerequisite for any phase below.** Every feature is demonstrable with mock data before real API integration.

Durations are not estimated (team capacity unknown). Each phase ends with a review gate.

## Phase 0 — Requirements, architecture and API contracts (this phase)

Exit: documents approved; Phase 1 blocking questions answered ([phase_0_review.md](phase_0_review.md)).

## Phase 1 — Application foundation and configuration engine

Builds on the existing Flutter project in place (no restructuring). Steps 0–1 come first, in this order.

0. **Version control: completed** (ADR-044). The git repository, branch `main`, GitHub remote `origin` and initial commits already exist and `main` is pushed. No initialization work remains. The planned `.gitignore` additions (generated assets and code, native generated files, `build_output/`, credential patterns) are added in the step that first produces those files (steps 3–7).
1. **Remove unused platform targets** (ADR-011, approved): delete `web/`, `windows/`, `linux/`, `macos/`, remove their exclusions from `analysis_options.yaml`, confirm Android and iOS still build. Committed separately for traceability.
2. **Dependencies, linting and import boundaries** (decisions approved 2026-12-15): ADR-009 packages and test libraries with pinned versions ([mobile_architecture.md §18](mobile_architecture.md#18-dependencies)); `flutter_lints` plus an explicit stricter rule set and strict analyzer modes; formatter settings; the import-boundary checker and architecture tests (ADR-041, ADR-046: production closure excludes mock code, mock-side files only from the mock side, no Dio/data sources/mock in presentation, no `clientId` checks); committed generated code with a consistency check (ADR-047). The workflow-registrant rule is deferred until the workflow registry exists (ADR-029). `flutter_secure_storage` (ADR-026, still Proposed) and the HTTP test adapter are deferred to step 5 (both now exist there: `flutter_secure_storage` was added under the approved step 5 instruction while ADR-026 remains Proposed, and the HTTP test adapter is a custom `FakeHttpAdapter` with no new package). No entrypoints or `lib/` architecture folders are created in this step.
3. `packages/client_config` (ADR-010 with pub workspace, ADR-033; split at the step 3 review, decisions D1–D12):
   - **3A — package and structural contract:** pub workspace; pure-Dart package; central keys (14 API module keys, feature keys, environments, destinations, interim workflow IDs); Freezed models and JSON serialization for schema 1.0 (including `build.demo`, ADR-039); structural and content validation reporting every issue with its JSON path; schema version gate; JSON Schema (Draft 2020-12) generated from the Dart description and committed as `schemas/client-config/1.0.json`; package tests including JSON Schema agreement and explicit format tests; generated-code check extended to workspace members (ADR-047).
   - **3B — semantics and resolution:** cross-field rules (mode-dependent fields, features, navigation, workflows, localization, demo identity, contrast); environment rules and all mixed-mode rules (ADR-042: production always `api`, production and demo overrides rejected); defaults; deterministic environment resolution and the resolved `RuntimeConfig` with its validation (ADR-028); entrypoint/variant selection calculation; comprehensive tests.
4. App foundation (sequencing note: runtime configuration loading needs a `runtime_config.json` before the CLI exists in step 7, so this step commits a development file produced from a sample client through `client_config`; ADR-028): **two entrypoints** (`lib/main.dart` production variant with startup assertion, `lib/main_mock.dart` mock variant) (ADR-041), startup sequence, config loading and error screen, DI with `DataSourcePolicy`, router with mode shells and guards, blocking screens.
   - **Status: implemented in checkpoints 1–8 and committed** (branch `phase-1/step-4-app-foundation`). What exists:
     - Startup ([mobile_architecture.md §9](mobile_architecture.md#9-application-initialization)): `assets/generated/runtime_config.json` loaded as bytes (a leading BOM is kept, so it is rejected), validated by `parseRuntimeConfig`, then the symmetric variant check (production rejects any `mock` module; mock rejects an all-`api` configuration). Any failure shows the configuration error app before DI.
     - Foundation services in `get_it`: `RuntimeConfig`, `DataSourcePolicy`, `AppScope`, `BlockingCubit`. The mock entrypoint's mock-registration seam is empty until step 6.
     - Router ([mobile_architecture.md §11](mobile_architecture.md#11-routing-gorouter)): mode shells from `navigation.items`, the organization-mode event context under `/events/:eventId` from `navigation.eventShell`, feature and mode guards, a no-op authentication guard, and the blocking gate with the `/blocked` route.
     - Blocking states (app disabled, update required, maintenance) and their screens; nothing activates them yet. The persistent "DEMO" indicator in the mock variant. All pages are placeholders.
   - **Development runtime file:** `assets/generated/runtime_config.json` is generated from `clients/dev-sandbox/client.json` by `tool/generate_dev_runtime_config.dart` and is committed as approved. No `.gitignore` entry is added for it; ignoring generated configuration is decided with the CLI in step 7.
   - **Deferred:** networking, `Result`/`AppFailure` and the mapping of API errors (including `426` and the `maintenance` code) to blocking states → step 5 (step 5 maps all of them and blocks only on the `app_version_unsupported` and `client_app_disabled` codes; activating maintenance comes with the bootstrap in step 6); mock engine, bootstrap data sources and repository, maintenance retry, sentinel marker → step 6; CLI, generated configuration and assets, native parametrization, sentinel scan → step 7. Open items recorded at step 4 are listed in [mobile_architecture.md §11.1](mobile_architecture.md#111-blocking-states-phase-1-step-4).
5. Core data layer: `Result`/`AppFailure`, `ApiException`, `ApiResponseParser`, `PageResult`, Dio client and interceptors, `TokenStore`, `SessionReader`, `SessionRefreshCoordinator`, `AuthenticatedExecutor`, error mapper. Adds `flutter_secure_storage` (added under the approved step 5 instruction; ADR-026 remains Proposed) and the HTTP test adapter for remote data source and parity tests.
   - **Status: checkpoints 1–6 implemented and checkpoint 7 (documentation) completed; not yet committed.** What exists ([mobile_architecture.md §8](mobile_architecture.md#8-networking-core-corenetwork-coreauth_session-coreerrors)):
     - Errors (checkpoints 1–2): `Result`, the sealed `AppFailure` hierarchy, the `DataSourceException` family (`ApiException`, `NetworkException`, `UnexpectedResponseException`), `ProblemDetails`, `ApiResponseParser`, `PageResult` and the stateless `ErrorMapper`.
     - Networking (checkpoint 3): `ApiConfig`, the API `Dio` with origin guard, common headers, access token and path-free logging interceptors, and `ApiClient` with path validation and cancellation. No automatic retries. `package_info_plus` supplies `X-App-Version`.
     - Secure storage and device identity (checkpoint 4): `flutter_secure_storage` behind `SecureKeyValueStore`, `AuthTokens`, `TokenStore`/`SecureTokenStore` with sessions bound to environment and API base URL, and `SecureDeviceIdProvider`.
     - Session (checkpoint 5): `SessionController`/`SessionReader`, `SessionRefreshCoordinator`, `RemoteTokenRefresher`, `AuthenticatedExecutor`, `RepositoryGuard` and `GlobalFailureHandler` (blocks only on `app_version_unsupported` and `client_app_disabled`).
     - DI and startup (checkpoint 6): error handling in every configuration; network and session services only when a module uses the API; one session restore at startup; the `PlatformServices` test seam ([mobile_architecture.md §9](mobile_architecture.md#9-application-initialization)).
     - Import boundaries: `secure-storage-confined`, `mock-no-real-credentials`, `mock-datasource-no-credentials` and `features-no-session-internals`, using the checker's new `allowed` exemptions.
     - Tests: the custom `FakeHttpAdapter` and the other helpers in `test/support` ([testing_strategy.md §2.5](testing_strategy.md#25-core-networking-and-session-tests)).
   - **Deferred:** mock token store and refresher, mock engine, bootstrap call and blocking driven by bootstrap (including maintenance) → step 6; feature repositories and remote data sources, the upload `Dio`, automatic retries, ETag and `Idempotency-Key` handling → feature phases; authentication UI and the public session-activation API → Phase 3 (not decided); clearing Keychain tokens after a reinstall (ADR-026) → unresolved; certificate pinning → Q-17.
6. Mock engine (`lib/mock`): store, clock, latency, scenarios, failure injection, control panel, registrations, sentinel marker; app bootstrap mock and remote data sources with parity tests.
7. `tools/wl_cli`: `doctor`, `validate` (including the import-graph check), `prepare`, `run`, `clean`, `build` (Android first) with variant selection, demo identity and the post-build ID and sentinel verification; one-time native parametrization (ADR-030); test clients `dev-sandbox`, `test-event`, `test-org` (two client applications of the same organization, exercising ADR-045).

**Demo:** both test clients launch in mock mode with their own branding, name and icon. A production-variant build of a test client passes the import-graph and sentinel checks. Invalid configuration or a forbidden mixed-mode configuration fails the build.

## Phase 2 — Design system

Prerequisite: design process steps 1–5 ([design_system.md](design_system.md#7-design-process-before-implementation)).

1. Tokens, theme builder, components, state views (loading, empty, error, offline, partial).
2. Golden tests with three test brands and text scaling; accessibility checks.
3. iOS build path in the CLI.

**Demo:** component catalog screen (debug only) under each test brand.

## Phase 3 — Authentication and profile

1. Authentication feature: realm choice, OTP sign-in and sign-up, password sign-in (if Q-26), forgot password and recovery, session expiry handling, logout, re-authentication.
2. Profile: view/edit, identities, account deletion, capabilities.
3. Linked accounts and account switching (can be 3b if Q-31/Q-32 pending).

**Demo:** all flows with seeded mock accounts, including `short_session` expiry and linking/switching.

## Phase 4 — Organization context, events and dashboards

1. Organizations: organization profile, memberships, announcements, invitations.
2. Events: event directory (filters, pagination), my events, event details (`eventDetails.standard`).
3. Dashboards: `dashboard.event_standard`, `dashboard.organization_standard`.
4. Event scope and mode reuse verified in both test clients.

**Demo:** full navigation of both modes with mock data.

## Phase 5 — Sessions and speakers

Sessions (filters, day picker, personal schedule with optimistic updates, ETag handling in remote source), speakers, speaker sessions.

## Phase 6 — Registration and certificates

Registration types, server-defined dynamic forms, submission, my registrations, QR display, cancellation, `registration.approval_required`; staff check-in if Q-05 confirms. Certificates list, detail, download, verification. Files service (uploads for registration attachments and avatar).

## Phase 7 — Notifications

Inbox, unread badge, preferences, mock push service; real push integration once Q-10 is decided.

## Phase 8 — Provisional modules: CME, membership, community

Built against the provisional contracts with mock data, so UI work is not blocked; contracts revised when Q-13, Q-12 and Q-09 are answered. Community includes reporting, blocking and moderation (store requirements).

## Phase 9 — Client-specific extensions

First approved custom workflow end to end (contract update, mock behavior, workflow, tests, registrant inclusion), validating the extension process.

## Phase 10 — Client preview and API integration readiness

1. Pilot client configuration and assets; demo builds for client preview (distribution Q-48).
2. Remote data source contract tests complete for all modules (mocked HTTP + parity tests).
3. API integration checklist per module, ready for when the backend reaches staging.

## Later — API integration (depends on the separate backend)

Per module, when the backend implements a contract on staging (contract status `Implemented`): verify with the contract verification suite (status `Verified`) → switch the module via `dataSourceOverrides` in `development`/`staging`, respecting the dependency-group rules (identity group first) → when all modules are verified, set `production` to `api` → store release process (accounts and signing Q-44, store policy R-01). No UI or Cubit rewrites are expected.

## Later — CI/CD

Per [build_generation_specification.md §13](build_generation_specification.md#13-cicd-integration-future-phase) (Q-46).

## Dependency summary

```mermaid
flowchart LR
  P0[0 Architecture & contracts] --> P1[1 Foundation & config engine]
  P1 --> P2[2 Design system]
  P1 --> P3[3 Auth & profile]
  P2 --> P3
  P3 --> P4[4 Organizations, events, dashboards]
  P4 --> P5[5 Sessions & speakers]
  P4 --> P6[6 Registration & certificates]
  P3 --> P7[7 Notifications]
  P4 --> P8[8 CME, membership, community]
  P6 --> P9[9 Custom workflow]
  P5 & P6 & P7 & P8 & P9 --> P10[10 Client preview & integration readiness]
  P10 -.backend available.-> INT[API integration]
```

Phases 5–8 can run in parallel once Phase 4 is done, depending on team size.
