# API — Profile and Account

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

The signed-in account: profile, sign-in identities, capabilities for UI decisions, account deletion, and device sessions. Linked accounts are in [authentication.md](authentication.md).

Flutter location: `lib/features/profile/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. All endpoints require `Authorization: Bearer`. Endpoints marked "recent auth" may return `401 reauthentication_required`; the app then runs re-authentication ([authentication.md §5.9](authentication.md#59-post-authreauthenticate)) and retries.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/me` | Bearer | Account and profile |
| 5.2 | PATCH | `/me/profile` | Bearer | Update profile |
| 5.3 | GET | `/me/identities` | Bearer | List sign-in identities |
| 5.4 | POST | `/me/identities` | Bearer + recent auth | Add identity (starts OTP) |
| 5.5 | POST | `/me/identities/verify` | Bearer | Verify added identity |
| 5.6 | DELETE | `/me/identities/{identityId}` | Bearer + recent auth | Remove identity |
| 5.7 | GET | `/me/capabilities` | Bearer | Permissions summary for a scope |
| 5.8 | POST | `/me/deletion-request` | Bearer + recent auth | Request account deletion |
| 5.9 | DELETE | `/me/deletion-request` | Bearer | Cancel deletion during grace period |
| 5.10 | GET | `/me/devices` | Bearer | Signed-in devices (conditional on Q-29) |
| 5.11 | DELETE | `/me/devices/{deviceId}` | Bearer | Sign out a device (conditional on Q-29) |

Data export (Q-14) is not specified until the requirement is confirmed.

## 4. Models

### 4.1 `AccountSummary`

Used in sessions, bootstrap and here.

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `realmType` | enum `global` \| `organization` | No | |
| `organizationId` | string | Yes | Set for organization-realm accounts |
| `displayName` | string | Yes | Fallback: initials from email or "Account" |
| `avatar` | `MediaAsset` | Yes | |
| `status` | enum `active` \| `pending_deletion` \| `unknown` | No | Other statuses cannot authenticate |

### 4.2 `Account` (Dart `Account`)

`AccountSummary` fields plus:

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `profile` | `UserProfile` | No | |
| `primaryEmail` | string | Yes | Masked is not required here (own data) |
| `primaryPhone` | string | Yes | E.164 |
| `deletionScheduledAt` | date-time | Yes | Set when `status = pending_deletion` |
| `createdAt` | date-time | No | |

### 4.3 `UserProfile`

| Field | Type | Null? | Validation (on update) |
|-------|------|-------|----------|
| `givenName` | string | No | 1–80 chars |
| `familyName` | string | No | 1–80 chars |
| `displayName` | string | Yes | ≤ 80 chars |
| `title` | string | Yes | ≤ 40 chars (for example "Dr") |
| `jobTitle` | string | Yes | ≤ 120 chars |
| `affiliation` | string | Yes | ≤ 160 chars |
| `bio` | string | Yes | ≤ 2000 chars |
| `locale` | string (BCP 47) | Yes | Must be a supported app locale |
| `timezone` | string (IANA) | Yes | Valid IANA name |
| `avatar` | `MediaAsset` | Yes | Set via `avatarFileId` |

Organization-specific profile fields are open (Q-15). Professional identifiers for CME are open (Q-13).

### 4.4 `AuthIdentity`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `type` | enum `email` \| `phone` \| `sso` | No | |
| `maskedIdentifier` | string | No | |
| `isPrimary` | boolean | No | |
| `hasPassword` | boolean | No | |
| `verifiedAt` | date-time | No | |

### 4.5 `Capabilities`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `scope` | `ScopeRef` | No | Echo of requested scope |
| `roles` | list of string | No | Role keys from [user_roles_and_flows.md](../user_roles_and_flows.md) |
| `permissions` | list of string | No | Permission keys; unknown keys ignored by the app |
| `computedAt` | date-time | No | |

Capabilities only influence what the UI shows. The server enforces every action.

### 4.6 `Device`

`id` (No), `platform` enum (No), `appVersion` string (Yes), `deviceName` string (Yes), `lastSeenAt` date-time (No), `isCurrent` boolean (No).

## 5. Endpoints

### 5.1 GET `/me`

**Success — 200**

```json
{
  "data": {
    "id": "01JFB0A1B2C3D4E5F6G7H8J9KM",
    "realmType": "global",
    "organizationId": null,
    "displayName": "Alex Morgan",
    "avatar": null,
    "status": "active",
    "profile": {
      "givenName": "Alex",
      "familyName": "Morgan",
      "displayName": "Alex Morgan",
      "title": "Dr",
      "jobTitle": "Consultant Cardiologist",
      "affiliation": "St Example Hospital",
      "bio": null,
      "locale": "en",
      "timezone": "Europe/London",
      "avatar": null
    },
    "primaryEmail": "alex.morgan@example.com",
    "primaryPhone": null,
    "deletionScheduledAt": null,
    "createdAt": "2026-12-01T09:00:00Z"
  }
}
```

