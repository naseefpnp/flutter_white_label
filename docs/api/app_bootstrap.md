# API — App Bootstrap

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

The app calls bootstrap at startup to learn whether it may run, which version is required, which identity realms it accepts and which modules the server entitles. The result narrows what the bundled JSON configuration enables (a feature is shown only if both enable it). Bootstrap never widens the configuration.

Flutter location: `lib/core/bootstrap/` (data sources, repository, `BootstrapCubit`).

## 2. Base URL and authentication

- `{apiBaseUrl}/v1`
- Public: no `Authorization` required. If a valid token is sent, the response may include `account` information (see field table).
- `X-Client-App`, `X-App-Version`, `X-Device-Id`, `X-Platform` required.

## 3. Endpoint summary

| Method | Path | Auth | Purpose |
|--------|------|------|--------|
| GET | `/app/bootstrap` | Public | Application status, version policy, realms, entitlements, legal versions |

## 4. Models

### 4.1 `AppBootstrap` (Dart `AppBootstrap`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `application` | `BootstrapApplication` | No | |
| `version` | `VersionPolicy` | No | |
| `organization` | `OrganizationSummary` ([organizations.md](organizations.md#41-organizationsummary)) | No | The app's organization |
| `event` | `EventSummary` ([events.md](events.md#41-eventsummary)) | Yes | Present only in event mode |
| `auth` | `BootstrapAuth` | No | |
| `modules` | list of string (feature keys) | No (may be empty) | Entitled modules. Unknown keys ignored |
| `legal` | `LegalVersions` | No | |
| `maintenance` | `MaintenanceNotice` | Yes | Scheduled maintenance banner |
| `serverTime` | date-time | No | Used to detect large device clock skew |

### 4.2 `BootstrapApplication`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `clientId` | string | No | Must equal configured `client.id`; mismatch → configuration failure |
| `mode` | enum `event` \| `organization` | No | Must equal configured mode |
| `status` | enum `active` \| `disabled` | No | `disabled` → blocking screen |
| `disabledMessage` | string | Yes | Shown on the blocking screen |

### 4.3 `VersionPolicy`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `minSupported` | string (semver) | No | Below this → forced update |
| `latest` | string (semver) | Yes | Above current → optional update prompt |
| `storeUrl` | string (URL) | Yes | Store link for the update button; falls back to platform store search |

### 4.4 `BootstrapAuth`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `realms` | list of `RealmPolicy` | No (non-empty) | |
| `allowAnonymousBrowsing` | boolean | No | Server value; app uses the stricter of server and config |

`RealmPolicy`: `type` enum `global` \| `organization` (No); `methods` list of enum `email_otp`, `email_password`, `phone_otp`, `sso` (No, non-empty); `signupAllowed` boolean (No); `linkingAllowed` boolean (No); `switchRequiresReauth` boolean (No).

### 4.5 `LegalVersions` and `MaintenanceNotice`

`LegalVersions`: `termsVersion` string (No), `privacyVersion` string (No), `termsUrl` string (Yes; falls back to config), `privacyUrl` string (Yes).

`MaintenanceNotice`: `startsAt` date-time (No), `endsAt` date-time (Yes), `message` string (No).

## 5. Endpoints

### 5.1 GET `/app/bootstrap`

**Description:** Returns the runtime policy for this client application.

**Query parameters:** none.

**Request body:** none.

**Success — 200**

```json
{
  "data": {
    "application": { "clientId": "acme-summit-2027", "mode": "event", "status": "active", "disabledMessage": null },
    "version": { "minSupported": "1.2.0", "latest": "1.4.0", "storeUrl": "https://apps.apple.com/app/id0000000000" },
    "organization": {
      "id": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN",
      "name": "Acme Medical Society",
      "shortName": "AMS",
      "logo": null
    },
    "event": {
      "id": "01JF3QA1B2C3D4E5F6G7H8J9KM",
      "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN",
      "title": "Acme Summit 2027",
      "startsAt": "2027-03-10T08:00:00Z",
      "endsAt": "2027-03-12T17:00:00Z",
      "timezone": "Europe/London",
      "status": "published",
      "visibility": "public",
      "cover": null,
      "venueName": "ExCeL London",
      "city": "London"
    },
    "auth": {
      "realms": [
        { "type": "global", "methods": ["email_otp"], "signupAllowed": true, "linkingAllowed": true, "switchRequiresReauth": false }
      ],
      "allowAnonymousBrowsing": true
    },
    "modules": ["sessions", "speakers", "registration", "certificates", "notifications"],
    "legal": { "termsVersion": "2026-11", "privacyVersion": "2026-11", "termsUrl": null, "privacyUrl": null },
    "maintenance": null,
    "serverTime": "2027-03-01T10:15:30Z"
  }
}
```

**Errors**

| HTTP | code | When | App behavior |
|------|------|------|-------------|
| 400 | `client_app_unknown` | Client ID not registered | Blocking configuration screen |
| 403 | `client_app_disabled` | App disabled (alternative to `status: disabled`) | Blocking "not available" screen |
| 426 | `app_version_unsupported` | Below minimum | Blocking update screen |
| 503 | `maintenance` | Maintenance | Maintenance screen with retry |

```json
{
  "type": "https://errors.example-platform.com/app_version_unsupported",
  "title": "Update required.",
  "status": 426,
  "code": "app_version_unsupported",
  "detail": "Please update the app to continue.",
  "requestId": "01JFA0M8W1C2D3E4F5G6H7J8KM"
}
```

**Validation rules (app side):** `application.clientId` and `mode` must match the bundled configuration; otherwise the app treats it as a configuration failure and does not continue.

**Dart mapping:** `BootstrapRepository.load() → Future<Result<AppBootstrap, AppFailure>>`. The last successful result is cached; on `NetworkFailure` the cached value is used and refreshed later.

**Mock behavior:** Returns a bootstrap built from the bundled configuration: same client ID, mode, organization and event; `modules` = enabled features; realms = configured realms with `email_otp`. Mock scenarios: `app_disabled`, `update_required`, `maintenance`, `realm_password_enabled`.

## 6. Mock implementation behavior

- Latency: default mock latency profile (see [mobile_architecture.md](../mobile_architecture.md#6-mock-data-sources)).
- Deterministic fixture organization and event per test client; for real client previews the fixture names come from the client configuration display name.

## 7. Backend implementation notes

- Resolve the client application by `X-Client-App`; never treat it as authentication.
- `modules` must reflect organization and event entitlements; the app relies on the server to enforce them as well.
- Cache per client application for a short time; invalidate on application or entitlement changes.
- `serverTime` must be the server's current UTC time.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
