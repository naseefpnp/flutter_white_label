# API — Learning / CME

> **Proposed frontend API contract — PROVISIONAL.** CME rules (accrediting bodies, credit calculation, attendance evidence, evaluations, professional identifiers) are undefined (Q-13). This document specifies a generic claim-and-transcript flow to allow UI development with mock data. Not implemented by any backend yet.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

CME (Continuing Medical Education) activities linked to events and sessions; claiming credits after attending; the account's transcript across the organization's events. Certificates for awarded credits are delivered through [certificates.md](certificates.md).

Flutter location: `lib/features/cme/`. Feature key `cme`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. All endpoints require Bearer.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/events/{eventId}/cme/activities` | Bearer | Activities with eligibility for the caller |
| 5.2 | POST | `/events/{eventId}/cme/claims` | Bearer + idempotency | Submit a claim |
| 5.3 | GET | `/me/cme/claims` | Bearer | Own claims (paginated) |
| 5.4 | GET | `/me/cme/transcript` | Bearer | Transcript summary and awards |

## 4. Models

**`CmeActivity`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `eventId` | string | No | |
| `title` | string | No | |
| `creditType` | `{ code: string, name: string }` | No | e.g. `{ "code": "cat1", "name": "Category 1" }` |
| `maxCredits` | decimal string | No | String to avoid float rounding, e.g. `"6.5"`; Dart `Decimal`-like value type |
| `sessionIds` | list of string | No (may be empty) | |
| `claimOpensAt` | date-time | Yes | |
| `claimClosesAt` | date-time | Yes | |
| `eligibility` | enum `eligible` \| `not_attended` \| `not_open` \| `closed` \| `already_claimed` \| `ineligible` \| `unknown` | No | |
| `attendedMinutes` | integer | Yes | Evidence known to the server |
| `requiresAttestation` | boolean | No | |
| `attestationText` | string | Yes | Required when `requiresAttestation` |
| `evaluationUrl` | string | Yes | External evaluation if required (Q-13) |

**`CmeClaim`**: `id` (No), `activity` `{ id, title }` (No), `creditsClaimed` decimal string (No), `status` enum `submitted` \| `approved` \| `rejected` \| `unknown` (No), `submittedAt` (No), `decidedAt` (Yes), `creditsAwarded` decimal string (Yes), `certificateId` (Yes), `statusMessage` (Yes).

**`CmeTranscript`**: `organizationId` (No), `totals` list of `{ creditType: { code, name }, credits: decimal string }` (No), `awards` list of `CmeClaim` with status approved (No), `generatedAt` (No).

## 5. Endpoints

### 5.1 GET `/events/{eventId}/cme/activities`

**Success — 200** (not paginated)

```json
{
  "data": [
    {
      "id": "01JFL0A1B2C3D4E5F6G7H8J9KM",
      "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM",
      "title": "Summit 2027 Day 1",
      "creditType": { "code": "cat1", "name": "Category 1" },
      "maxCredits": "6.5",
      "sessionIds": ["01JFG0A1B2C3D4E5F6G7H8J9KM"],
      "claimOpensAt": "2027-03-10T17:00:00Z",
      "claimClosesAt": "2027-04-10T23:59:59Z",
      "eligibility": "eligible",
      "attendedMinutes": 390,
      "requiresAttestation": true,
      "attestationText": "I attest that I attended the sessions claimed.",
      "evaluationUrl": null
    }
  ]
}
```

### 5.2 POST `/events/{eventId}/cme/claims`

**Headers:** `Idempotency-Key`. **Body:** `{ "activityId": "…", "creditsClaimed": "6.5", "attestationAccepted": true }`.
**Validation:** `creditsClaimed` > 0 and ≤ `maxCredits`, at most 2 decimal places (or rule from Q-13); `attestationAccepted` true when required.
**Success — 201:** `CmeClaim`. **Errors:** `422 validation_failed`, `409 cme_not_eligible` (with `detail`), `409 already_claimed`.

### 5.3 GET `/me/cme/claims`

**Query:** `eventId`, `status`, `cursor`, `limit` (default 20). Sort `submittedAt` desc. Paginated `CmeClaim`.

### 5.4 GET `/me/cme/transcript`

**Query:** `organizationId` (required), `from`, `to` (dates, optional). **Success — 200:** `CmeTranscript`.

## 6. Mock implementation behavior

- Activities per event day; eligibility varies by mock account (`alex.morgan@example.com` eligible on day 1, `not_attended` on day 2).
- Claims auto-approve after 30 s mock time and generate a mock certificate in the certificates mock store.
- Credits handled as decimal strings throughout.

## 7. Backend implementation notes

- All eligibility and credit rules are server-side; the app only displays and submits.
- CME data may be subject to regulatory retention (Q-14).
- New error codes: `cme_not_eligible`, `already_claimed` (409).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
