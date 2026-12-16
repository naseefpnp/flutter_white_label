# White-Label Event Platform — Flutter Frontend Planning Documents

Status: **Draft for review** · Phase 0 · Revised 2026-12-15 (Flutter-only, mock-first scope)

**This repository contains only the Flutter frontend (event and organization modes), its mock data layer, client configurations and the build-generation CLI.** The backend is a separate project that will implement the API contracts documented in [`api/`](api/).

Labels: **Proposed** = recommendation awaiting approval; **Open question** = `Q-xx`, tracked in [phase_0_review.md](phase_0_review.md); **Proposed frontend API contract** = API not yet implemented by any backend.

## Reading order and dependencies

```mermaid
flowchart TD
  PR[product_requirements] --> UR[user_roles_and_flows]
  PR --> AI[authentication_and_identity]
  UR --> AI
  PR --> MA[mobile_architecture]
  AI --> MA
  MA --> AC[api_contract + api/*]
  DM[domain_model] --> AC
  AC --> BIR[backend_integration_requirements]
  MA --> CS[configuration_specification]
  CS --> EA[extension_architecture]
  CS --> DS[design_system]
  CS --> BG[build_generation_specification]
  MA & AC & CS & EA & BG --> TS[testing_strategy]
  ALL[all documents] --> ADR[architecture_decision_records]
  ADR --> RM[development_roadmap]
  RM --> REV[phase_0_review]
```

| # | Document | Purpose |
|---|----------|---------|
| 1 | [product_requirements.md](product_requirements.md) | Objectives, scope, modules, functional and non-functional requirements |
| 2 | [user_roles_and_flows.md](user_roles_and_flows.md) | Roles, permission names, journeys |
| 3 | [authentication_and_identity.md](authentication_and_identity.md) | Frontend identity flows, sessions, switching, API identity requirements |
| 4 | [mobile_architecture.md](mobile_architecture.md) | Flutter architecture, mock-first data layer, data source selection |
| 5 | [api_contract.md](api_contract.md) | API conventions and module index |
| 6 | [api/](api/) | One contract document per module |
| 7 | [domain_model.md](domain_model.md) | Conceptual entities and ownership behind the contracts |
| 8 | [backend_integration_requirements.md](backend_integration_requirements.md) | Requirements on the separate backend |
| 9 | [configuration_specification.md](configuration_specification.md) | Client JSON configuration (schema 1.0) |
| 10 | [extension_architecture.md](extension_architecture.md) | Custom workflows |
| 11 | [design_system.md](design_system.md) | Design system and design process |
| 12 | [build_generation_specification.md](build_generation_specification.md) | Dart CLI build workflow |
| 13 | [testing_strategy.md](testing_strategy.md) | Frontend tests (no backend required) |
| 14 | [architecture_decision_records.md](architecture_decision_records.md) | Decisions and their status |
| 15 | [development_roadmap.md](development_roadmap.md) | Frontend and build-tool roadmap |
| 16 | [phase_0_review.md](phase_0_review.md) | Scope, open questions, risks, readiness |

## Single source of truth

| Topic | Owner |
|-------|-------|
| Role and permission names | user_roles_and_flows.md |
| Frontend identity flows | authentication_and_identity.md |
| Data layer, mock engine, data source selection | mobile_architecture.md |
| HTTP conventions, envelope, errors, nullability | api_contract.md |
| Endpoints, models, mock behavior per module | api/*.md |
| Backend requirements | backend_integration_requirements.md |
| Feature keys, workflow IDs, environments, JSON fields | configuration_specification.md |
| Workflow registry | extension_architecture.md |
| CLI commands and outputs | build_generation_specification.md |
| Decision status | architecture_decision_records.md |
| Questions and risks | phase_0_review.md |

## Terminology

| Term | Meaning |
|------|---------|
| **Client application** | One branded, store-distributed app identified by `clientId`; mode `event` or `organization`. Not the same as an organization: one organization can own several client applications |
| **Organization** | Tenant owning events, members and content |
| **Identity realm** | `global` account namespace or the app organization's namespace |
| **Account** | A user account in exactly one realm; the app acts as one account at a time |
| **Organization membership** | Access relationship with an organization (not the Membership business module) |
| **Session (agenda)** | A scheduled program item; feature key `sessions` |
| **Data source** | Mock or remote implementation of a module's data contract |
| **Mock mode / api mode** | Which data sources DI registers, chosen by the configured environment |
| **Build variant** | `production` (entrypoint `lib/main.dart`, mock code not in the program; every module resolves to `api`) or `mock` (entrypoint `lib/main_mock.dart`; at least one module resolves to `mock`). Build metadata records the mock variant as `variant: "demo"` |
| **`demo` environment** | The environment name for previews without a backend: every module `mock`, no overrides. Always builds the mock variant |
| **Demo build** | Any mock-variant build: the `demo` environment, or `development`/`staging` with at least one module resolving to `mock`. Uses the demo identity (separate `.demo` app IDs, demo display name) and a "Demo" badge |
| **App identity** | Application ID, bundle ID and display name. Follows the variant: mock variant → demo identity; production variant → production identity, also for all-`api` `development`/`staging` builds, which can therefore replace an installed production app |
| **Attached mock** | A mocked module running while identity modules use the real API; it uses the real account ID but never the token |
| **Contract status** | Draft → Proposed → Agreed → Implemented → Verified → Deprecated ([api_contract.md §11](api_contract.md#11-contract-lifecycle-approval-and-change-management)) |
| **Workflow** | An approved, compiled implementation selected by ID in configuration |
