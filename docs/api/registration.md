# API — Registration

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md). Payments are excluded until Q-08 is answered; check-in is conditional on Q-05.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Registration types and eligibility, server-defined registration forms, submitting and cancelling registrations, the account's registrations with check-in QR payload, and (conditionally) staff check-in.

The registration **workflow** shown in the app (`registration.standard`, `registration.approval_required`) is selected by configuration and must match the type's `workflowKey`; see [extension_architecture.md](../extension_architecture.md). The server decides the resulting status.

Flutter location: `lib/features/registration/`; workflows in `lib/workflows/registration/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Listing types may be public; everything else requires Bearer.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/events/{eventId}/registration-types` | Public/Bearer | Types with availability for the caller |
| 5.2 | GET | `/events/{eventId}/registration-types/{typeId}/form` | Bearer | Server-defined form |
| 5.3 | POST | `/events/{eventId}/registrations` | Bearer + idempotency | Submit registration |
| 5.4 | GET | `/me/registrations` | Bearer | Own registrations (paginated) |
| 5.5 | GET | `/me/registrations/{registrationId}` | Bearer | Registration detail and QR payload |
| 5.6 | POST | `/me/registrations/{registrationId}/cancel` | Bearer | Cancel |
| 5.7 | POST | `/events/{eventId}/checkins` | Bearer (`registrations.checkin.perform`) | Staff check-in (Q-05) |

## 4. Models

### 4.1 `RegistrationType`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `name` | string | No | |
| `description` | string | Yes | |
| `eligibility` | enum `anyone` \| `members_only` \| `invited` \| `unknown` | No | |
| `availability` | enum `open` \| `not_yet_open` \| `closed` \| `full` \| `waitlist` \| `ineligible` \| `already_registered` \| `unknown` | No | Computed for the caller (anonymous: as if not eligible for member types) |
| `opensAt` | date-time | Yes | |
| `closesAt` | date-time | Yes | |
| `capacityRemaining` | integer | Yes | Null = not disclosed |
| `requiresApproval` | boolean | No | |
| `workflowKey` | string | No | e.g. `standard`, `approval_required`; app validates against configured workflow |
| `priceDisplay` | string | Yes | Informational text only until Q-08 (e.g. "Free for members") |

### 4.2 `RegistrationForm` and `FormField`

`RegistrationForm`: `id` (No), `version` integer (No), `fields` list of `FormField` (No; may be empty → confirmation-only flow), `sections` list of `{ key, title, description? }` (No; may be empty).

`FormField`:

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `key` | string | No | Answer key |
| `type` | enum `text` \| `multiline` \| `email` \| `phone` \| `number` \| `select` \| `multi_select` \| `checkbox` \| `date` \| `file` \| `unknown` | No | `unknown` → field rendered as unsupported; if required, submission is blocked with a message |
| `label` | string | No | |
| `helpText` | string | Yes | |
| `sectionKey` | string | Yes | |
| `required` | boolean | No | |
| `options` | list of `{ value, label }` | No (may be empty) | For select types |
| `validation` | `FieldValidation` | Yes | |
| `defaultValue` | JSON value | Yes | |
| `isSensitive` | boolean | No | App must not log or cache the value |
| `prefillFrom` | enum `profile.givenName` \| `profile.familyName` \| `account.email` \| `profile.affiliation` \| `profile.jobTitle` | Yes | App pre-fills from profile |

`FieldValidation` (declarative only, no expressions): `minLength`, `maxLength`, `min`, `max` (number), `pattern` (string, ECMAScript-compatible subset; applied by app as a hint and by server authoritatively), `maxFileSizeBytes`, `allowedMimeTypes` (list), `minSelections`, `maxSelections`. All nullable.

### 4.3 `RegistrationAnswer`

`{ "fieldKey": string, "value": JSON }`. Value types by field type: text-like → string; number → number; checkbox → boolean; multi_select → list of string; date → `YYYY-MM-DD`; file → file ID string ([files.md](files.md), purpose `registration_attachment`).

### 4.4 `Registration`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `eventId` | string | No | |
| `event` | `EventSummary` | Yes | Included in list responses |
| `registrationType` | `{ id, name }` | No | |
| `status` | enum `pending` \| `confirmed` \| `waitlisted` \| `cancelled` \| `rejected` \| `unknown` | No | |
| `statusMessage` | string | Yes | Server text, e.g. rejection reason |
| `submittedAt` | date-time | No | |
| `confirmedAt` | date-time | Yes | |
| `cancellable` | boolean | No | |
| `answers` | list of `RegistrationAnswer` | No | Sensitive answers may be omitted |
| `checkin` | `CheckinInfo` | Yes | Present when `status = confirmed` |

`CheckinInfo`: `qrPayload` string (Yes; opaque, signed by server; app only renders it), `checkedInAt` date-time (Yes).

## 5. Endpoints

### 5.1 GET `/events/{eventId}/registration-types`

**Success — 200** (not paginated; events have few types)

```json
{
  "data": [
    {
      "id": "01JFF0A1B2C3D4E5F6G7H8J9KM",
      "name": "Member delegate",
      "description": "Full three-day access for society members.",
      "eligibility": "members_only",
      "availability": "open",
      "opensAt": "2026-12-01T00:00:00Z",
      "closesAt": "2027-03-01T23:59:59Z",
      "capacityRemaining": null,
      "requiresApproval": false,
      "workflowKey": "standard",
      "priceDisplay": null
    }
  ]
}
```