**Errors:** `401 unauthenticated`. **Dart:** `ProfileRepository.getAccount() → Result<Account>`.

### 5.2 PATCH `/me/profile`

**Request body** (only changed fields; `null` clears an optional field):

```json
{ "jobTitle": "Consultant Cardiologist", "bio": null, "avatarFileId": "01JFD0A1B2C3D4E5F6G7H8J9KM" }
```

`avatarFileId`: a file uploaded with purpose `avatar` ([files.md](files.md)); `null` removes the avatar.

**Success — 200:** `Account`. **Errors:** `422 validation_failed`:

```json
{
  "type": "https://errors.example-platform.com/validation_failed",
  "title": "The request is invalid.",
  "status": 422,
  "code": "validation_failed",
  "detail": "One or more fields are invalid.",
  "requestId": "01JFD1M8W1C2D3E4F5G6H7J8KM",
  "errors": { "givenName": [{ "code": "required", "message": "First name is required." }] }
}
```

**Mock:** validates the rules in 4.3 and returns the updated in-memory account.

### 5.3 GET `/me/identities`

**Success — 200:** list of `AuthIdentity` (not paginated).

```json
{ "data": [ { "id": "01JFD2…", "type": "email", "maskedIdentifier": "a•••@example.com", "isPrimary": true, "hasPassword": false, "verifiedAt": "2026-12-01T09:00:00Z" } ] }
```

### 5.4 POST `/me/identities` and 5.5 POST `/me/identities/verify`

5.4 body `{ "type": "phone", "identifier": "+447700900123" }` → **202** `OtpChallenge` (purpose `add_identity`).
5.5 body `{ "challengeId": "…", "code": "123456" }` → **201** `AuthIdentity`.
**Errors:** `401 reauthentication_required`, `422 validation_failed`, `409 identity_in_use` (identifier belongs to another account in the same realm; generic message), `422 otp_invalid`.

### 5.6 DELETE `/me/identities/{identityId}`

**Success — 204.** **Errors:** `409 last_identity` (cannot remove the only identity), `401 reauthentication_required`, `404 not_found`.

### 5.7 GET `/me/capabilities`

**Query parameters**

| Name | Required | Description |
|------|---------|-------------|
| `organizationId` | Yes | Must be the app's organization |
| `eventId` | No | Event scope (event apps: must be the fixed event) |

**Success — 200**

```json
{
  "data": {
    "scope": { "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN", "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM" },
    "roles": ["event_attendee"],
    "permissions": ["events.event.view", "sessions.session.view", "sessions.schedule.manage_own", "registrations.registration.view_own"],
    "computedAt": "2027-03-01T10:16:30Z"
  }
}
```

**Errors:** `404 not_found` (scope outside app). **Mock:** derived from seeded roles (staff account gets `registrations.checkin.perform`).

### 5.8 POST `/me/deletion-request` and 5.9 DELETE `/me/deletion-request`

5.8 body `{ "reason": "no_longer_needed", "comment": null }` (`reason` enum optional: `no_longer_needed`, `privacy`, `duplicate_account`, `other`; `comment` ≤ 500 chars).
**Success — 202:** `Account` with `status: pending_deletion` and `deletionScheduledAt`. The app then signs out locally. Linked accounts are unlinked by the server.
5.9 → **200** `Account` with `status: active` (only within grace period; requires signing in again during the grace period).
**Errors:** `401 reauthentication_required`, `409 conflict` (already pending / not pending).
**Mock:** grace period 30 days (placeholder until Q-25).

### 5.10 GET `/me/devices` and 5.11 DELETE `/me/devices/{deviceId}`

5.10 → **200** list of `Device`. 5.11 → **204**; deleting the current device equals logout.

## 6. Mock implementation behavior

- Accounts from the authentication mock seed; profile edits persist in the mock store.
- Scenario `profile_validation_error` makes PATCH return `422` for any change (for UI testing).
- Avatar uploads use the mock files data source (local file reference, no network).

## 7. Backend implementation notes

- `/me/capabilities` must apply the same rules as enforcement, including the application scope.
- Account deletion: revoke tokens and links immediately; delete or anonymize after the grace period, subject to legal retention (Q-14, Q-36).
- New error codes: `identity_in_use` (409), `last_identity` (409).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
