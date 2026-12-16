# Testing and Quality Strategy

Status: **Draft for review (revised for Flutter-only, mock-first scope)** · Owner topic: frontend test layers, quality gates

## 1. Principles

- **Every test in this repository runs without a backend.** Mock data sources and mocked HTTP responses replace the network.
- Mock and remote data sources share model and repository contracts; tests prove both behave the same for the documented cases.
- Contract fidelity: JSON examples in `docs/api/` are used as test fixtures, so documentation, models, mocks and remote parsing cannot drift silently.
- Every client configuration in `clients/` is validated on every change.
- Tests run locally (local-first); the same commands run in CI later.

## 2. Test layers

### 2.1 Model serialization tests

- For every model: `fromJson` with the documented full example, with a minimal example (only `No` fields; nullable fields null or absent; lists absent), and `toJson` round-trip where the app sends the model.
- Unknown enum values map to `unknown`; unknown fields are ignored.
- Missing required fields produce a parse error that the repository maps to `UnexpectedResponseFailure` (tested at repository level).
- Fixtures: JSON files extracted from `docs/api/*.md` examples into `test/fixtures/api/<module>/` (kept in sync by review; an optional script to extract them is a Phase 1 tooling decision).

### 2.2 Mock data source tests

For each mock data source:

- Returns documented shapes (parsed through the same models).
- Filtering, sorting and pagination (cursor continuity, last page `hasMore: false`, limit bounds).
- Validation errors with documented field keys and codes.
- Authentication: missing or expired mock token → `ApiException(401, unauthenticated)`.
- Create/update/delete persist in the mock store; idempotency key returns the same result.
- Scenarios (`empty`, `error`, module-specific) produce the documented responses.
- Run with latency `none`, fixed seed, pinned clock.

### 2.3 Repository tests — mock mode

Repository implementation + real mock data source: verifies end-to-end data layer behavior (`Result` success values, exception → `AppFailure` mapping, scope application).

### 2.4 Repository / remote data source tests — mocked HTTP

- Remote data source with Dio using a fake HTTP adapter. Selected in Phase 1 step 5: the custom `FakeHttpAdapter` (`test/support/fake_http_adapter.dart`, a Dio `HttpClientAdapter`; see 2.5). `http_mock_adapter` is not a dependency.
- Verifies: method, path, query parameters, headers (`X-Client-App`, `X-App-Version`, `Authorization`, `Idempotency-Key`), request body JSON matching the contract.
- Responses: documented success examples, every documented error code, `304` handling, malformed body → `UnexpectedResponseFailure`, timeouts → `NetworkFailure`.
- **Parity tests:** see 2.4.1.

#### 2.4.1 Mock/remote parity tests

**How they work.** Each *contract case* is a small data record kept next to the module's tests:

| Element | Example |
|---------|---------|
| Repository call and inputs | `getSessions(eventId, SessionQuery(day: 2027-03-10), PageRequest(limit: 50))` |
| Mock state | Scenario, seeded store state, pinned clock, fixed seed, signed-in account (e.g. `alex.morgan@example.com`) |
| Documented HTTP exchange | Expected request (method, path, query, headers, body) and the documented response (status + JSON fixture from `docs/api/`) |
| Expected result | `Result` value or `AppFailure` type and code |

The test runs the same case twice through the **real repository implementation**:

1. **Remote path:** remote data source + Dio with a mock HTTP adapter. The adapter asserts the request matches the documented request and replies with the documented response.
2. **Mock path:** mock data source with the specified mock state.

Both results must equal the expected result (Freezed value equality for data; failure type, `code` and field errors for failures). Cases cover at least: one success per method, empty result, last page of pagination, each documented validation error, `401` (session expiry path through `AuthenticatedExecutor`), `403`/`404`, and one server error.

**What they prove**

- The mock and remote implementations turn the *documented* responses into identical repository results, so Cubits and screens behave the same in both modes for those cases.
- The remote data source sends requests in the documented shape and parses the documented JSON, including documented nullability.
- The mock data source produces the documented error codes, pagination metadata and validation errors for the covered cases.
- Error mapping and the shared session-expiry path behave the same over both sources.

**What they cannot prove**

- That the real backend behaves as documented. Both paths are checked against **our** contract fixtures, not against a server. Only the contract verification suite against staging (section 3), and in the end real integration, shows that.
- Business-rule equivalence beyond the scripted cases. For example, that the mock's filtering, search ranking, sort tie-breaking or eligibility logic matches the backend for arbitrary inputs.
- Authorization and tenant isolation on the server. The mock enforces app scope for demos; real enforcement is a backend requirement.
- Timing, concurrency, rate limiting, caching/ETag behavior of a real server, performance, or network edge cases beyond those simulated.
- Completeness of the contract itself. A case nobody wrote is not tested.

