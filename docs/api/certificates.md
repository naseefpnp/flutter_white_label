# API — Certificates

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Lists and downloads the account's certificates (attendance, CME, speaker) and verifies a certificate by code (public).

Flutter location: `lib/features/certificates/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. `/me/...` endpoints require Bearer. Verification is public and does not require `X-Client-App` (it can also be used from a web page by third parties).

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/me/certificates` | Bearer | Own certificates (paginated) |
| 5.2 | GET | `/me/certificates/{certificateId}` | Bearer | Detail |
| 5.3 | POST | `/me/certificates/{certificateId}/download-url` | Bearer | Short-lived download URL for the PDF |
| 5.4 | GET | `/certificates/verify/{verificationCode}` | Public | Verify |

## 4. Models

**`Certificate`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `type` | enum `attendance` \| `cme` \| `speaker` \| `unknown` | No | |
| `title` | string | No | |
| `event` | `EventSummary` | Yes | Null for organization-level certificates |
| `holderName` | string | No | Snapshot at issue time |
| `issuedAt` | date-time | No | |
| `status` | enum `available` \| `generating` \| `revoked` \| `unknown` | No | `generating` → app shows progress and polls detail |
| `verificationCode` | string | No | |
| `verificationUrl` | string | Yes | Public verification page if the backend provides one |
| `credits` | list of `{ creditType: { code, name }, credits: decimal string }` | No (may be empty) | For CME certificates |
| `thumbnail` | `MediaAsset` | Yes | |

**`DownloadUrl`**: `url` (No), `expiresAt` (No), `mimeType` (No, `application/pdf`), `fileName` (No).

**`CertificateVerification`**: `valid` boolean (No), `status` enum `valid` \| `revoked` \| `not_found` (No), `holderName` (Yes), `title` (Yes), `issuedAt` (Yes), `issuerName` (Yes). Minimal data only.

## 5. Endpoints

### 5.1 GET `/me/certificates`

**Query:** `eventId`, `type`, `cursor`, `limit` (default 20). Sort `issuedAt` desc. Scoped to the app's organization (event mode: the fixed event).

```json
{
  "data": [
    {
      "id": "01JFM0A1B2C3D4E5F6G7H8J9KM",
      "type": "attendance",
      "title": "Certificate of Attendance — Acme Summit 2027",
      "event": null,
      "holderName": "Dr Alex Morgan",
      "issuedAt": "2027-03-13T09:00:00Z",
      "status": "available",
      "verificationCode": "AMS-7Q4K-2M9X",
      "verificationUrl": null,
      "credits": [],
      "thumbnail": null
    }
  ],
  "meta": { "pagination": { "limit": 20, "nextCursor": null, "hasMore": false, "totalCount": null } }
}
```

### 5.2 GET `/me/certificates/{certificateId}`

`Certificate`. **Errors:** `404 not_found`.

### 5.3 POST `/me/certificates/{certificateId}/download-url`

No body. **Success — 200:** `DownloadUrl`. The app downloads the file to app storage and opens the share sheet or viewer; it requests a new URL after `expiresAt`.
**Errors:** `409 certificate_not_ready` (`generating`), `410 certificate_revoked`.

### 5.4 GET `/certificates/verify/{verificationCode}`

**Success — 200** always for well-formed codes (`status: not_found` for unknown codes, to keep responses uniform):

```json
{ "data": { "valid": true, "status": "valid", "holderName": "Dr Alex Morgan", "title": "Certificate of Attendance — Acme Summit 2027", "issuedAt": "2027-03-13T09:00:00Z", "issuerName": "Acme Medical Society" } }
```

**Errors:** `422 validation_failed` (malformed code), `429 rate_limited`.

## 6. Mock implementation behavior

- Two certificates for `alex.morgan@example.com` (one attendance, one CME with credits), one `generating` that becomes `available` after 20 s mock time.
- Download URL points to a bundled sample PDF asset in debug/demo builds (no network).
- Verification: codes of mock certificates are valid; `REVOKED-0000` returns revoked.

## 7. Backend implementation notes

- Verification codes must be random (not derived from IDs) and rate limited.
- Retention of issued certificates after account deletion is open (Q-14).
- New error codes: `certificate_not_ready` (409), `certificate_revoked` (410).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
