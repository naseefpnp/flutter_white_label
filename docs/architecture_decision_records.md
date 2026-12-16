# Architecture Decision Records

Status: **Draft for review (revised 2026-12-15: Flutter-only scope; second revision 2026-12-15: Q-01, Q-04, Q-45 decided, `sessions` key confirmed, production isolation and contract lifecycle clarified; Phase 1 step 2: ADR-041 accepted, ADR-046 and ADR-047 added; Phase 1 step 3 review: ADR-010, ADR-028, ADR-033, ADR-039 and ADR-042 accepted; Phase 1 step 5: implementation notes added to ADR-026 and ADR-046, no status changes)** · Owner topic: decision status

Statuses:

- **Accepted** — approved by the product owner (Phase 0 brief or the 2026-12-15 scope revision). Must not change silently.
- **Accepted (amended)** — approved decision whose scope was explicitly changed by the 2026-12-15 revision.
- **Proposed** — recommendation; needs review and approval.
- **Open** — decision required (see [phase_0_review.md](phase_0_review.md)).
- **Transferred** — belongs to the separate backend project; kept here as a recommendation only.

## Index

| ADR | Title | Status |
|-----|-------|--------|
| 001 | Flutter and Dart for mobile | Accepted |
| 002 | Laravel REST API, modular monolith | Accepted (amended): separate backend project |
| 003 | MySQL, shared database, tenant-aware access | Accepted (amended): separate backend project |
| 004 | Two application modes; multiple apps per organization | Accepted |
| 005 | Shared and organization-specific identities with verified linking | Accepted (amended): app consumes, backend implements |
| 006 | JSON-driven configuration | Accepted |
| 007 | Dart CLI build generator, local first, CI/CD later | Accepted |
| 008 | Monorepo | Accepted (amended): Flutter app, CLI, packages, clients, docs; no backend |
| 009 | Flutter stack: feature-first + repository, Cubit/BLoC, GoRouter, Dio, get_it, Freezed/json_serializable | Accepted |
| 009a | Management dashboard deferred | Accepted |
| 034 | Repository is Flutter frontend + build tooling only | Accepted |
| 035 | Mock-first data layer with centralized mock/API selection | Accepted |
| 038 | Per-module API contract documents in `docs/api/` | Accepted |
| 011 | Android and iOS only; remove web, Windows, Linux, macOS targets in Phase 1 | Accepted (executed in Phase 1 step 1) |
| 040 | Internal feature key `sessions`; user-visible label configurable (e.g. "Agenda") | Accepted |
| 044 | Git version control before Phase 1 implementation (implemented: `main` branch, GitHub remote `origin`) | Accepted |
| 045 | Client application, organization and event are separate concepts; one organization, many client applications | Accepted |
| 041 | Separate production and mock entrypoints; import-graph exclusion of mock code | Accepted (2026-12-15) |
| 046 | Import-boundary enforcement by a reusable Dart checker run in the test suite | Accepted |
| 047 | Generated code (`*.g.dart`, `*.freezed.dart`) committed, with a consistency check | Accepted (extended to workspace members in Phase 1 step 3A) |
| 010 | Keep Flutter app at repository root; sibling folders; Dart pub workspace | Accepted (amended: pub workspace) |
| 028 | Runtime configuration bundled as a generated asset | Accepted (runtime loading in Phase 1 step 4) |
| 033 | Shared pure-Dart `client_config` package for app and CLI | Accepted |
| 039 | Demo environment and demo build identity (compile-time flag withdrawn); `build.demo` in schema 1.0 | Accepted |
| 042 | Mixed mock/API dependency groups and attached-mock behavior | Accepted |
| 014 | Application scope and tokens bound to client application | Proposed (API requirement + app behavior) |
| 015 | Bootstrap endpoint; API entitlements narrow JSON features | Proposed |
| 021 | Identity link model: star-shaped, no merge, single acting account | Proposed (API requirement + app behavior) |
| 025 | Markdown module docs are the contract source; OpenAPI optional later | Proposed (revised) |
| 026 | `flutter_secure_storage` for tokens | Proposed |
| 027 | SVG logo support | Open |
| 029 | Workflow registry with generated, selective registrant | Proposed |
| 030 | Native parametrization via generated, gitignored files | Proposed |
| 031 | Launcher icon and splash generation tooling | Open |
| 032 | RFC 9457 problem details with stable error codes | Proposed |
| 036 | One Freezed model set per module, shared by mock and remote | Proposed |
| 037 | Mock backend engine design | Proposed |
| 043 | API contract lifecycle, roles and change classification | Proposed |
| 012, 013, 020, 022, 023, 024 | Backend structure, tenant keys, tokens, RBAC, Redis, identifiers | Transferred |

