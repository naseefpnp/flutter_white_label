# Phase 0 Review

Status: **Ready for approval (subject to approving the Proposed ADRs listed in §9)** · Revised: 2026-12-15 (Flutter-only, mock-first scope; decisions on Q-01, Q-04, Q-45 and the `sessions` key applied; actual Git and GitHub setup recorded)

## 1. Revised project scope

**This repository is exclusively the Flutter frontend and its client build-generation tooling.**

| In scope | Out of scope (separate backend project) |
|----------|----------------------------------------|
| One Flutter codebase, event and organization modes | Backend API implementation, database, migrations |
| Complete screens and interactions for all modules | Backend authentication, authorization, queues, Redis |
| Mock data sources for every module (default during development) | Backend deployment infrastructure |
| Remote data sources ready for the future API | Data administration tools, management dashboard |
| JSON configuration, branding, features, navigation, approved workflows | |
| Local Dart CLI for preparing and building branded apps | |
| API contracts per module (`docs/api/`) and backend integration requirements | |

The existing Flutter project stays where it is; nothing is moved. No backend folder will be created.

## 2. What has been specified

| Area | Document |
|------|---------|
| Requirements (shared and mode-specific, mock-first) | [product_requirements.md](product_requirements.md) |
| Roles, permission names, journeys | [user_roles_and_flows.md](user_roles_and_flows.md) |
| Frontend identity flows, session handling, switching, API identity requirements | [authentication_and_identity.md](authentication_and_identity.md) |
| Flutter architecture, mock/remote data sources, centralized selection, networking core | [mobile_architecture.md](mobile_architecture.md) |
| API conventions and module index | [api_contract.md](api_contract.md) |
| 14 module API contracts | [api/](api/) |
| External backend requirements | [backend_integration_requirements.md](backend_integration_requirements.md) |
| Conceptual domain model | [domain_model.md](domain_model.md) |
| Client JSON configuration (schema 1.0, including data source per environment) | [configuration_specification.md](configuration_specification.md) |
| Custom workflows (with mandatory mock behavior) | [extension_architecture.md](extension_architecture.md) |
| Design system and design process | [design_system.md](design_system.md) |
| Build CLI (demo and production builds) | [build_generation_specification.md](build_generation_specification.md) |
| Frontend testing without backend | [testing_strategy.md](testing_strategy.md) |
| Decisions | [architecture_decision_records.md](architecture_decision_records.md) |
| Frontend roadmap | [development_roadmap.md](development_roadmap.md) |

## 3. Decisions

### 3.1 Decided in this revision (2026-12-15)

| Item | Decision | Recorded in |
|------|----------|-------------|
| Q-01 | A client application is **not** an organization. Client applications, organizations and events are separate; one organization can have multiple client applications | ADR-045; configuration spec §3.2; domain model §3 |
| Q-04 | Android and iOS only. Removing web, Windows, Linux and macOS targets is an **approved Phase 1 action** (not executed in Phase 0) | ADR-011; roadmap Phase 1 step 1 |
| Q-45 | Git will be used. **Implemented:** the repository is initialized on branch `main` with GitHub remote `origin`, the initial commits are pushed. (The original decision required only a local repository before Phase 1, with no remote initially) | ADR-044; roadmap Phase 1 step 0 (completed); build spec §9–10 |
| Feature key | Internal key `sessions`; user-visible label may remain "Agenda" | ADR-040; configuration spec §3.8 |

### 3.2 Accepted (unchanged)

- Baseline: ADR-001, 004, 006, 007, 009, 009a.
- Amended by the scope revision: ADR-002/003 (backend → separate project), ADR-005, ADR-008.
- Scope revision: ADR-034 (Flutter-only), ADR-035 (mock-first, centralized selection), ADR-038 (per-module API docs).

### 3.3 Proposed — need approval

