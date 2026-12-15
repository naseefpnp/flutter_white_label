# Extension and Custom Workflow Architecture

Status: **Draft for review** · Owner topic: workflow registry, extension rules, client-specific workflow lifecycle

## 1. Goals

Support meaningful differences between clients while keeping one codebase:

- shared core features,
- configurable feature selection,
- custom dashboard layouts,
- custom registration workflows,
- custom event details,
- approved client-specific business workflows.

Constraints: JSON selects an approved implementation; it never executes code. Avoid a general plugin system.

## 2. Customization ladder

Use the lowest rung that satisfies the requirement. Moving up a rung needs justification in the pull request.

| Rung | Mechanism | Example | Needs code? |
|------|-----------|---------|-------------|
| 1 | Server data | Registration form fields, event content, certificate text | No |
| 2 | Branding tokens | Colors, logo, fonts | No |
| 3 | Feature selection and typed options | Enable sessions; hide tracks | No |
| 4 | Navigation configuration | Tab order, labels, icons | No |
| 5 | Workflow parameters | Dashboard sections and their order | No |
| 6 | New **reusable** workflow variant | `registration.approval_required` | Yes (shared) |
| 7 | Client-specific workflow | A client's unique abstract-submission flow | Yes (isolated) |

Rule: a client-specific workflow (rung 7) must be written so another client could use it, unless it depends on that client's proprietary rules. Name it by **capability**, not by client (`custom.abstract_submission`, not `custom.acme`).

## 3. Workflow concept

A workflow is a compiled Dart implementation of a **slot**. Slots are fixed extension points in the app:

| Slot | What it controls | Contract |
|------|------------------|----------|
| `dashboard` | The mode home screen layout and sections | Builds the home route widget from `AppScope`, entitlements and params |
| `registration` | The registration flow for an event | Given `EventScope` and registration type, runs the flow; uses Registration feature repositories and the server-defined form |
| `eventDetails` | Event home/details layout | Builds event home widget from `EventScope` and params |
| `custom` | Additional business flows with an entry route under `/w/<id>` | Declares routes, navigation destination and required features |

### 3.1 Workflow descriptor

Each implementation registers a descriptor (conceptual fields):

