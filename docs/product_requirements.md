# Product Requirements

Status: **Draft for review** · Owner topic: objectives, modules, functional and non-functional requirements

Labels used in this document:

- **[Approved]**: stated in the Phase 0 brief.
- **[Assumption]**: a working assumption that needs confirmation. Each links to an open question.
- **Q-xx**: open question tracked in [phase_0_review.md](phase_0_review.md).

## 1. Product objectives

1. **[Approved]** Produce multiple independent, branded event applications from one Flutter codebase, without a separate Flutter project per client.
2. **[Approved]** Support two application modes: `event` (one fixed event) and `organization` (an organization with many events).
3. **[Approved]** Every client application can be published independently to Google Play and the Apple App Store under its own name, icon, package ID and bundle ID.
4. **[Approved]** Allow an organization to own several applications: one organization application and any number of event applications. **[Approved, Q-01 resolved 2026-12-15]** A client application is not an organization: client applications, organizations and events are separate concepts, and one organization can have multiple client applications.
5. **[Approved]** Support meaningful per-client differences (branding, features, navigation, approved custom workflows) driven by JSON configuration, without arbitrary code in configuration.
6. **[Approved]** All clients will be served by one shared multi-tenant backend with strict tenant isolation. **The backend is a separate project** (see section 1.1); this repository documents the API contracts it must implement.
9. **[Approved, scope revision 2026-12-15]** The complete frontend (both modes, all screens and interactions) is built and demonstrable with realistic mock data, without any backend, and switches to the real API later by configuration only.

### 1.1 Repository scope (revised 2026-12-15)

| In this repository | Not in this repository |
|--------------------|------------------------|
| One Flutter codebase for event and organization modes | Backend implementation (API, database, queues, auth server, deployment) |
| JSON-driven client configuration, branding, features, navigation, approved workflows | Management dashboard (deferred) |
| Mock data sources for every module, plus remote data sources ready for the API | Data administration tools |
| Local Dart CLI for preparing and building client apps | CI/CD (later phase) |
| API contracts per module (`docs/api/`) and backend integration requirements | |
7. **[Approved]** Support both shared (global) identities and organization-specific identities, with verified, consented linking.
8. Make adding a new client a predictable, mostly configuration-driven activity. Target for a client that uses only existing features and workflows: no application code changes. **[Assumption]** No numeric target for onboarding time has been given (Q-02).

### Non-objectives for the first release

- Management dashboard (deferred **[Approved]**). Data administration is the backend project's concern (Q-03); the frontend uses mock data until then.
- Backend implementation (separate project).
- Web or desktop client applications. **[Approved, Q-04 resolved 2026-12-15]** The initial product targets Android and iOS only; removal of the web, Windows, Linux and macOS platform targets is an approved Phase 1 action (ADR-011).
- Microservices, per-tenant databases, or per-client backends.
- Arbitrary runtime plugin loading.

## 2. Target users

| User group | Description | Main goals |
|-----------|-------------|-----------|
| Attendee | Person attending one or more events | Find event information, register, follow the agenda, receive updates, get certificates |
| Organization member | Person belonging to an organization (for example, a professional society member) | Access member-only events and content, track membership and CME credits |
| Speaker | Person presenting at an event | View their sessions, profile and schedule |
| Event staff | Organizer, moderator, check-in staff | Operational actions inside an event (scope depends on Q-05) |
| Organization administrator | Manages the organization | Manage members, events, content (via backend-side tools or the deferred dashboard; not in this repository, Q-03) |
| Platform operator | Internal team running the platform | Onboard clients, generate builds, support users, enforce policy |

**[Assumption]** CME (Continuing Medical Education) indicates healthcare professionals are a significant audience. This affects data protection and certificate retention (Q-13, Q-14).

## 3. Application modes

### 3.1 Shared by both modes

