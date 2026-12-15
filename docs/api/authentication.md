# API — Authentication and Linked Accounts

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md). Frontend flows: [authentication_and_identity.md](../authentication_and_identity.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Covers global and organization-specific sign-in, OTP verification, sign-up, forgot password, account recovery, token refresh, logout, re-authentication, linked accounts and account switching.

- **Realm** selects which account namespace is used: `global` or `organization`. For `organization`, the organization is implied by the client application (`X-Client-App`); the app never sends an organization ID to sign in.
- Flutter location: `lib/features/authentication/`; token handling in `lib/core/auth_session/`.

## 2. Base URL and authentication

- `{apiBaseUrl}/v1`
- Sign-in, challenge, sign-up, refresh and reset endpoints are public (no bearer token).
- Logout, re-authentication, switching and linking require `Authorization: Bearer`.
- Common headers per [api_contract.md §4](../api_contract.md#4-request-headers).

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | POST | `/auth/challenges` | Public | Start OTP for sign-in, sign-up or recovery |
| 5.2 | POST | `/auth/challenges/{challengeId}/resend` | Public | Resend code |
| 5.3 | POST | `/auth/challenges/{challengeId}/verify` | Public | Verify code; returns session, sign-up ticket or reset ticket |
| 5.4 | POST | `/auth/signup` | Public (ticket) | Complete sign-up |
| 5.5 | POST | `/auth/password/login` | Public | Email and password sign-in |
| 5.6 | POST | `/auth/password/reset` | Public (ticket) | Set new password after recovery |
| 5.7 | POST | `/auth/token/refresh` | Public (refresh token) | Rotate tokens |
| 5.8 | POST | `/auth/logout` | Bearer | Sign out |
| 5.9 | POST | `/auth/reauthenticate` | Bearer | Step-up for sensitive actions |
| 5.10 | GET | `/me/links` | Bearer | List linked accounts |
| 5.11 | POST | `/me/link-requests` | Bearer + recent auth | Start linking |
| 5.12 | POST | `/me/link-requests/{linkRequestId}/challenge` | Bearer | Start proof of control for the target account |
| 5.13 | POST | `/me/link-requests/{linkRequestId}/verify` | Bearer | Verify target account control |
| 5.14 | POST | `/me/link-requests/{linkRequestId}/confirm` | Bearer + idempotency | Confirm link with consent |
| 5.15 | DELETE | `/me/links/{linkId}` | Bearer + recent auth | Unlink |
| 5.16 | POST | `/auth/switch` | Bearer | Switch to a linked account |

## 4. Models

### 4.1 `OtpChallenge` (Dart `OtpChallenge`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `challengeId` | string | No | |
| `purpose` | enum `signin` \| `signup` \| `recovery` \| `link` \| `reauth` \| `add_identity` | No | |
| `channel` | enum `email` \| `phone` | No | |
| `maskedDestination` | string | No | For display, e.g. `a•••@example.com` |
| `codeLength` | integer | No | 4–8; drives the OTP input |
| `expiresAt` | date-time | No | |
| `resendAvailableAt` | date-time | No | Resend button countdown |

### 4.2 `AuthTokens` (Dart `AuthTokens`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `tokenType` | string, always `Bearer` | No | |
| `accessToken` | string | No | Opaque |
| `accessTokenExpiresAt` | date-time | No | App refreshes shortly before expiry |
| `refreshToken` | string | No | Opaque; stored only in secure storage |
| `refreshTokenExpiresAt` | date-time | No | |

### 4.3 `AuthSession` (Dart `AuthSession`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `tokens` | `AuthTokens` | No | |
| `account` | `AccountSummary` ([profile.md §4.1](profile.md#41-accountsummary)) | No | The acting account |
| `requiresConsent` | list of enum `terms` \| `privacy` | No (may be empty) | Non-empty → app shows updated legal consent before continuing |

### 4.4 `ChallengeVerification` (Dart sealed class `ChallengeVerification`, discriminator `result`)

| `result` | Extra fields | Dart subtype |
|----------|-------------|--------------|
| `authenticated` | `session: AuthSession` (No) | `ChallengeAuthenticated` |
| `signup_required` | `signupTicket: string` (No), `ticketExpiresAt: date-time` (No) | `ChallengeSignupRequired` |
| `password_reset_allowed` | `resetTicket: string` (No), `ticketExpiresAt` (No) | `ChallengePasswordResetAllowed` |
| `verified` | `reauthenticatedUntil: date-time` (Yes), `linkRequestId: string` (Yes) | `ChallengeVerified` (reauth, link, add_identity) |
| any other value | — | `ChallengeUnknownResult` → `UnexpectedResponseFailure` |

### 4.5 `LinkedAccount` (Dart `LinkedAccount`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `linkId` | string | No | |
| `account` | `LinkedAccountSummary` | No | |
| `linkedAt` | date-time | No | |
| `switchAvailableInThisApp` | boolean | No | False when this app does not accept the linked account's realm |

`LinkedAccountSummary`: `id` (No), `realmType` enum (No), `organizationName` string (Yes; present for organization realm), `displayName` string (Yes), `maskedEmail` string (Yes).

### 4.6 `LinkRequest` (Dart `LinkRequest`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `linkRequestId` | string | No | |
| `targetRealmType` | enum `global` \| `organization` | No | |
| `status` | enum `pending` \| `target_verified` \| `confirmed` \| `expired` \| `cancelled` | No | |
| `expiresAt` | date-time | No | |
| `targetAccount` | `LinkedAccountSummary` | Yes | Present after `target_verified` |
| `consent` | `LinkConsent` | Yes | Present after `target_verified` |

`LinkConsent`: `version` string (No), `text` string (No; localized, shown verbatim on the consent screen).

## 5. Endpoints

### 5.1 POST `/auth/challenges`

Starts an OTP challenge. **The response is identical whether or not an account exists** (prevents account enumeration).

**Request body**

```json
{ "realm": "global", "purpose": "signin", "channel": "email", "identifier": "alex.morgan@example.com" }
```

| Field | Type | Required | Validation |
|-------|------|----------|-----------|
| `realm` | enum `global` \| `organization` | Yes | Must be accepted by the app (bootstrap) |
| `purpose` | enum `signin` \| `signup` \| `recovery` | Yes | `signup` only if realm `signupAllowed` |
| `channel` | enum `email` \| `phone` | Yes | Must be an allowed method for the realm |
| `identifier` | string | Yes | Email: RFC 5322 simplified, ≤ 254 chars, trimmed, lowercased by server. Phone: E.164 |

**Success — 202**

```json
{
  "data": {
    "challengeId": "01JFB1C2D3E4F5G6H7J8K9M0NP",
    "purpose": "signin",
    "channel": "email",
    "maskedDestination": "a•••@example.com",
    "codeLength": 6,
    "expiresAt": "2027-03-01T10:25:30Z",
    "resendAvailableAt": "2027-03-01T10:16:30Z"
  }
}
```

**Errors:** `422 validation_failed`; `403 auth_realm_not_accepted`; `403 auth_method_not_allowed`; `429 rate_limited`.

```json
{
  "type": "https://errors.example-platform.com/rate_limited",
  "title": "Too many requests.",
  "status": 429,
  "code": "rate_limited",
  "detail": "Please wait before requesting another code.",
  "requestId": "01JFB1M8W1C2D3E4F5G6H7J8KM",
  "retryAfterSeconds": 60
}
```

**Dart mapping:** `AuthenticationRepository.requestChallenge(ChallengeRequest) → Result<OtpChallenge>`.

**Mock behavior:** Always 202 for valid input. `ratelimited@example.com` → 429 with `retryAfterSeconds: 60`. Realm `organization` when the configuration does not accept it → 403.

### 5.2 POST `/auth/challenges/{challengeId}/resend`

**Request body:** none. **Success — 202:** updated `OtpChallenge` (new `resendAvailableAt`).
**Errors:** `404 not_found` (unknown or expired challenge), `429 rate_limited` (before `resendAvailableAt`).
**Mock:** enforces `resendAvailableAt` (30 s in mock).

### 5.3 POST `/auth/challenges/{challengeId}/verify`

**Request body**

```json
{ "code": "123456" }
```

| Field | Validation |
|-------|-----------|
| `code` | Required; digits only; length = `codeLength` |

**Success — 200 (existing account, sign-in)**

```json
{
  "data": {
    "result": "authenticated",
    "session": {
      "tokens": {
        "tokenType": "Bearer",
        "accessToken": "mock-at-01JFB2…",
        "accessTokenExpiresAt": "2027-03-01T10:31:30Z",
        "refreshToken": "mock-rt-01JFB2…",
        "refreshTokenExpiresAt": "2027-03-31T10:16:30Z"
      },
      "account": {
        "id": "01JFB0A1B2C3D4E5F6G7H8J9KM",
        "realmType": "global",
        "organizationId": null,
        "displayName": "Alex Morgan",
        "avatar": null,
        "status": "active"
      },
      "requiresConsent": []
    }
  }
}
```

**Success — 200 (no account yet, purpose `signin` or `signup`)**

```json
{ "data": { "result": "signup_required", "signupTicket": "st_01JFB3…", "ticketExpiresAt": "2027-03-01T10:46:30Z" } }
```

**Success — 200 (purpose `recovery`, realm uses passwords)**

```json
{ "data": { "result": "password_reset_allowed", "resetTicket": "rt_01JFB4…", "ticketExpiresAt": "2027-03-01T10:31:30Z" } }
```

For OTP-only realms, `recovery` returns `authenticated` directly.

**Errors:** `422 otp_invalid` (wrong code; generic message), `410 challenge_expired` (expired or attempts exhausted → app returns to the identifier step), `403 account_inactive`.

```json
{
  "type": "https://errors.example-platform.com/otp_invalid",
  "title": "Incorrect code.",
  "status": 422,
  "code": "otp_invalid",
  "detail": "The code is incorrect. Try again.",
  "requestId": "01JFB5M8W1C2D3E4F5G6H7J8KM",
  "remainingAttempts": 3
}
```

`remainingAttempts` integer (Yes).

**Dart mapping:** `verifyChallenge(challengeId, code) → Result<ChallengeVerification>`.

**Mock behavior:** Code `123456` succeeds; any other code → `otp_invalid` with decreasing `remainingAttempts`; after 5 failures → `challenge_expired`. Expiry 10 minutes. Seeded accounts (section 6) return `authenticated`; unknown identifiers return `signup_required`; `locked@example.com` → `account_inactive`.

### 5.4 POST `/auth/signup`

**Request body**

```json
{
  "signupTicket": "st_01JFB3…",
  "givenName": "Alex",
  "familyName": "Morgan",
  "password": null,
  "acceptedTermsVersion": "2026-11",
  "acceptedPrivacyVersion": "2026-11",
  "marketingOptIn": false
}
```

| Field | Required | Validation |
|-------|---------|-----------|
| `signupTicket` | Yes | Not expired |
| `givenName`, `familyName` | Yes | 1–80 chars, trimmed |
| `password` | Only if realm method `email_password` | 10–128 chars; not in breached-password list (server) |
| `acceptedTermsVersion`, `acceptedPrivacyVersion` | Yes | Must equal current versions from bootstrap |
| `marketingOptIn` | No | Default false |

**Success — 201:** `AuthSession` (same shape as 5.3 `session`).
**Errors:** `422 validation_failed` (field errors), `410 ticket_expired`, `409 conflict` (account created concurrently → app restarts sign-in).
**Mock:** creates an in-memory account; persists for the app session (and across restarts if the mock store persistence option is on).

### 5.5 POST `/auth/password/login`

**Request body:** `{ "realm": "global", "email": "alex.morgan@example.com", "password": "••••••••••" }`
**Success — 200:** `AuthSession`.
**Errors:** `401 invalid_credentials` (generic; never says which part is wrong), `403 auth_method_not_allowed`, `403 account_inactive`, `429 rate_limited`.
**Mock:** password `Password123!` for seeded accounts when scenario `realm_password_enabled` is active.

### 5.6 POST `/auth/password/reset`

**Request body:** `{ "resetTicket": "rt_01JFB4…", "newPassword": "••••••••••" }` — password rules as 5.4.
**Success — 204** (no body). The app shows a confirmation and returns to sign-in. All sessions of the account are revoked by the server.
**Errors:** `422 validation_failed`, `410 ticket_expired`.

### 5.7 POST `/auth/token/refresh`

**Request body:** `{ "refreshToken": "mock-rt-01JFB2…" }`
**Success — 200:** `AuthTokens` (new access **and** refresh token; the old refresh token becomes invalid).
**Errors:** `401 refresh_token_invalid` (expired, revoked or reused) → app signs out locally and shows "Your session has expired".
**Dart mapping:** used only by `core/auth_session/RefreshCoordinator`, never by features.
**Mock:** rotates tokens; reusing an old refresh token → `refresh_token_invalid` (simulates reuse detection). Scenario `short_session` sets access token lifetime to 30 s to exercise refresh.

### 5.8 POST `/auth/logout`

**Request body:** `{ "allDevices": false }` (optional, default false).
**Success — 204.** The app clears tokens and user caches even if this call fails (`NetworkFailure` is ignored).

### 5.9 POST `/auth/reauthenticate`

Used before sensitive actions (linking, unlinking, deleting the account, adding identities) when the server returns `401 reauthentication_required`.

Two forms:

```json
{ "method": "otp_start" }
```

→ **202** `OtpChallenge` with `purpose: reauth`, verified through 5.3 (result `verified` with `reauthenticatedUntil`).

```json
{ "method": "password", "password": "••••••••••" }
```

→ **200** `{ "data": { "reauthenticatedUntil": "2027-03-01T10:26:30Z" } }`.

**Errors:** `401 invalid_credentials`, `429 rate_limited`.
**Mock:** recent-auth window 10 minutes.

### 5.10 GET `/me/links`

**Success — 200**

```json
{
  "data": [
    {
      "linkId": "01JFC0A1B2C3D4E5F6G7H8J9KM",
      "account": {
        "id": "01JFC1A1B2C3D4E5F6G7H8J9KM",
        "realmType": "organization",
        "organizationName": "Acme Medical Society",
        "displayName": "Dr Alex Morgan",
        "maskedEmail": "a•••@acme-society.org"
      },
      "linkedAt": "2027-01-15T12:00:00Z",
      "switchAvailableInThisApp": true
    }
  ]
}
```

Not paginated (at most a small number of links). Empty list when none.
**Mock:** seeded account `linked@example.com` has one link; others none.

### 5.11 POST `/me/link-requests`

**Request body:** `{ "targetRealm": "organization" }`
**Success — 201:** `LinkRequest` with `status: pending`.
**Errors:** `401 reauthentication_required`, `409 link_not_allowed` (rules: global ↔ organization only; at most one link per organization realm; realm `linkingAllowed` false), `403 auth_realm_not_accepted`.
**Validation:** target realm must differ from the current account's realm type.

### 5.12 POST `/me/link-requests/{linkRequestId}/challenge`

Proves control of the **target** account using its own sign-in method.

**Request body:** `{ "channel": "email", "identifier": "alex.morgan@acme-society.org" }` (or `{ "method": "password", "email": "…", "password": "…" }` for password realms, in which case the response is the same as 5.13's success).
**Success — 202:** `OtpChallenge` with `purpose: link`. Response is identical whether or not the target exists.

### 5.13 POST `/me/link-requests/{linkRequestId}/verify`

**Request body:** `{ "challengeId": "01JFC2…", "code": "123456" }`
**Success — 200:** `LinkRequest` with `status: target_verified`, `targetAccount` and `consent` populated.

```json
{
  "data": {
    "linkRequestId": "01JFC3A1B2C3D4E5F6G7H8J9KM",
    "targetRealmType": "organization",
    "status": "target_verified",
    "expiresAt": "2027-03-01T10:31:30Z",
    "targetAccount": {
      "id": "01JFC1A1B2C3D4E5F6G7H8J9KM",
      "realmType": "organization",
      "organizationName": "Acme Medical Society",
      "displayName": "Dr Alex Morgan",
      "maskedEmail": "a•••@acme-society.org"
    },
    "consent": {
      "version": "link-2026-11",
      "text": "Linking lets you switch between these accounts without signing in again. Your accounts stay separate: registrations, certificates and memberships remain with the account that owns them. You can unlink at any time."
    }
  }
}
```

**Errors:** `422 otp_invalid`; `409 link_not_allowed` (target already linked, no target account found — same generic message, or target inactive); `410 link_request_expired`.

### 5.14 POST `/me/link-requests/{linkRequestId}/confirm`

**Headers:** `Idempotency-Key` required.
**Request body:** `{ "consentVersion": "link-2026-11", "accepted": true }` — `accepted` must be `true`.
**Success — 201:** `LinkedAccount`.
**Errors:** `422 validation_failed` (consent not accepted or outdated version), `410 link_request_expired`, `409 link_not_allowed`.
**Mock:** creates the link in memory; adds a notification "Account linked" to both accounts' inboxes.

### 5.15 DELETE `/me/links/{linkId}`

**Success — 204.** Each account keeps its own data. If the app is currently acting as the account reached through switching, the app signs out of it and returns to the original account (or sign-in).
**Errors:** `401 reauthentication_required`, `404 not_found`.

### 5.16 POST `/auth/switch`

**Request body:** `{ "targetAccountId": "01JFC1A1B2C3D4E5F6G7H8J9KM" }`
**Success — 200:** `AuthSession` for the target account. The app replaces tokens and resets all user-scoped state.
**Errors:** `404 not_found` (not linked), `403 auth_realm_not_accepted` (this app does not accept the target realm), `401 reauthentication_required` (realm `switchRequiresReauth`; app runs re-authentication **against the target account** via 5.9 and retries), `403 account_inactive`.
**Mock:** switches between the seeded `linked@example.com` global account and its organization account.

## 6. Mock implementation behavior

| Seeded identifier | Realm | Behavior |
|-------------------|-------|----------|
| `alex.morgan@example.com` | global | Active attendee; registered for the fixture event |
| `member@acme-society.org` | organization | Active organization member with `org_member` role |
| `linked@example.com` | global | Linked to an organization account |
| `staff@acme-society.org` | organization | `event_checkin` role on the fixture event |
| `speaker@example.com` | global | Linked to a speaker profile |
| `locked@example.com` | global | `account_inactive` on verify |
| `ratelimited@example.com` | any | `rate_limited` on challenge |
| any other address | any | Treated as new → `signup_required` |

- OTP code: `123456`. Expiry 10 min; resend after 30 s; 5 attempts.
- Tokens are random strings prefixed `mock-`; never valid against a real API.
- Session expiry: access token TTL 15 min (or 30 s with `short_session`). Expired tokens make mock data sources return `401 unauthenticated`, exercising the same refresh path as remote mode.
- No network is used.

## 7. Backend implementation notes

Requirements, not implementation instructions (see [backend_integration_requirements.md](../backend_integration_requirements.md)):

- Matching emails must never link accounts; linking requires full proof of control of both accounts and explicit consent.
- Challenge, recovery and verification responses must not reveal whether an account exists.
- Tokens must be bound to the client application that issued them; refresh tokens rotate with reuse detection.
- OTPs: hashed at rest, limited attempts, expiry, rate limits per identifier and IP.
- Audit and notify on link, unlink, switch, recovery and password change.
- New error codes in this module: `auth_realm_not_accepted`, `auth_method_not_allowed`, `otp_invalid`, `challenge_expired` (410), `ticket_expired` (410), `invalid_credentials` (401), `refresh_token_invalid` (401), `link_not_allowed` (409), `link_request_expired` (410).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