Parity tests are therefore a guarantee about **this repository's consistency** (docs ↔ models ↔ mock ↔ remote), not about the backend.

### 2.5 Core networking and session tests

Implemented in Phase 1 step 5 (`test/core/{errors,models,network,storage,auth_session}/`, `test/app/di/`, `test/app/bootstrap/startup_session_test.dart`):

- **Errors:** `Result`; `AppFailure` metadata and retryability; `ErrorMapper` (code before status, the common codes, status fallbacks, network kinds); `GlobalFailureHandler` (blocks only on `app_version_unsupported` and `client_app_disabled`, by code).
- **Networking:** `ApiConfig` (https only, `/v1` joined once, base path and port kept); request headers and request IDs; the origin guard; the access token and its skip flag; path-free logging; `ApiClient` (path validation, error conversion, cancellation, impossible Dio reports as `StateError`, no automatic retries); `ApiResponseParser` and `ProblemDetails`, including checked-mode generated models; `PageResult`.
- **Storage:** `FlutterSecureKeyValueStore` against the plugin's method channel (operations, platform failures, Android `resetOnError` off); `SecureTokenStore` (stored format, binding mismatch, malformed entries kept, read failures, failed writes and clears); `SecureDeviceIdProvider` (loaded once per process, read and write failures); `AuthTokens` JSON and validation.
- **Session:** `SessionController` restore outcomes (an unusable session is cleared, data is kept when storage cannot be read), generations and serialized store operations. `SessionRefreshCoordinator`: single in-flight refresh under concurrent callers; outdated generations send nothing; `refresh_token_invalid` and `auth_token_client_mismatch` end the session; other failures keep it, including a refresh `401 unauthenticated`. `AuthenticatedExecutor`: the 60-second early-refresh window (inclusive), a locally expired refresh token, one refresh and one retry, concurrent requests sharing one refresh, a second `401` after the refresh ending the session, `SignInRequiredFailure` when signed out, codes that never refresh, cancellation and programming errors propagating.
- **DI and startup:** `registerErrorHandlingServices`, `registerNetworkServices` (lazy creation, no storage read or request while registering) and the session services; startup with all-API, mixed and all-mock configurations, every restore outcome, registration failures, the restore log, and closing `Dio` when the locator is reset.
- Not yet covered: `AuthenticatedExecutor` behaving the same over mock and remote sources. It needs the mock token store and the mock engine (step 6).

Test helpers in `test/support/` (step 5):

| Helper | File | Purpose |
|--------|------|---------|
| `FakeHttpAdapter`, `RecordedRequest` | `fake_http_adapter.dart` | Responses queued in order (`enqueueJson`, `enqueueProblem`, `enqueueText`, `enqueueBytes`, `enqueueError`, `enqueueDioError`, `enqueueHang`); every request recorded with its final headers and body; a request with nothing queued fails the test |
| `FakeAppVersion`, `FakeDeviceId`, `FakeLocale`, `FakeAccessTokens`, `sequentialRequestIds`, `testRequestContext`, `testApiDio`, `testApiClient` | `network_support.dart` | A deterministic request context, and `Dio`/`ApiClient` over the fake adapter |
| `MemoryKeyValueStore` | `memory_key_value_store.dart` | In-memory `SecureKeyValueStore` with failure injection (`failReads`, `failWrites`, `failDeletes`), operation counts and an operation log; failures are thrown as the real store throws them |
| `FakeClock`, `testTokens`, `testSession`, `FakeTokenStore`, `FakeTokenRefresher` | `session_support.dart` | A fixed clock; token and session fixtures; a token store with a scripted read result and write or clear failures; a refresher with scripted or pending answers |
| `testPlatformServices` | `platform_support.dart` | `PlatformServices` with in-memory secure storage, a fake HTTP adapter, the fake clock and a fixed app version; no platform plugin is used |
| `CheckedJsonFixture` | `checked_json_fixture.dart` (+ committed `.g.dart`) | A test-only model generated with the root `build.yaml` options, to test checked-mode decoding and the response parser; not a contract model |
- `DataSourcePolicy`: default mode, overrides, production rejects overrides; the production-variant startup assertion rejects any configuration in which a module resolves to `mock`, and any bundled file that fails validation (ADR-041).

### 2.6 Cubit/BLoC tests

`bloc_test` for every Cubit/BLoC: all state transitions including loading, success, empty, each failure type, retry, pagination (load more, end of list, error on next page), optimistic updates and rollback.

### 2.7 Widget tests