## Accepted

**ADR-001 Flutter and Dart.** One codebase for Android and iOS.

**ADR-002 Laravel REST API (amended).** The brief chose a new Laravel REST API as a modular monolith. On 2026-12-15 the product owner moved the backend to a **separate project**. This repository neither creates nor maintains it. The decision is recorded for context; the backend project owns it.

**ADR-003 MySQL shared database (amended).** Same as ADR-002: owned by the backend project. Its isolation consequences are preserved as API requirements in [backend_integration_requirements.md](backend_integration_requirements.md).

**ADR-004 Two modes; multiple apps per organization.** Both modes in this repository, using the same features.

**ADR-005 Identities (amended).** Realms, linking and switching are consumed by the app and simulated by mocks; implemented by the backend ([authentication_and_identity.md](authentication_and_identity.md)).

**ADR-006 JSON-driven configuration.** Data only, typed, versioned, no secrets, no code ([configuration_specification.md](configuration_specification.md)).

**ADR-007 Dart CLI, local first.** ([build_generation_specification.md](build_generation_specification.md)).

**ADR-008 Monorepo (amended).** This repository contains the Flutter app, the build CLI, shared Dart packages, client configurations and docs. The backend lives elsewhere.

**ADR-009 Flutter stack.** As listed. Cubit preferred; BLoC where event semantics help.

**ADR-009a Dashboard deferred.** Data administration is the backend project's concern (Q-03).

**ADR-034 Flutter-only repository.** No backend code, database, migrations, API implementation, backend auth, queues or deployment in this repository. API contracts are documented here.

