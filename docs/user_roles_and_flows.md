# User Roles and Flows

Status: **Draft for review** · Owner topic: role names, permission catalog, user journeys

## 1. Role model overview

Roles are always assigned **within a scope**. A user's effective permissions for a request are the union of permissions from role assignments that apply to the resource's scope, after the client application scope check. Enforcement is the backend's responsibility ([backend_integration_requirements.md](backend_integration_requirements.md#5-authorization-requirements)); the app uses these names to interpret `GET /me/capabilities`, and the mock layer assigns them to seeded accounts.

| Scope | Meaning |
|-------|---------|
| `platform` | The whole platform. Only for internal staff. |
| `organization` | One organization and everything it owns. |
| `event` | One event. |

Recommendation to the backend project: roles and their permissions are defined **in code** (a static catalog, versioned with the backend), not in the database, so that role changes are reviewed and tested. Role **assignments** are data. Custom per-organization roles are not in scope (Q-21).

## 2. Roles

### 2.1 Platform roles (internal only; never usable through client mobile apps)

| Role | Description |
|------|-------------|
| `platform_admin` | Full administration, client onboarding, organization lifecycle |
| `platform_support` | Read-mostly access for support; audited; can trigger account recovery assistance under procedure |

### 2.2 Organization roles

| Role | Description |
|------|-------------|
| `org_owner` | Accountable owner. Manages admins and organization settings |
| `org_admin` | Manages members, events, content, registrations |
| `org_staff` | Limited operational access across events (for example check-in for all events) |
| `org_member` | Belongs to the organization; gets member-only access defined by events and modules |

### 2.3 Event roles

| Role | Description |
|------|-------------|
| `event_admin` | Manages one event's configuration and content |
| `event_organizer` | Operational staff for one event |
| `event_moderator` | Moderates community content in the event's spaces |
| `event_checkin` | Can check attendees in (Q-05: is check-in in the mobile app?) |
| `event_speaker` | Linked to a speaker profile; can see their own session details |
| `event_attendee` | Has access to the event's attendee features |