- Branded launch experience, theme, logo, app name, launcher icon.
- Authentication (sign up, sign in, sign out, recovery) through the realms allowed for the application.
- Profile management and account deletion.
- Event detail, agenda, speakers, registration, certificates, CME, community, notifications: the **same feature implementations** in both modes, scoped to an event.
- Configurable navigation and dashboard.
- Forced-update handling and application disable handling.
- Linking and unlinking identities where the organization permits it.

### 3.2 Event mode only

- The application is fixed to one event (`eventId` is set at build time).
- The home or dashboard is the event home. There is no event list or event switcher.
- Organization-level features (membership programs, organization-wide CME transcript) are hidden unless explicitly enabled and allowed for the mode (Q-06).
- After the event ends, the app shows a post-event state (certificates, recordings if available). Behavior after the event's retention window is an open question (Q-07).

### 3.3 Organization mode only

- Organization home or dashboard.
- Event directory: upcoming, ongoing and past events of the organization, filtered by the user's access.
- "My events": events the user has registered for or been granted access to.
- Organization-level features: membership programs, CME transcript across events, organization-level community spaces, organization announcements.
- Entering an event switches into an event context that uses the same event features as event mode.

## 4. Modules

### 4.1 Core modules (always present; cannot be disabled)

| Module | Purpose |
|--------|---------|
| App shell | Initialization, configuration, theme, routing, error states, forced update |
| Authentication | Sign in, sign up, recovery, token handling |
| Profile and account | View and edit profile, linked identities, account deletion |
| Event information | Event detail page (content may be customized by a workflow) |
| Legal | Terms, privacy policy, consent records |

### 4.2 Optional modules (enabled per client application and entitled per organization or event on the server)

| Feature key | Module | Scope | Notes |
|------------|--------|-------|-------|
| `sessions` | Sessions (agenda) | Event | Sessions, tracks, rooms, personal schedule |
| `speakers` | Speakers | Event | Speaker list and profiles |
| `registration` | Registrations | Event | Registration types, forms, status. Payments are an open question (Q-08) |
| `community` | Community | Event or organization | Scope and features need definition (Q-09) |
| `membership` | Membership programs | Organization | Scope needs definition (Q-12) |
| `cme` | CME credits | Event and organization | Accreditation rules unknown (Q-13) |
| `certificates` | Certificates | Event and organization | Attendance and CME certificates, public verification |
| `notifications` | Push and in-app notifications | All | Push provider decision (Q-10) |
| `eventDirectory` | Event directory | Organization mode only | |
| `myEvents` | My events | Organization mode only | |

Feature keys are defined authoritatively in [configuration_specification.md](configuration_specification.md).

**Rule:** Enabling a feature in client JSON controls presentation only. The server decides whether the organization or event is entitled to the module, and whether the user may access it. A feature flag is never a security control.

## 5. Client-specific customization requirements

| Customization | Mechanism | Who can change it |
|---------------|-----------|-------------------|
| App name, package ID, bundle ID, version, launcher icon | Build-time configuration | Platform operator via the CLI |
| Colors, logo, typography | Runtime configuration (bundled) | Platform operator |
| Enabled features and feature options | Runtime configuration, intersected with server entitlements | Platform operator, server entitlement by admin |
| Navigation items and order | Runtime configuration from an approved destination list | Platform operator |
| Dashboard layout | Approved dashboard workflow plus typed parameters | Platform operator; new layouts require development |
| Registration workflow | Approved registration workflow; form fields are server-side data | Developers (workflow), admins (form fields) |
| Event details layout | Approved event-details workflow | Developers |
| Client-specific business workflow | Approved extension, developed and reviewed in the codebase | Developers |
| Content (event text, sessions, speakers) | API data (mock fixtures until the backend exists) | Organization administrators (backend-side, Q-03) |

## 6. Functional requirements

IDs: `FR-SH` shared, `FR-EV` event mode, `FR-OR` organization mode, `FR-AU` authentication and identity, `FR-PL` platform operations.

### 6.1 Shared

