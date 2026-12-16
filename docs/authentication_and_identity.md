# Authentication and Identity — Frontend Flows and API Integration Requirements

Status: **Draft for review (revised for Flutter-only scope)** · Owner topic: identity concepts as seen by the app, frontend flows, session handling, account switching, identity requirements on the future API

The backend identity system is **out of scope** for this repository. This document defines (1) what the app does, (2) the API behavior it expects (contracts in [api/authentication.md](api/authentication.md) and [api/profile.md](api/profile.md)), and (3) security requirements the separate backend must satisfy. In mock mode, the mock authentication layer simulates all of it ([api/authentication.md §6](api/authentication.md#6-mock-implementation-behavior)).

## 1. Concepts the app relies on

| Concept | Meaning for the app |
|---------|--------------------|
| **Identity realm** | `global` (shared accounts across apps that accept it) or `organization` (accounts belonging to the app's organization). The app learns accepted realms and their methods from bootstrap |
| **Account** | Belongs to exactly one realm. The app always acts as **one** account at a time |
| **Authentication identity** | A way to sign in to an account (verified email, phone, password, future SSO) |
| **Linked account** | A global account and an organization account the user has linked after proving control of both and consenting. Not merged |
| **Organization membership** | The account's access relationship with the app's organization |
| **Event access** | Whether the account can use attendee features of an event (`EventAccess` in [api/events.md](api/events.md)) |

The same email can exist as a global account and as an organization account; they are different accounts until linked. **Matching email addresses never link accounts.**

## 2. Sign-in entry (global and organization login)

1. The sign-in screen reads `bootstrap.auth.realms`.
2. One accepted realm: show its sign-in form directly.
3. Two accepted realms: show a realm choice using client-configurable labels (for example "Sign in with your platform account" / "Sign in with your society member account"). Labels come from configuration (Q-51), not from code.
4. Each realm offers only its configured methods (`email_otp`, `email_password`, `phone_otp`; `sso` later).
5. Organization login sends `realm: organization`; the organization is implied by the app (`X-Client-App`), never chosen by the user.

## 3. Frontend flows

All flows are implemented in `features/authentication` with Cubits/BLoCs; each step's API is referenced.

### 3.1 OTP sign-in and registration (sign-up)

```mermaid
stateDiagram-v2
  [*] --> EnterIdentifier
  EnterIdentifier --> EnterCode: POST /auth/challenges (202)
  EnterCode --> EnterCode: otp_invalid (show remaining attempts)
  EnterCode --> EnterIdentifier: challenge_expired
  EnterCode --> Authenticated: verify → authenticated
  EnterCode --> CompleteProfile: verify → signup_required
  CompleteProfile --> Authenticated: POST /auth/signup (201)
  Authenticated --> AcceptLegal: requiresConsent not empty
  AcceptLegal --> [*]
  Authenticated --> [*]
```

- The app never learns whether an account exists before code verification (the API responds identically).
- Resend button follows `resendAvailableAt`.
- Sign-up collects only the fields required by the contract plus legal consent with the current versions from bootstrap.

### 3.2 Password sign-in

`POST /auth/password/login` → session. `invalid_credentials` shows one generic message. Offered only where the realm lists `email_password`.

### 3.3 Forgot password and account recovery

- Password realms: identifier → `POST /auth/challenges` with `purpose: recovery` → code → `password_reset_allowed` → new password → `POST /auth/password/reset` (204) → back to sign-in with a confirmation message.
- OTP-only realms: recovery equals sign-in by OTP (the verify step returns `authenticated`).
- Lost access to all channels: the app shows organization- or platform-specific help text and the support contact from configuration (`links.supportEmail`). No in-app flow (Q-33).

### 3.4 Session lifecycle and expiration

| Event | App behavior |
|-------|-------------|
| App start with stored tokens | Restore session; validate lazily (first API call); refresh if access token expired |
| Access token near expiry | Proactive refresh shortly before `accessTokenExpiresAt` |
| `401 unauthenticated` | `AuthenticatedExecutor` refreshes once (single in-flight refresh) and retries the request |
| `401 refresh_token_invalid` / `auth_token_client_mismatch` | Clear tokens and user-scoped state; show "Your session has expired. Please sign in again."; keep the current route to return to after sign-in where safe |
| `403 account_inactive` | Sign out; show account status message |
| First launch after reinstall | Clear any tokens left in iOS Keychain from a previous install |

**Implementation status (Phase 1 step 5, session core only).**

- *Implemented:* restoring the stored session at startup (one secure-storage read, no network request); refreshing 60 seconds or less before `accessTokenExpiresAt`; on `401 unauthenticated`, one shared refresh and one retry; ending the session (tokens cleared, signed out as expired) on `refresh_token_invalid` or `auth_token_client_mismatch`, on a refresh token already expired by the device clock, or when a request is rejected again after a refresh. An unspecified `401 unauthenticated` from the refresh endpoint keeps the session and is reported as an unexpected response. Details: [mobile_architecture.md §8](mobile_architecture.md#8-networking-core-corenetwork-coreauth_session-coreerrors).
- *Phase 3:* the expiry message, returning to the current route after sign-in, signing out on `403 account_inactive` (step 5 only maps it to `AccountInactiveFailure`), and clearing user-scoped state.
- *Not implemented, unresolved:* clearing Keychain tokens after a reinstall (ADR-026).

### 3.5 Logout

`POST /auth/logout` (best effort) → clear tokens, user caches, capabilities, push token registration, then navigate to the public home or sign-in. Network failure does not block local logout.

### 3.6 Re-authentication (step-up)

Sensitive actions (link, unlink, add or remove identity, delete account) may return `401 reauthentication_required`. The app opens a re-authentication sheet (OTP or password per realm), then retries the original action automatically.

### 3.7 Linked accounts

Entry: Profile → Linked accounts (`GET /me/links`).

```mermaid
sequenceDiagram
  participant U as User
  participant A as App
  participant API as API (mock or remote)
  U->>A: Link an organization account
  A->>API: POST /me/link-requests (may require re-auth)
  API-->>A: LinkRequest pending
  U->>A: Enter target account identifier
  A->>API: POST /me/link-requests/{id}/challenge
  U->>A: Enter code sent to the target account
  A->>API: POST /me/link-requests/{id}/verify
  API-->>A: target_verified + consent text
  A->>U: Consent screen (verbatim text, explicit checkbox)
  U->>A: Confirm
  A->>API: POST /me/link-requests/{id}/confirm (Idempotency-Key)
  API-->>A: LinkedAccount
```

- The consent screen shows the server-provided text verbatim; the confirm button is disabled until the user explicitly accepts.
- Unlink: confirmation dialog explaining that data stays with each account → `DELETE /me/links/{linkId}`.
- Linking options are hidden when no accepted realm has `linkingAllowed`.

### 3.8 Account switching

- Profile shows the acting account and linked accounts where `switchAvailableInThisApp` is true.
- Switch: `POST /auth/switch` → new session for the target account. If `reauthentication_required` (realm policy `switchRequiresReauth`), re-authenticate **as the target account** and retry.
- After switching, the app resets all user-scoped state (Cubits, caches, capabilities, schedule, notifications) and reloads the current mode home. Data from one account must never appear under another.
- The app header or profile shows which account is active (realm label and organization name).

### 3.9 Account deletion

Profile → Delete account → consequences screen (including unlinking and retention notes, Q-14) → re-authentication → `POST /me/deletion-request` → local sign-out → confirmation screen. Cancellation is possible by signing in during the grace period (`DELETE /me/deletion-request`).

### 3.10 Invitations

Deep link `/invite/:token` → preview (`GET /invitations/{token}`) → sign in if needed → accept. On `invitation_email_mismatch`, explain and offer to switch or sign in with another account.

## 4. Token storage in the app

| Item | Storage |
|------|---------|
| Access token | Memory; also secure storage for cold start |
| Refresh token | Secure storage only (Keychain / Keystore-backed) |
| Device ID | Generated on first launch; secure storage |
| Account summary | Memory + non-sensitive cache for fast start |

Phase 1 step 5 stores the access and refresh tokens together with the account ID as one secure-storage entry, bound to the environment and API base URL; a session saved for another binding is cleared at startup instead of being used. The device ID is a random UUID kept in secure storage. The account summary cache is not implemented yet.

Tokens are never logged, never put in URLs and never included in crash reports. Mock tokens (`mock-…`) are never sent to a real API.

**No cross-app single sign-on:** each branded app is a separate store app with its own storage. A global account works in every app that accepts the global realm, but the user signs in separately in each (Q-30).

## 5. Authorization in the app

- Capabilities (`GET /me/capabilities`) decide what the UI shows; the API decides what is allowed.
- Feature flags and capabilities are never security controls.
- `403`/`404` responses always win over local assumptions.

## 6. Identity requirements on the future API

These are requirements for the separate backend project, preserved from the original Phase 0 design. Details and rationale: [backend_integration_requirements.md](backend_integration_requirements.md#4-identity-and-authentication-requirements).

1. Realms: exactly one global realm; at most one realm per organization; uniqueness of verified identifiers per realm.
2. Client application acceptance: the API rejects sign-in in realms the app does not accept, and never accepts another organization's realm.
3. Linking: only global ↔ organization; at most one link per organization realm per global account; full proof of control of both accounts plus explicit, recorded consent; never based on matching emails.
4. Requests act as exactly one account; switching issues tokens for the linked account; no merging of permissions.
5. Unlinking moves no data.
6. Tokens: short-lived access tokens, rotating refresh tokens with reuse detection, bound to the issuing client application and device.
7. No account enumeration in challenge, recovery or linking responses.
8. Recovery uses verified channels of the same account only; recovery never grants access to linked accounts beyond switching rules.
9. Lifecycle: membership end, organization offboarding and account deletion revoke tokens and links as specified.
10. Audit and user notification for link, unlink, switch, recovery and security changes.

## 7. Account lifecycle as visible in the app

| Account status | App behavior |
|----------------|-------------|
| `active` | Normal |
| `pending_deletion` | Banner with scheduled date and "Cancel deletion" |
| locked / suspended / deactivated (API returns `account_inactive`) | Sign out with explanatory message and support contact |

Membership ended: organization-only content disappears after the next capabilities/membership refresh; the global account itself stays usable.

## 8. Open questions (frontend-relevant)

| ID | Question |
|----|----------|
| Q-26 | Which sign-in methods at launch? (Mock supports all.) |
| Q-27 | MFA for staff roles? (Would add a step to the flows.) |
| Q-29 | Device/session management UI in MVP? |
| Q-30 | Is separate sign-in per app acceptable? |
| Q-31 | Can linking start from an app that accepts only one realm? |
| Q-32 | Combined views across linked accounts or profile prefill? |
| Q-33 | Help content when all recovery channels are lost |
| Q-51 | Realm choice labels: per-client configuration text? |