- Screens render all states (loading, empty, error, offline, data, minimal-data/null fields).
- Golden tests for design-system components and key screens with at least three test brands and 200% text scale.
- Accessibility guideline checks (tap target size, contrast, labels).

### 2.8 Navigation tests

- Router built from configuration: tabs and drawer items match navigation config; disabled features have no routes; deep links to disabled features show "not available".
- Guards: auth-required routes redirect to sign-in and back; blocking states (update required, app disabled, maintenance) override navigation.
- Event mode: `/events/:otherId` redirects to `/`; organization-only routes unavailable.

### 2.9 Configuration validation tests

- `packages/client_config`: every rule has valid and invalid fixtures (a mutation table: one change per case, expected code and JSON path); all errors are collected in one run; validation and resolution are deterministic for identical input; model round-trip (`fromJson` → `toJson` → `fromJson`); defaults (step 3B); schema migrations once a second schema version exists (before/after fixtures per step). The API module keys are tested against the files in `docs/api/`. Duplicate object keys are tested at the root, in nested objects and in objects inside arrays; integral numbers (`12.0`) are accepted and normalized to `int` while fractional numbers and out-of-range values are rejected.
- Cross-field rules (Phase 1 step 3B): a rule table with one violation per case (expected code, path and severity), boundary cases (2 and 5 tabs, 16-character labels, a 30-character default demo name, contrast just above and below 4.5:1 and 3:1), allowed variants, and several errors collected in one run. Mixed mock/API rules are checked exhaustively over all 2^14 per-module mode combinations against an independent oracle (module groups written out literally from ADR-042, each rule evaluated on its own; a combination is valid exactly when no rule is violated, every reported error names a violated rule, and exactly 1,025 combinations are valid), plus production and demo restrictions in every form.
- Resolution: committed golden `runtime_config.json` files per fixture and environment (`test/goldens/`); every default and its precedence; only the selected environment is included; byte-identical output for identical input and for any key order in the input (override declaration order, locale maps such as `realmLabels.global`, nested workflow `params`), with API module maps in `ApiModule` order; the validated input is never modified, and the validated and resolved models are deeply immutable (mutating the original decoded input, nested maps or nested lists after parsing changes nothing, and modification through the models throws); every resolved configuration passes `validateRuntimeConfig` and `parseRuntimeConfig`. RuntimeConfig validation rejects tampered files (missing defaults, `build` or `environments` sections, production with mock modules or overrides). Build targets: variant from effective modes, entrypoint from variant (asserted as literal paths), identity from variant; `staging` with every module on the API is asserted to use the literal production identifiers.
- Package tests run with `dart test` inside `packages/client_config` (the root `flutter test` does not run them).
- JSON Schema: the committed `schemas/client-config/1.0.json` equals the generator output; it declares and is parsed as Draft 2020-12; valid fixtures pass both validators and every **structural** invalid case fails both. **Dart-only** rules (content rules in free-form `params`, cross-field and semantic rules) are listed explicitly as passing the schema and failing Dart, so the difference stays visible instead of being hidden.
- Format validation is tested explicitly, not assumed: a test shows that Draft 2020-12 `format` is not asserted by default, and every enforced format (email, URL, color, ULID, semantic version, locale, asset path) is rejected through `pattern` without enabling format validation.
- All real configurations in `clients/` validated in every run.
- App startup with an invalid bundled config shows the error screen and makes no data source calls.

### 2.10 Feature configuration tests

- Entitlement merge matrix: config enabled × bootstrap entitled × event modules.
- Feature options (for example `sessions.showTracks: false`) change rendering as specified.

### 2.11 Event and organization mode tests

- Integration tests (`integration_test`, mock mode, latency `none`) for both test clients:
  - Event mode: first launch, sign-in (OTP), event dashboard, sessions and personal schedule, speakers, registration, certificate, profile edit, account deletion request, logout.
  - Organization mode: organization dashboard, event directory with filters and pagination, enter an event (same screens as event mode), my events, membership status, CME transcript.
- Shared journeys run in both modes to prove feature reuse.
- Linking and switching journey with the seeded `linked@example.com` account.
- Session expiry journey using the `short_session` scenario.
- Mixed-mode journey (later, once a staging backend exists): identity on API with sessions mocked (attached mock), verifying that mock modules use the real account ID and never receive the access token.

### 2.12 Client-specific workflow tests

- Each workflow: params validation, Cubit tests, widget tests, golden tests with multiple brands, integration test via its slot using mock data.
- Registry tests: every manifest entry resolves; allowed modes and required features enforced; unselected custom workflows are not referenced by the generated registrant.

### 2.13 Build-generation tests