| ID | Requirement |
|----|-------------|
| FR-SH-01 | The app loads its bundled configuration at start, validates it, and refuses to start normal operation if it is invalid (shows a non-technical error screen; logs details in non-production builds). |
| FR-SH-02 | The app applies the client's branding to all shared components without client-specific code. |
| FR-SH-03 | The app shows only features that are both enabled in configuration and entitled on the server for the current scope. |
| FR-SH-04 | The app checks its version against the server's minimum supported version and blocks use with an update prompt when unsupported. |
| FR-SH-05 | The app supports deep links to event, session, speaker and certificate screens (domain strategy Q-11). |
| FR-SH-06 | Event detail, agenda, speakers, registration, CME, certificates and community screens are reusable in both modes with no duplicated screens. |
| FR-SH-07 | Users can view and edit their profile fields defined by the platform. Organization-specific profile fields are an open question (Q-15). |
| FR-SH-08 | Users can delete their account from within the app (required by Apple App Store guideline 5.1.1(v)). |
| FR-SH-09 | Users receive push notifications for subscribed topics and can manage notification preferences, subject to Q-10. |
| FR-SH-10 | The app shows consistent loading, empty, error and offline states. |
| FR-SH-11 | Users can view the agenda and build a personal schedule (if `sessions` enabled). |
| FR-SH-12 | Users can register for events using the event's configured registration workflow and server-defined form fields (if `registration` enabled). |
| FR-SH-13 | Users can view and download their certificates; anyone can verify a certificate by its verification code (if `certificates` enabled). |
| FR-SH-14 | Users can claim and view CME credits according to server rules (if `cme` enabled; rules Q-13). |
| FR-SH-15 | Users can participate in community spaces they have access to, report content and block users (if `community` enabled; app store user-generated content rules apply). |
| FR-SH-16 | Localized strings are supported. Languages and RTL support are an open question (Q-16). |
| FR-SH-17 | Every feature works in mock mode with realistic data, latency, validation errors, authentication errors, empty states, server errors, filtering, sorting, pagination and in-memory create/update/delete, without network access. |
| FR-SH-18 | Switching a module or the whole app from mock to API data is a configuration change; no screen or Cubit changes. |

### 6.2 Event mode