| Field | Purpose |
|-------|---------|
| `id` | Stable string, `<slot>.<name>` |
| `slot` | One of the slots |
| `allowedModes` | `event`, `organization` or both |
| `requiredFeatures` | Feature keys that must be enabled |
| `paramsSchema` | Typed parameter definition (Freezed model + validator) |
| `serverWorkflowKey` | For flows with server rules (for example registration), the matching `workflowKey` the API returns ([api/registration.md](api/registration.md#41-registrationtype)) |
| `mockSupport` | The mock data source behavior the workflow needs (always required; a workflow cannot ship without mock behavior) |
| `build` / `routes` | Factory producing widgets or routes |
| `status` | `stable`, `experimental` (experimental cannot be used in production builds) |

Parameter schemas are part of `packages/client_config` validation so the CLI validates params without running Flutter.

### 3.2 Registry

```mermaid
flowchart LR
  J[client.json<br/>workflows.registration.id] --> V[CLI validation<br/>against registry manifest]
  V --> G[generated/extension_registrant.dart<br/>imports selected workflows only]
  G --> R[WorkflowRegistry at startup]
  R --> S[Slot host widget / router]
```

- Core workflows (`*.standard`) are always registered.
- Custom workflows are included only when selected. The CLI generates `lib/generated/extension_registrant.dart` that imports only the selected custom workflow libraries. Unselected custom workflow libraries are then not in the program's import graph, so they are not compiled into that client's binary, **provided nothing else imports them**. That condition is enforced, not assumed: an import-boundary rule allows only the generated registrant to import `lib/workflows/custom/**`, and the CLI's import-graph check (the same mechanism used for mock exclusion, [mobile_architecture.md §7.2](mobile_architecture.md#72-how-production-builds-exclude-mock-code)) fails the build if an unselected custom workflow is reachable. Benefit: smaller apps and no other client's specific logic shipped in a client's app.
- The CLI reads a **registry manifest** (`lib/workflows/manifest.json` or a Dart constant in `packages/client_config`, decided in Phase 1) listing every approved workflow ID, slot, modes, required features and library path.
- At runtime, if config selects an ID not present in the registry (should be impossible after CLI validation), startup fails with a configuration error.

### 3.3 API counterpart and mock behavior

Workflows that change business rules need API support. Example: `registration.approval_required` expects registration types with `workflowKey: approval_required`, whose submissions return `pending` and later become `confirmed` or `rejected`. The app workflow is presentation and orchestration; **the API enforces the rules**. The app never decides that a registration is confirmed.

For every such workflow:

1. The expected API behavior is documented in the relevant `docs/api/*.md` file (new fields, statuses or endpoints go through the contract change process).
2. The mock data source implements that behavior so the workflow is fully demonstrable and testable without a backend.
3. The backend project implements the server side later, selected by data (`workflowKey`), never by client ID (requirement for the backend project).

## 4. Developing a new client-specific workflow

1. **Request and triage.** Product confirms the requirement cannot be met by rungs 1–6. Document it in an ADR-lite note in the PR description: problem, why existing workflows do not fit, reuse potential.
2. **Design.** Define slot, ID, params schema, required features, allowed modes, API contract changes, mock behavior, UX design (design review per [design_system.md](design_system.md#7-design-process-before-implementation)).
3. **Implement.**
   - App: `lib/workflows/<slot>/<name>/` or `lib/workflows/custom/<name>/`. Uses feature public APIs and repositories; no direct Dio calls; no `clientId` checks.
   - API: update `docs/api/*.md` if the workflow needs new contract elements; implement the matching mock data source behavior. Server implementation is handed to the backend project.
   - Register the descriptor in the manifest.
4. **Test.** Unit tests for params validation and Cubits; widget tests for screens; golden tests with at least two different brandings; integration test that runs the workflow in mock mode; remote data source tests with mocked HTTP for any new endpoints; mock/remote parity tests.
5. **Review.** Code owners for `workflows/` approve. Checklist: no client conditionals, accessibility, error states, analytics events (if any), documentation of params.
6. **Include in a build.** Add the workflow ID to `client.json`, run `wl validate`, then `wl prepare` and build. Build metadata records the workflow IDs and their versions.
7. **Lifecycle.** Workflows are versioned with the app. A breaking change to params requires a new ID (`custom.abstract_submission_v2`) or a config schema migration. Workflows unused by any client for two releases are candidates for removal (`wl audit-workflows` lists usage across `clients/`).

## 5. Guardrails

| Risk | Guardrail |
|------|-----------|
| Client conditionals spread through code | Lint rule forbidding `clientId` comparisons; review checklist |
| Plugin over-engineering | Only four slots; add a new slot only via ADR |
| JSON as a programming language | Params are typed values only: no expressions, conditions, scripts or remote code |
| Workflow bypassing security | Workflows use repositories; the API enforces rules |
| Workflow only works with a backend | Mock behavior is mandatory for every workflow |
| Custom code leaking to other clients | Generated registrant includes only selected workflows |
| Divergent quality | Same test and accessibility gates as core features |

## 6. Dashboard composition (example of parameters, not code)

`dashboard.event_standard` params:

| Param | Type | Default |
|-------|------|---------|
| `sections` | ordered list of `hero`, `countdown`, `announcements`, `nextSessions`, `quickLinks`, `myRegistration` | `["hero", "nextSessions", "quickLinks"]` |
| `showCountdown` | bool | `true` |
| `quickLinks` | list of destinations (same enum as navigation) | derived from enabled features |

Sections requiring disabled or non-entitled features are skipped at runtime and rejected at validation if the feature is disabled in config.