- Unit tests per generator (runtime config, data source flag, xcconfig, gradle properties, registrant, metadata) with fixture clients; golden files for generated output.
- Generated runtime config never contains the `build` section, secrets or other environments' URLs.
- `production` environment with mock data source or overrides fails validation.
- Credential-scan tests for forbidden files in `clients/`.
- **Production isolation tests:** the import-graph check runs in the test suite and fails if `lib/main.dart` can reach `lib/main_mock.dart`, `lib/mock/**`, any `*_mock_datasource.dart` or an unselected custom workflow. A deliberately violating fixture proves the check works.
- **Variant tests:** a production-variant app started with a mock runtime config stops at the configuration error screen. The production router has no `/_mock` route. A demo build uses the demo IDs and display name.
- **Mixed-mode validation tests:** every hard rule (identity group single mode; identity mock ⇒ all mock; files rule; no mock in `production`) has failing fixtures; split groups produce warnings.
- **Sentinel scan test:** smoke builds of the production variant pass the scan. A test build that deliberately includes the mock layer is detected.
- Smoke builds of a demo (mock) event client and organization client: Android locally; iOS on macOS. Verify IDs, display name and icons in outputs.

### 2.14 Regression testing

Golden tests plus integration journeys in mock mode form the regression suite. Every bug fix includes a test. Before a client preview or release, run the client smoke checklist on a physical device per platform.

## 3. Backend testing (out of scope)

Backend tests (API feature tests, tenant isolation suites, authorization tests) belong to the backend project. Requirements for them are in [backend_integration_requirements.md](backend_integration_requirements.md). When a backend environment exists, an optional **contract verification** suite in this repository may run the remote data sources against staging to confirm the contracts (manual or scheduled, never required for frontend tests to pass).

## 4. Quality gates

| Gate | From | Requirement |
|------|------|-------------|
| Static analysis | Phase 1 step 2 | `flutter analyze` with zero issues: `flutter_lints` plus the explicit stricter rule set and strict analyzer modes in `analysis_options.yaml`; generated files excluded |
| Import boundaries | Phase 1 step 2 | `test/architecture/` passes (ADR-046): `lib/main.dart` closure free of mock code; mock-side files imported only from the mock side; no Dio, data sources or mocks in presentation; no `clientId` outside `core/config` and `core/logging`; from Phase 1 step 5, `flutter_secure_storage` only in `core/storage` (`secure-storage-confined`), no real credentials, secure storage or network on the mock side apart from `data_source_exception.dart` (`mock-no-real-credentials`), mock data sources see the session only through `SessionReader`/`SessionState` (`mock-datasource-no-credentials`), and features use only `SessionReader`, `SessionState` and `AuthenticatedExecutor` from `core/auth_session` (`features-no-session-internals`); unresolved URIs and syntax errors fail. The checker's self-tests cover transitive imports, exports, conditional imports, parts and fail-safe cases, plus the `allowed` exemptions (step 5), including an explicit rejection of `auth_tokens.dart` from a feature |
| Generated code | From the first generated file | `dart run tool/check_generated.dart --require-committed` reports no missing, stale, orphaned or uncommitted generated files in the root package and every pub workspace member (ADR-047). The check never modifies the working tree |
| Workspace package tests | Phase 1 step 3A | `dart test` passes in every workspace member (`packages/client_config`); `dart analyze` clean there |
| Formatting | Phase 1 | `dart format` clean |
| Unit, model, mock, repository, Cubit tests | Phase 1 | Pass; coverage target Proposed ≥ 80% for `core/`, `lib/mock/`, `packages/client_config`, CLI; ≥ 70% for features |
| Parity tests (mock vs remote) | Each feature phase | Pass for every repository method (minimum case set in 2.4.1) |
| Production isolation (import graph, variant tests) | Phase 1 onward | Pass on every change |
| Sentinel scan on production-variant smoke build | Phase 1 (Android), Phase 2 (iOS) | No marker found |
| Configuration validation for all clients | Phase 1 | Pass |
| Golden and accessibility tests | Design system phase | Pass for all test brands |
| Integration journeys (both modes, mock) | Each feature phase | Pass |
| Build smoke test | Phase 1 (Android), Phase 2 (iOS) | Pass |
| Security review (frontend) | Before first store release | Token storage, logging hygiene, deep links, no secrets in app/config |

## 5. Test data

- Fixture clients: `clients/dev-sandbox/`, `clients/test-event/`, `clients/test-org/` (never released).
- Mock fixtures are synthetic; no real personal data.
- Seeded mock accounts are documented in [api/authentication.md §6](api/authentication.md#6-mock-implementation-behavior).