| ADR | Decision | Needed by |
|-----|----------|-----------|
| 010 | Keep app at root; add `packages/client_config`, `tools/wl_cli`, `clients/`, `schemas/` | **Accepted 2026-12-15** (Phase 1 step 3 review), amended with a Dart pub workspace |
| 014, 015 | Application scope headers and token binding; bootstrap entitlements | Phase 1 |
| 026, 030, 032 | Secure storage, native parametrization, error format | Phase 1 |
| 028, 033 | Bundled runtime config (loading in step 4); shared pure-Dart config package | **Accepted 2026-12-15** (Phase 1 step 3 review) |
| 036, 037 | One model set per module; mock backend engine | Phase 1 |
| 039 (revised) | Demo environment and demo build identity; compile-time flag withdrawn; `build.demo` in schema 1.0 | **Accepted 2026-12-15** (Phase 1 step 3 review) |
| 041 | Production/mock entrypoint separation with import-graph exclusion | **Accepted 2026-12-15** (Phase 1 step 2 review); see ADR-046 and ADR-047 for the step 2 decisions |
| 042 | Mixed mock/API dependency groups and attached-mock rules; production always API | **Accepted 2026-12-15** (Phase 1 step 3 review); rules enforced in step 3B |
| 029 | Workflow registry with selective registrant | Phase 1 (generator), used Phase 4+ |
| 043 | Contract lifecycle, roles and change classes | Before any contract moves past `Proposed` |
| 021 | Identity link model | Phase 3 |
| 025 | Markdown docs as contract source | Before backend starts |

### 3.4 Transferred to the backend project