**ADR-035 Mock-first data layer.** Every module has a data source interface with a mock and a remote implementation returning the same models; DI selects one implementation from central configuration. Mock mode is the default during development and remains maintained for demos, tests, previews and offline development. Details: [mobile_architecture.md §6–7](mobile_architecture.md#6-mock-data-sources).

**ADR-011 Android and iOS only (Accepted 2026-12-15, Q-04).** The initial product targets Android and iOS. Removing `web/`, `windows/`, `linux/`, `macos/` (and their exclusions in `analysis_options.yaml`, and generated plugin registrants for those platforms) is an approved **Phase 1** action. Nothing is removed during Phase 0. **Executed in Phase 1 step 1 (2026-12-15):** the four folders (including their generated plugin registrants) and their analyzer exclusions were removed; `.metadata` was left unedited. Re-adding a platform later is possible with `flutter create --platforms`.

**ADR-040 `sessions` feature key (Accepted 2026-12-15).** The internal feature key, navigation destination, API module, Flutter feature folder and permission prefix are `sessions`. The user-visible label is set per client in `navigation.items[].label` and may remain "Agenda".

**ADR-044 Git version control (Accepted 2026-12-15, Q-45).**

- *Original decision:* the project uses git. A local repository is initialized before any Phase 1 implementation; a remote is not required initially. The initial commit contains the existing Flutter scaffold unchanged plus `docs/`. Rationale (still applies): traceability of every change, separate commits for each Phase 1 step, and build metadata that records the commit; production-variant builds require a git working tree.
- *Implementation status (2026-12-15):* **completed by the project owner**, going beyond the original minimum. The local repository is initialized with branch `main`, the GitHub remote `origin` is configured, the initial commits exist and `main` is pushed and tracks `origin/main`. The "no remote initially" allowance is therefore superseded by the actual setup; the decision itself is unchanged. Git initialization is no longer a pending task.

**ADR-045 Client application ≠ organization (Accepted 2026-12-15, Q-01).** Client applications, organizations and events are separate concepts with separate identifiers. One organization can own multiple client applications (one organization app and any number of event apps). Each client application has its own `client.id`, configuration directory, store identity and build.

**ADR-038 Per-module API docs.** Each module has a document in `docs/api/` following a fixed template; [api_contract.md](api_contract.md) holds shared conventions. All contracts are labeled proposed until the backend implements and verifies them.

**ADR-041 Production/mock entrypoint separation (Accepted 2026-12-15, Phase 1 step 2 review).**

- **Context:** Production builds must not contain or expose mock data sources, seeded accounts or mock controls. Relying on tree-shaking of constant-false branches is optimizer behavior that a single stray reference defeats.
- **Decision:** Two entrypoints. `lib/main.dart` (production variant) never imports, directly or transitively, `lib/mock/**`, `lib/main_mock.dart` or any `*_mock_datasource.dart`. `lib/main_mock.dart` adds mock registrations that override remote ones. Guarantees: the import-boundary rules and the import-graph closure check of the import-boundary checker (ADR-046; authoritative, reused by the CLI), a startup assertion in the production entrypoint, and a post-build sentinel scan as a backstop. `production` can only build the production variant.
- **Clarification at acceptance:** the *mock side* is `lib/mock/**`, `lib/main_mock.dart` and every `*_mock_datasource.dart`. Mock data source files live in feature folders and may import `lib/mock/**`; no other file under `lib/` may import mock-side files (for example, a feature's registration file must not import its mock data source). `test/**` is not restricted.
- **Implementation status:** the import rules and the closure check of `lib/main.dart` are enforced from Phase 1 step 2. Phase 1 step 4 implements the two entrypoints and the startup assertion, as a symmetric variant check before any service is registered: the production entrypoint rejects a bundled configuration in which any module resolves to `mock`, and the mock entrypoint rejects one in which every module resolves to `api`; either case shows the configuration error screen. The sentinel marker (step 6) and the post-build sentinel scan (step 7) remain future work.
- **Trade-offs:** Two entrypoints to maintain and checks to build. In return, exclusion is structural and verifiable, not optimizer-dependent. The sentinel scan detects inclusion but cannot prove absence alone.

**ADR-046 Import-boundary enforcement by a reusable Dart checker (Accepted 2026-12-15).**

- **Decision:** Import boundaries are enforced by a self-contained Dart checker in `tool/import_boundaries/` (only `dart:io` and the analyzer parser, `analyzer` as a dev dependency). It runs in the test suite (`test/architecture/import_boundaries_test.dart`) and from the command line (`dart run tool/check_import_boundaries.dart`). It is the **authoritative** check for ADR-041.
- **Behavior:** it builds the dependency graph syntactically and follows imports, exports, every URI of conditional imports and exports, and part files, transitively. It fails safely: an unresolvable URI, an unknown package, a missing file (including a missing generated part), a URI escaping the project, a path whose letter case differs from the file system (which a case-insensitive file system would still compile), a symbolic link under `lib/` and a syntax error are violations, never skipped. Every file under `lib/` is checked, not only files reachable from an entrypoint.
- **Rules** (`tool/import_boundaries/project_rules.dart`): `production-excludes-mock` (closure of `lib/main.dart`), `mock-imports-only-from-mock-side`, `presentation-no-data-access` (no `package:dio`, data sources or `lib/mock` from `lib/features/*/presentation/**`), `no-client-id-checks` (no `clientId` identifier outside `lib/core/config/**` and `lib/core/logging/**`; comments and strings ignored). The workflow-registrant rule is added when the workflow registry is implemented (ADR-029).
- **Reuse:** the checker's API takes a project root and a rule list and returns violations. It moves into a workspace package unchanged (ADR-010, accepted) when the build CLI is implemented, and the CLI (`wl validate`) calls the same API.
- **Alternatives:** an analyzer-plugin lint or `custom_lint` rules. Either may be added later for in-editor feedback, but neither replaces this check as the authority.
- **Trade-offs and limits:** violations appear in test runs, not as editor warnings. The analysis is syntactic, so all conditional-import branches count as reachable (conservative). `no-client-id-checks` matches the `clientId` identifier only; branching on the client application through other expressions is a code-review concern. Until CI exists, enforcement depends on running `flutter test` before each commit.
- **Implementation status (Phase 1 step 5):** the decision is unchanged. An `ImportRule` may now list `allowed` targets that are exempt from its `forbidden` patterns. Four rules were added: `secure-storage-confined` (only `lib/core/storage/**` imports `flutter_secure_storage`), `mock-no-real-credentials` (the mock side imports no Dio, secure storage, `core/network` apart from `data_source_exception.dart`, `core/storage`, secure token store or remote token refresher), `mock-datasource-no-credentials` (mock data sources use only `session_reader.dart` and `session_state.dart` from `core/auth_session`) and `features-no-session-internals` (features use only `session_reader.dart`, `session_state.dart` and `authenticated_executor.dart` from `core/auth_session`). The checker's self-tests cover the exemptions.

**ADR-047 Generated code is committed and checked (Accepted 2026-12-15).**

- **Decision:** `*.g.dart` and `*.freezed.dart` files are committed. They are excluded from analysis. `dart run tool/check_generated.dart [--require-committed]` regenerates all outputs from scratch in a temporary copy (using exactly the committed lockfile) and compares `lib/`, `test/` and `tool/`. It reports **missing**, **stale** (with a diff) and **orphaned** generated files; with `--require-committed` it also reports generated files with uncommitted changes or untracked. It never modifies, restores or deletes working-tree files; fixing is a deliberate developer action. Exit codes: 0 consistent, 1 differences, 2 the check could not run (for example a missing tool, an outdated lockfile or a symbolic link).
- **Alternatives:** gitignore generated files and run `build_runner` in every build and clone.
- **Trade-offs:** generated changes are visible in review and builds do not depend on running the generator, at the cost of larger diffs and a check that takes about 20 seconds. Path dependencies are rejected by the check until it is extended for them.
- **Extension (Phase 1 step 3A, pub workspace per ADR-010):** the check reads the `workspace:` members from the root `pubspec.yaml`, copies each member (its `pubspec.yaml`, `analysis_options.yaml`, `build.yaml` and non-generated `lib/`, `test/`, `tool/` sources) next to the root copy, resolves once at the root with `--offline --enforce-lockfile`, runs `build_runner` in the root and in every member, and compares generated files in every package. The existing guarantees are unchanged and tightened: the working tree is never modified; a symbolic link anywhere in a copied source tree, on a member path or as a copied pubspec/config file aborts with exit 2; a `workspace:` block in any form other than a block list of plain relative paths, a member that is absolute, contains `.`/`..`/empty segments or glob characters, lies inside `lib/`, `test/`, `tool/` or `build/`, is missing, or lacks `resolution: workspace` aborts with exit 2 (a member is never silently skipped); `path:` dependencies in the root or any member still abort. Unit tests: `test/architecture/generated_code_workspace_test.dart`.

**ADR-010 Repository layout with a Dart pub workspace (Accepted 2026-12-15, amended at the Phase 1 step 3 review).**

- **Context:** The product owner requires the existing Flutter project to stay where it is. The original proposal to move it to `apps/mobile` is withdrawn.
- **Decision:** Keep the app at the repository root. Add sibling folders `packages/client_config/`, `tools/wl_cli/`, `clients/` and `schemas/` as implementation needs them. **Amendment:** the root `pubspec.yaml` declares a Dart pub workspace (`workspace:`); every package under `packages/` and `tools/` is a member with `resolution: workspace`. Members share the root `pubspec.lock` and `.dart_tool/`, so the app, the CLI and the packages always resolve identical dependency versions. Members are referenced by package name, never by `path:` dependencies.
- **Implementation status:** the workspace and `packages/client_config` exist from Phase 1 step 3A. The app depends on `client_config` from step 4; `tools/wl_cli/` follows in step 7.
- **Trade-offs:** One shared resolution means a dependency upgrade affects all members at once (intended). Package tests run with `dart test` inside the package; the root `flutter test` does not run them. `build_runner` runs per package. No existing files move.

**ADR-028 Runtime configuration bundled as a generated asset (Accepted 2026-12-15).**

- **Decision:** The CLI validates `client.json`, resolves defaults and the selected environment, and writes the resolved runtime configuration, including that environment's data source policy (`runtime.api`), to `assets/generated/runtime_config.json`. The `build` section is never bundled. The app validates the bundled file again with `client_config` before use.
- **Clarification at acceptance:** the configuration model, validation and resolution live in `packages/client_config` (Phase 1 step 3). Loading the asset in the app, and the "This app cannot start" screen, are **Phase 1 step 4**. Until the CLI exists (step 7), step 4 provides a committed development `runtime_config.json` produced from a sample client through the package.
- **Trade-offs:** Configuration changes need a rebuild (no remote configuration); in exchange a build is reproducible and contains only one environment's URL.

**ADR-033 Shared configuration package (Accepted 2026-12-15).**

- **Decision:** `packages/client_config` is a **pure-Dart** package (no Flutter dependency) used by the app and the build CLI. It owns the schema 1.0 models (Freezed + json_serializable, generated code committed per ADR-047), the central key lists (the 14 API module keys, feature keys, environment names, navigation destinations, workflow IDs), parsing and validation with all issues reported by JSON path, defaults and environment resolution, and the generator of the JSON Schema file `schemas/client-config/1.0.json`.
- **Validation design:** two phases. (1) Structural and content validation of the decoded JSON, collecting every issue; (2) only when phase 1 has no errors, building the typed models, followed by cross-field rules (Phase 1 step 3B). Invalid input never throws; parse functions return a success (with warnings) or a failure listing every issue. One structural description in Dart drives both the validator and the generated JSON Schema, so the two cannot drift; content and cross-field rules are Dart-only and the Dart validator is authoritative.
- **Trade-offs:** Rebuilding the validator instead of using a JSON Schema validator at runtime keeps the app free of a schema-engine dependency and gives precise messages; the JSON Schema remains for editors and documentation and is tested against the Dart validator.

**ADR-039 Demo environment and demo build identity (Accepted 2026-12-15).**

- **Decision:** Environments `demo` (mock), `development`, `staging`, `production` (api, no overrides). Demo builds use separate app IDs (default `.demo` suffix), a demo display name, an optional "DEMO" icon band, a persistent in-app badge, `variant: demo` metadata and separate artifact naming. The earlier compile-time flag (`WL_MOCK_ENABLED`) is **withdrawn**: it relied on dead-code elimination, which is not a guarantee (see ADR-041).
- **Clarification at acceptance:** the optional `build.demo` object (`androidApplicationId`, `iosBundleId`, `displayName`, `iconBadge`) is part of schema **1.0**. The `demo` environment must use `dataSource: mock` and must not declare `dataSourceOverrides` (Phase 1 step 3B rule).
- **Trade-offs:** Distinct IDs mean demo builds cannot use the production store listing's testing tracks; distribution needs separate app records or ad-hoc/enterprise-style channels (Q-48).

**ADR-042 Mixed mock/API rules (Accepted 2026-12-15).**

- **Decision:** Dependency groups (identity, files, context, program, participation, independent). Hard rules: identity group single mode; identity `mock` ⇒ all modules `mock`; `files` is `api` when any `api` module consumes file IDs; no mock in `production`. Attached mocks read only the real account ID (never tokens), key data by account, accept real IDs from API modules, never write to the API.
- **Clarification at acceptance:** the override keys are exactly the 14 API module keys (`ApiModule` in `client_config`, one per document in `docs/api/`). **Production must always use API data sources:** `production` with `dataSource: mock` or with any `dataSourceOverrides` entry is a validation error, never a warning. The rules are enforced by the Dart validator in Phase 1 step 3B; environment resolution must be deterministic for identical inputs.
- **Trade-offs:** Some combinations are disallowed. Cross-boundary effects (e.g. mocked registration granting real access) are not simulated and are listed as limitations.

## Proposed

### ADR-014 Application scope and token binding

- **Decision:** The app sends `X-Client-App` on every request and only requests data in its application scope. The API must bind tokens to the issuing client app and reject out-of-scope access (BR-TEN-03, BR-ID-06). The mock layer enforces the same scope.
- **Trade-offs:** Separate sign-in per app (Q-30).

### ADR-015 Bootstrap and entitlements

- **Decision:** `GET /app/bootstrap` returns status, version policy, realms and entitled modules; a feature shows only if JSON enables it and bootstrap/event modules entitle it.
- **Trade-offs:** One startup call (cached). Enables remote disabling without store releases.

### ADR-021 Identity link model

- **Decision:** Links connect one global and one organization account; no merging; the app acts as one account and switches between linked accounts.
- **Trade-offs:** No combined view (Q-32); simpler security model and UI state reset rules.

### ADR-025 Contract source (revised)

- **Decision:** Markdown documents in `docs/api/` are the contract source of truth for now. JSON examples double as test fixtures. The backend project may generate an OpenAPI document from them later; if it does, the change process decides which becomes canonical (Q-49).
- **Trade-offs:** Markdown is easy to review with product and frontend; less machine-checkable than OpenAPI.

### ADR-026 Secure token storage

`flutter_secure_storage`. Clear stale Keychain tokens on first launch after reinstall.

*Implementation status (Phase 1 step 5; the status stays **Proposed**):* `flutter_secure_storage` `^11.2.0` (locked 11.2.0) was added under the approved Phase 1 step 5 instruction. It is imported only by `lib/core/storage/secure_key_value_store.dart` (import-boundary rule `secure-storage-confined`); the rest of the app uses the `SecureKeyValueStore` interface. Android `resetOnError` is turned off, so data that can no longer be decrypted is reported as a storage failure instead of erasing all stored values. The session (tokens, account ID, binding to environment and API base URL) and the device ID are stored there ([mobile_architecture.md §8](mobile_architecture.md#8-networking-core-corenetwork-coreauth_session-coreerrors)). Clearing stale Keychain tokens after a reinstall is **not implemented**; it remains deferred and unresolved.

### ADR-029 Workflow registry

Fixed slots; approved implementations by ID; generated registrant imports only selected custom workflows, and the import-graph check verifies unselected ones are unreachable. Each workflow must include mock behavior.

### ADR-030 Native parametrization

One-time native change to read generated, gitignored files; the CLI never edits tracked native files. (Implementation changes native files once and therefore needs Phase 1 approval.)

### ADR-032 Error format

RFC 9457 problem details plus `code` and `requestId`. Mock data sources produce the same error bodies.

### ADR-036 One model set per module

- **Decision:** Freezed + json_serializable models in each feature's `data/models/`, matching the API field tables; used by both data sources, repositories and presentation. No separate DTO/entity layers and no mock-only models.
- **Trade-offs:** UI couples to API shape; acceptable because this repository owns the contract. A mapping layer can be added per module if the real API diverges.

### ADR-037 Mock backend engine

- **Decision:** `lib/mock/` provides an in-memory store seeded from JSON-shaped Dart fixtures parsed through the real models, a mock clock, latency profiles, failure injection, scenarios, mock authentication (OTP, tokens, refresh rotation, linking, switching) and a debug control panel. Mock data sources throw the same `ApiException` as remote ones and pass through the same `AuthenticatedExecutor`, so session expiry and errors behave identically.
- **Trade-offs:** Real engineering effort per module (validation, filtering, pagination), justified because mocks are permanent and power demos and tests. Dart fixtures (rather than JSON asset files declared in `pubspec.yaml`) live under `lib/mock/`, so they are outside the production entrypoint's import graph (ADR-041); asset files would be bundled into every build.

### ADR-043 Contract lifecycle

- **Decision:** Roles (contract owner, backend reviewer, product approver), statuses Draft → Proposed → Agreed → Implemented → Verified → Deprecated, change classes (additive, behavioral, breaking), same-change rule (docs + models + mocks + fixtures + parity tests together), per-module revision and changelog. See [api_contract.md §11](api_contract.md#11-contract-lifecycle-approval-and-change-management).
- **Trade-offs:** Process overhead per change; prevents silent divergence between frontend and backend. Named approvers still open (Q-49).

## Open

- **ADR-027 SVG logos** (Q-47).
- **ADR-031 Icon and splash tooling** (Phase 1 spike).

## Transferred to the backend project

ADR-012 (Laravel module structure), ADR-013 (`organization_id` on tenant rows), ADR-020 (Sanctum + rotating refresh tokens), ADR-022 (scoped RBAC), ADR-023 (Redis/Horizon), ADR-024 (BIGINT + ULID). Their substance is preserved as recommendations in [backend_integration_requirements.md §8](backend_integration_requirements.md#8-recommendations-carried-over-from-the-original-phase-0-design).