`event_attendee` is normally **derived** from an active event access grant rather than assigned manually (see `EventAccess` in [api/events.md](api/events.md#42-eventaccess)).

### 2.4 Role inheritance

- `org_owner` ⊇ `org_admin` ⊇ `org_staff`.
- Organization roles imply nothing about other organizations.
- `org_admin` has `event_admin` permissions on every event of that organization.
- There is no inheritance across realms or linked accounts. A link never grants a role.

## 3. Permission catalog (initial)

Format: `<module>.<resource>.<action>`. The backend checks permissions; the app may read a summarized capability list from the API to decide what to show.

| Permission | Granted to |
|-----------|-----------|
| `events.event.view` | public (for public events), `event_attendee`, all event and org roles |
| `events.event.manage` | `event_admin`, `org_admin` |
| `sessions.session.view` | same as `events.event.view` unless session is restricted |
| `sessions.session.manage` | `event_admin`, `event_organizer` |
| `sessions.schedule.manage_own` | any authenticated user with event access |
| `speakers.speaker.view` | same as event view |
| `speakers.speaker.manage` | `event_admin` |
| `speakers.profile.edit_own` | `event_speaker` (Q-22: can speakers edit their own profile?) |
| `registrations.registration.create_own` | authenticated users meeting the registration type's eligibility |
| `registrations.registration.view_own` | registrant |
| `registrations.registration.manage` | `event_admin`, `event_organizer` |
| `registrations.checkin.perform` | `event_checkin`, `event_organizer`, `org_staff` |
| `community.post.create` | users with access to the space |
| `community.post.moderate` | `event_moderator`, `event_admin`, `org_admin` |
| `membership.subscription.view_own` | `org_member` |
| `membership.program.manage` | `org_admin` |
| `cme.claim.create_own` | users with event access and attendance evidence |
| `cme.award.manage` | `event_admin`, `org_admin` |
| `certificates.certificate.view_own` | owner |
| `certificates.certificate.verify` | public (by verification code; returns minimal data) |
| `certificates.certificate.issue` | `event_admin`, `org_admin`, system jobs |
| `org.member.manage` | `org_admin` |
| `org.settings.manage` | `org_owner` |
| `notifications.message.send` | `event_admin`, `org_admin` |

## 4. User journeys

Notation: steps are numbered; branches use letters. "Server" means the API enforces the step (the separate backend in api mode, the mock layer in mock mode).

### 4.1 First launch (both modes)

1. App starts, loads bundled configuration, validates it.
2. App calls the bootstrap endpoint with its client ID and version.
3. Server returns: application status, minimum supported version, server entitlements, accepted realms, legal document versions.
4. a. Application disabled → "not available" screen. b. Version unsupported → update screen. c. Otherwise continue.
5. App shows the branded onboarding (optional; part of the dashboard/onboarding workflow) and then the public home or sign-in, depending on whether the event or organization allows anonymous browsing (Q-23).

### 4.2 Event mode — attendee

1. Opens app → event home (dashboard workflow for the event).
2. Browses event details, agenda, speakers (if anonymous browsing allowed, else signs in first).
3. Signs in or creates an account in an accepted realm.
4. Registers: selects registration type → completes server-defined form → submits → status `pending`, `confirmed` or `waitlisted` according to the workflow. Payment: Q-08.
5. Adds sessions to personal schedule; receives reminders.
6. During event: live agenda, notifications, community (if enabled), check-in (Q-05).
7. After event: claims CME credits (if enabled), downloads certificate, gives feedback (not in scope unless requested).

### 4.3 Organization mode — member

1. Opens app → organization home.
2. Signs in (global or organization realm as accepted by the app).
3. Sees organization announcements, membership status (if enabled), upcoming events.
4. Opens the event directory → filters → opens an event → event context (same screens as event mode).
5. Registers for events; member-only registration types are available when the server confirms an active organization membership.
6. Views CME transcript across the organization's events; downloads certificates.

### 4.4 Organization mode — non-member visitor

1. Opens app → organization home with public content.
2. Sees public events only. Member-only events are hidden or shown as locked depending on event visibility settings (Q-24).
3. Can create a global account (if accepted) and register for public events.
4. Can request or purchase membership if the membership module supports it (Q-12).

### 4.5 Speaker

1. Is invited by an event admin (invitation to an email address).
2. Accepts the invitation by signing in or creating an account; the server links the speaker profile to the account after the invitation token and the signed-in account's verified email match the invitation (or after explicit acceptance; never silently).
3. Sees "My sessions", session details and their profile.

### 4.6 Event staff (check-in), conditional on Q-05

1. Staff member with `event_checkin` signs in.
2. Staff-only navigation entry appears (server capability list confirms role).
3. Scans attendee QR code (opaque payload; see [api/registration.md](api/registration.md)) or searches attendee.
4. Server validates the registration and records check-in; app shows result.

### 4.7 Account linking

1. Signed in with account A (for example global).
2. Opens Profile → Linked accounts → "Link an organization account".
3. Authenticates fully as account B (organization realm) in the same flow.
4. Sees a consent screen describing what linking means.
5. Confirms → server creates the link and notifies both accounts' verified channels.
6. Can now switch between A and B without signing in again, within the policy described in [authentication_and_identity.md](authentication_and_identity.md#38-account-switching).

### 4.8 Account deletion

1. Profile → Delete account → explanation of consequences (including linked accounts, certificates and CME retention, Q-14).
2. Recent re-authentication required.
3. Server marks the account `pending_deletion`, revokes tokens and links, and schedules deletion after a grace period (Q-25).
4. Confirmation sent to the verified channel.

### 4.9 Organization removes a member

1. `org_admin` removes membership (backend-side administration, Q-03; not part of this app).
2. Server ends the organization membership, revokes event access grants derived from it, and revokes the member's organization roles.
3. If the account is in the organization's realm: account is deactivated per policy (see identity lifecycle).
4. If the account is global: the global account remains; only the organization relationship ends.

## 5. Mode-to-feature matrix

| Feature | Event mode | Organization mode |
|---------|-----------|-------------------|
| Organization home | — | ✓ |
| Event directory | — | ✓ |
| My events | — | ✓ |
| Event home / details | ✓ (fixed event) | ✓ (selected event) |
| Agenda, speakers, registration | ✓ | ✓ (inside event context) |
| Community | ✓ event spaces | ✓ organization and event spaces |
| Membership programs | Q-06 | ✓ |
| CME | ✓ event credits | ✓ event credits and transcript |
| Certificates | ✓ event | ✓ all organization certificates |
| Notifications | ✓ | ✓ |
| Profile, linked accounts, deletion | ✓ | ✓ |