ADR-012, 013, 020, 022, 023, 024 (recommendations in [backend_integration_requirements.md §8](backend_integration_requirements.md#8-recommendations-carried-over-from-the-original-phase-0-design)).

## 4. Clarifications made in this revision

| Topic | Summary | Detail |
|-------|---------|--------|
| **Production isolation of mocks** | Production builds compile `lib/main.dart`, whose import graph excludes `lib/mock/**` and all mock data sources, so mock data sources, seeded accounts, fixtures, mock tokens and the `/_mock` control panel are not in the program. Enforced by import lint and a CLI import-graph check (authoritative), a startup assertion, and a post-build sentinel scan (backstop). **Tree-shaking of constant branches is explicitly not relied on**, and the earlier `WL_MOCK_ENABLED` claim was withdrawn | [mobile_architecture.md §7.1–7.2](mobile_architecture.md#72-how-production-builds-exclude-mock-code), [build spec §5.2](build_generation_specification.md#52-demo-and-production-variants) |
| **Mixed mock/API safety** | Identity group (bootstrap, authentication, profile) shares one mode; identity mock ⇒ everything mock; files must be API when API modules consume file IDs; attached mocks get only the real account ID (never tokens), key data per account, accept real IDs, never write to the API; cross-boundary effects are documented limitations | [mobile_architecture.md §7.4](mobile_architecture.md#74-mixed-mockapi-configurations-accepted-adr-042) |
| **Parity tests** | Same contract case through the real repository with the remote source (mock HTTP from documented fixtures) and the mock source; results must match. They prove internal consistency (docs ↔ models ↔ mock ↔ remote), **not** real backend behavior, business-rule equivalence on arbitrary input, server authorization, performance or contract completeness | [testing_strategy.md §2.4.1](testing_strategy.md#241-mockremote-parity-tests) |
| **Demo vs production builds** | Different entrypoint, `.demo` app IDs and display name, optional icon band, persistent badge, metadata `variant`, artifact naming, separate verification; demo builds can never replace the production app | [build spec §5.2](build_generation_specification.md#52-demo-and-production-variants) |
| **Contract approval** | Roles, statuses Draft → Proposed → Agreed → Implemented → Verified → Deprecated, change classes, same-change rule, per-module revision and changelog (all modules now at revision 0.1, Proposed) | [api_contract.md §11](api_contract.md#11-contract-lifecycle-approval-and-change-management) |

## 5. Open questions

### 5.1 Resolved in this revision

Q-01, Q-04, Q-45 (see §3.1).

### 5.2 Frontend — blocking a later phase

| ID | Question | Blocks |
|----|----------|--------|
| Q-16 | Languages and RTL | Phase 2 (design system) |
| Q-26 | Sign-in methods at launch (mock supports all; UI scope) | Phase 3 |
| Q-30 | Separate sign-in per app acceptable? | Phase 3 |
| Q-51 | Realm choice labels per client? | Phase 3 |
| Q-48 | Demo build distribution for client previews. With `.demo` IDs, store testing tracks need separate app records; alternatives are ad-hoc or third-party distribution | Phase 10 |
| Q-44 | Store accounts and signing ownership per client | First store release |
| Q-49 | **Process now defined** (ADR-043); still open: who the named contract owner, backend reviewer and product approver are | Before any contract moves to `Agreed` |

### 5.3 Frontend — non-blocking (decide before the named phase)

| ID | Question | Phase |
|----|----------|-------|
| Q-02 | Client onboarding effort target | — |
| Q-05 | Staff check-in in the app? | 6 |
| Q-06 | Organization features in event apps? | 4 |
| Q-07 | Event app after the event and after retention | 4 |
| Q-08 | Payments (registration, membership) | 6 / 8 |
| Q-09 | Community scope | 8 |
| Q-10 | Push provider | 7 |
| Q-11 | Deep link / universal link domains | 4 |
| Q-12 | Membership module scope | 8 |
| Q-13 | CME rules | 8 |
| Q-15 | Organization-specific profile fields | 3 |
| Q-17 | Certificate pinning | 10 |
| Q-19 | Offline expectations | 5 |
| Q-20 | Crash reporting provider (can be added after Phase 1 without rework) | 1–2 |
| Q-21 | Custom per-organization roles (affects capabilities only) | — |
| Q-22 | Speakers edit own profile | 5 |
| Q-23 | Anonymous browsing | 3 |
| Q-24 | Event visibility levels | 4 |
| Q-25 | Account deletion grace period (mock placeholder 30 days) | 3 |
| Q-27 | MFA for staff | 3 |
| Q-29 | Device/session management UI | 3 |
| Q-31 | Linking from single-realm apps | 3b |
| Q-32 | Combined linked-account views / profile prefill | 3b |
| Q-33 | Help content when all recovery channels are lost | 3 |
| Q-35 | History visible after membership ends | 4 |
| Q-39 | Multiple registrations per event | 6 |
| Q-40 | Dark mode | 2 |
| Q-41 | Font licensing | 10 |
| Q-42 | Time zone display | 4 |
| Q-43 | Tablet and landscape | 2 |
| Q-46 | CI provider and remote git hosting | Later |
| Q-47 | SVG logos | 2 |
| Q-50 | Rich text format for descriptions | 4 |
| Q-52 | Expected backend availability (determines when store releases are possible) | Planning |

### 5.4 Owned by the backend project (not blocking frontend)

| ID | Question |
|----|----------|
| Q-03 | Data administration before the dashboard exists |
| Q-14 | Data protection laws, hosting region, retention (frontend impact: deletion and consent copy) |
| Q-18 | Load and availability targets |
| Q-28 | Third-party API consumers / OAuth |
| Q-34 | Same-realm account consolidation |
| Q-36 | Retention periods |
| Q-37 | Malware scanning |
| Q-38 | Hosting and storage provider |

## 6. Technical risks

| ID | Risk | Likelihood | Impact | Mitigation |
|----|------|-----------|--------|-----------|
| R-01 | Apple guideline 4.2.6 (template apps) and Google repetitive-content policies | High | High | Publish under each client's own developer account (Q-44) |
| R-02 | Cross-tenant data leak in the future API | Medium | Critical | Backend requirements BR-TEN-*; app never requests out-of-scope data; mock enforces scope |
| R-03 | Account takeover via linked accounts | Medium | High | Requirements BR-ID-07..12; re-auth flows in the app |
| R-04 | Provisional modules (community, membership, CME, payments) cause UI rework | High | Medium | Build late (Phase 8) against provisional contracts; answer Q-08/09/12/13 early |
| R-05 | No data administration path until the backend exists | Certain | Low for frontend | Mock fixtures; owned by backend project (Q-03) |
| R-07 | iOS signing across many Apple teams | High | Medium | Signing profiles, `doctor`, CI later |
| R-08 | Drift between client JSON and backend records | Medium | Medium | Bootstrap narrows features; mock mirrors JSON |
| R-09 | Customization creep into shared code | Medium | High | Customization ladder, lint against `clientId`, code owners |
| R-10 | App size growth | Medium | Low | Selective workflow registrant; production variant excludes mock layer by import graph |
| R-12 | Old app versions after API changes | Medium | Medium | Min-version enforcement; change classes; `/v2` rule |
| R-13 | Healthcare-related data compliance | Medium | High | Q-14; sensitive field handling in app (no logging/caching) |
| R-14 | ~~Repository not under version control~~ | — | — | **Closed** (ADR-044): repository initialized and pushed to the GitHub remote `origin` |
| R-15 | Mock behavior drifts from the contract, or the backend implements differently | Medium | High | Same-change rule; fixtures parsed through real models; parity tests; contract statuses with backend approval; verification on staging |
| R-16 | Backend timeline unknown; store releases blocked until it exists | Unknown | High | Demo builds for previews; integration readiness checklist; Q-52 |
| R-17 | Mock engine effort underestimated | Medium | Medium | Shared mock utilities; mock behavior in each feature's definition of done |
| R-18 | Demo builds mistaken for production apps or real data | Low | Medium | Separate `.demo` IDs and name, icon band, badge, metadata, CLI refuses demo as release candidate |
| R-19 | **Mock code or seeded accounts reach a production binary** | Low | High | Entrypoint separation (ADR-041); import-graph check (authoritative); startup assertion; sentinel scan backstop; `production` env can only build `lib/main.dart` |
| R-20 | **Mixed mock/API configurations give misleading results** (e.g. mocked registration not reflected in real event access) | Medium | Medium | Dependency-group rules and warnings; attached-mock limitations shown in control panel; mixed mode only in non-production environments |
| R-21 | **Over-confidence from parity tests** (green tests mistaken for backend compatibility) | Medium | Medium | Documented limits (testing §2.4.1); module switches to API only at contract status `Verified` |
| R-22 | Two entrypoints diverge (startup logic duplicated) | Medium | Low | Both call one shared bootstrap; entrypoints only add registrations; variant tests |

## 7. Dependencies

- Product answers to questions blocking later phases.
- UX/UI design capacity before Phase 2.
- macOS machines with pinned Xcode for iOS builds.
- For the first store release only: the separate backend (staging, production), client developer accounts, push credentials, domains.

## 8. Recommended implementation order

1. Approve the Proposed ADRs needed for Phase 1 (§3.3).
2. Phase 1 step 0 (version control) is already complete: git repository, `main` branch and GitHub remote `origin`. Step 1: remove unused platform targets.
3. Phase 1 remaining steps: entrypoints, foundation, configuration engine, core data layer, mock engine, CLI with isolation checks (Android first).
4. Phase 2: design system (after design steps 1–5; Q-16 answered).
5. Phases 3–9, each feature demonstrable in mock mode with parity tests.
6. Phase 10: client preview demo builds and integration readiness.
7. API integration per module when contracts reach `Verified`.

## 9. Readiness

### 9.1 Remaining Phase 1 blockers

There are no open product questions blocking Phase 1 (Q-01, Q-04, Q-45 resolved). The remaining blockers are approvals:

| # | Blocker | Type |
|---|---------|------|
| 1 | Approve (or amend) the Proposed ADRs needed in Phase 1: 014, 015, 026, 029, 030, 032, 036, 037 (ADR-041 accepted 2026-12-15; ADR-010, 028, 033, 039 and 042 accepted 2026-12-15 at the step 3 review). Each can be approved at the roadmap step that first needs it | Approval |
| 2 | Approval to modify native configuration once (ADR-030) and to change `lib/main.dart` / add `lib/main_mock.dart`, both of which touch the existing project | Approval (covered by approving ADR-030 and ADR-041) |

No longer a blocker: version control. The git repository, branch `main`, GitHub remote `origin` and pushed initial commits are in place (ADR-044, Q-45).

Not blocking Phase 1: Q-20 (crash reporting can be added later), Q-49 named approvers (needed before contracts leave `Proposed`), Q-16 (needed for Phase 2).

### 9.2 Verdict

**Phase 0 is ready for approval.** The scope, architecture, mock-first data layer, production isolation, mixed-mode rules, API contracts, contract lifecycle, build variants, testing strategy and roadmap are specified and consistent. Approving Phase 0 together with the ADRs in §9.1 item 1 unblocks Phase 1. Community, membership and CME contracts remain provisional by design until Q-09, Q-12 and Q-13 are answered.