| ID | Requirement |
|----|-------------|
| FR-EV-01 | The app is bound to one event fixed at build time. All event-scoped calls use that event. |
| FR-EV-02 | API requirement: the backend's client application record is bound to the same event and rejects requests outside the event's scope ([backend_integration_requirements.md](backend_integration_requirements.md#3-multi-tenancy-and-isolation-requirements), BR-TEN-03). The mock layer enforces the same scope. |
| FR-EV-03 | The app handles event lifecycle states: draft (not visible), upcoming, live, ended, archived. |
| FR-EV-04 | The app does not show other events of the organization unless an approved workflow explicitly enables a link to the organization app or store listing (Q-06). |

### 6.3 Organization mode

| ID | Requirement |
|----|-------------|
| FR-OR-01 | The app shows the organization's events that the user is permitted to see (public events plus events granted by membership, registration or invitation). |
| FR-OR-02 | The user can open any permitted event and use event features within that event's context. |
| FR-OR-03 | The app shows organization-level features (membership programs, CME transcript, organization community) when enabled and entitled. |
| FR-OR-04 | The app never shows events or data from other organizations, even when the signed-in account has memberships elsewhere. |

### 6.4 Authentication and identity

Details in [authentication_and_identity.md](authentication_and_identity.md).

| ID | Requirement |
|----|-------------|
| FR-AU-01 | Each client application declares which identity realms it accepts: global, its organization's realm, or both. The server enforces this. |
| FR-AU-02 | Users can create and use a global account that works across all applications that accept the global realm. |
| FR-AU-03 | Organizations can have organization-specific accounts that exist only within that organization's realm. |
| FR-AU-04 | Users can link a global account and an organization account after proving control of both and giving explicit consent. Matching emails are never enough. |
| FR-AU-05 | Users can unlink accounts. Each account keeps its own data and memberships. |
| FR-AU-06 | Users can recover access to an account using a verified channel of that account only. |
| FR-AU-07 | Removing a user from an organization, or offboarding an organization, follows a defined lifecycle. |

### 6.5 Platform operations

| ID | Requirement |
|----|-------------|
| FR-PL-01 | A platform operator can produce an Android and iOS build for a client from that client's configuration directory with one CLI workflow. |
| FR-PL-02 | Builds are reproducible from the configuration, the code revision and the toolchain versions, and are recorded in build metadata. |
| FR-PL-03 | Invalid configuration or assets fail the build before any native compilation. |
| FR-PL-04 | Signing credentials are never stored in the repository or in client configuration. |
| FR-PL-05 | A client application can be disabled through the API (bootstrap); the app shows a "not available" state. Simulated in mock mode by scenario. |
| FR-PL-06 | The CLI can produce demo builds that use mock data (environment `demo`) for client previews, clearly marked as demo. |

## 7. Non-functional requirements

| ID | Category | Requirement |
|----|----------|-------------|
| NFR-01 | Security | All authorization is enforced by the API (backend requirement BR-AZ-01). The mobile app only hides what the API would refuse anyway. |
| NFR-02 | Security | Tenant isolation is a backend requirement (BR-TEN-01..07). The app never requests or displays data outside its application scope, and the mock layer mirrors this. |
| NFR-03 | Security | Client identifiers are public, non-secret values and never authenticate a caller. |
| NFR-04 | Security | No secrets, passwords, signing keys or executable code in client JSON or in the repository. |
| NFR-05 | Security | Tokens are stored in platform secure storage (Keychain or Keystore-backed). Access tokens are short-lived; refresh tokens rotate. |
| NFR-06 | Security | Transport is HTTPS only (TLS 1.2+). Certificate pinning is an open decision (Q-17). |
| NFR-07 | Privacy | Personal data is minimized, exportable and deletable, subject to legal retention (Q-14). Applicable regulations are not yet known (Q-14). |
| NFR-08 | Maintainability | No client-specific conditionals (`if clientId == ...`) in shared code. Variation goes through configuration, theme and the workflow registry only. Enforced by review and a lint check. |
| NFR-09 | Maintainability | Feature modules have explicit boundaries and do not import each other's internals. |
| NFR-10 | Scalability | API-side scalability is the backend project's responsibility (Q-18). The app supports ETags, pagination and caching to reduce load during live events. |
| NFR-11 | Performance | **[Assumption]** Cold start to first meaningful screen under 3 seconds on a mid-range device; API p95 under 500 ms for read endpoints at expected load. To be confirmed (Q-18). |
| NFR-12 | Availability | **[Assumption]** 99.5% monthly for the API. Needs confirmation (Q-18). Peak load happens during live events. |
| NFR-13 | Accessibility | WCAG 2.2 AA-equivalent contrast and touch targets; screen reader labels; dynamic text scaling. Branding validation rejects colors that fail contrast. |
| NFR-14 | Offline | **[Assumption]** Read-only offline access to the agenda, event details and personal schedule after first load. Needs confirmation (Q-19). |
| NFR-15 | Observability | Structured logs with request IDs, crash reporting in the app (provider Q-20), audit logs for security-relevant actions. |
| NFR-16 | Build predictability | Two builds of the same client from the same revision and toolchain produce functionally identical apps. Build metadata records inputs. |
| NFR-17 | Testability | Each layer is testable in isolation; tenant isolation, authorization and configuration validation have dedicated test suites. |
| NFR-18 | Compliance | Store policies: in-app account deletion, user-generated content moderation, privacy declarations per app, and Apple guideline 4.2.6 on template apps (see risk R-01). |

## 8. Requirements explicitly not decided

These are listed so they are not invented during implementation. Full list with impact: [phase_0_review.md](phase_0_review.md).

- Payments for registrations or membership (Q-08).
- Community feature scope (Q-09).
- Membership module scope (Q-12).
- CME accreditation rules and certificate retention (Q-13, Q-14).
- Languages and RTL (Q-16).
- Administration of data before the dashboard exists (Q-03, backend project).
- When the backend will be available, and therefore when store releases become possible (Q-52).