**Errors:** `404 not_found`, `403 module_not_enabled`.

### 5.2 GET `/events/{eventId}/registration-types/{typeId}/form`

**Success — 200**

```json
{
  "data": {
    "id": "01JFF1A1B2C3D4E5F6G7H8J9KM",
    "version": 3,
    "sections": [{ "key": "about", "title": "About you", "description": null }],
    "fields": [
      { "key": "given_name", "type": "text", "label": "First name", "helpText": null, "sectionKey": "about", "required": true, "options": [], "validation": { "minLength": 1, "maxLength": 80 }, "defaultValue": null, "isSensitive": false, "prefillFrom": "profile.givenName" },
      { "key": "dietary", "type": "select", "label": "Dietary requirements", "helpText": null, "sectionKey": "about", "required": false, "options": [{ "value": "none", "label": "None" }, { "value": "vegetarian", "label": "Vegetarian" }], "validation": null, "defaultValue": "none", "isSensitive": true, "prefillFrom": null }
    ]
  }
}
```

**Errors:** `404 not_found`, `403 registration_not_eligible`.

### 5.3 POST `/events/{eventId}/registrations`

**Headers:** `Idempotency-Key` required.

```json
{
  "registrationTypeId": "01JFF0A1B2C3D4E5F6G7H8J9KM",
  "formVersion": 3,
  "answers": [
    { "fieldKey": "given_name", "value": "Alex" },
    { "fieldKey": "dietary", "value": "vegetarian" }
  ]
}
```

**Validation:** required fields present; values match type and `validation`; `formVersion` current (else `409 form_outdated` → app reloads the form, keeping entered values by key).

**Success — 201:** `Registration` (status `confirmed`, `pending` or `waitlisted` depending on server workflow).

**Errors**

| HTTP | code | App behavior |
|------|------|-------------|
| 422 | `validation_failed` | Show field errors by `fieldKey` (keys under `errors` are `answers.<fieldKey>`) |
| 409 | `already_registered` | Navigate to existing registration |
| 409 | `registration_closed` / `registration_full` | Refresh types |
| 409 | `form_outdated` | Reload form |
| 403 | `registration_not_eligible` | Explain eligibility (e.g. members only) |

```json
{
  "type": "https://errors.example-platform.com/validation_failed",
  "title": "The request is invalid.",
  "status": 422,
  "code": "validation_failed",
  "detail": "Please correct the highlighted fields.",
  "requestId": "01JFF2M8W1C2D3E4F5G6H7J8KM",
  "errors": { "answers.given_name": [{ "code": "required", "message": "First name is required." }] }
}
```

**Dart:** `RegistrationRepository.submit(eventId, RegistrationSubmission) → Result<Registration>`.

### 5.4 GET `/me/registrations`

**Query:** `eventId` (optional), `status` (optional, repeatable), `cursor`, `limit` (default 20). Sort: `submittedAt` descending. Scoped to the app's organization (and event in event mode).
**Success:** paginated `Registration` with `event` included.

### 5.5 GET `/me/registrations/{registrationId}`

**Success — 200:** `Registration` including `checkin.qrPayload` when confirmed. The app shows the QR code at maximum brightness; it may cache the payload for offline display at the venue.

### 5.6 POST `/me/registrations/{registrationId}/cancel`

**Body:** `{ "reason": null }` (optional ≤ 500 chars). **Success — 200:** `Registration` with `status: cancelled`. **Errors:** `409 not_cancellable`.

### 5.7 POST `/events/{eventId}/checkins` (conditional on Q-05)

**Headers:** `Idempotency-Key`. **Body:** `{ "qrPayload": "…" }` or `{ "registrationId": "…" }`.
**Success — 200:** `{ "data": { "result": "checked_in" | "already_checked_in", "attendeeName": "Alex Morgan", "registrationType": "Member delegate", "checkedInAt": "2027-03-10T08:12:00Z" } }`.
**Errors:** `403 forbidden`, `404 not_found` (invalid or other-event payload), `409 registration_not_confirmed`.

## 6. Mock implementation behavior

- Fixture event has three types: `anyone` open, `members_only` open, `invited` (ineligible), plus a `full` type with waitlist.
- Submitting stores the registration in the mock store; `requiresApproval` types become `pending` and switch to `confirmed` after 60 s mock time (to demo status change).
- Field validation in mock mirrors `FieldValidation`, so validation errors can be demonstrated; a field value `"trigger-422"` forces a server-side validation error.
- Idempotency: the same key returns the same registration.
- QR payload: `mock-qr:<registrationId>`; check-in mock accepts only these.

## 7. Backend implementation notes

- The server owns status transitions; the app never sets status.
- Whether one account may hold several registrations for the same event (different types) is open (Q-39); the app handles both by listing all registrations returned.
- `qrPayload` must be signed or random and must not encode personal data.
- New error codes: `registration_not_eligible` (403), `already_registered`, `registration_closed`, `registration_full`, `form_outdated`, `not_cancellable`, `registration_not_confirmed` (409).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
