# API — Files

> **Proposed frontend API contract.** Not implemented by any backend yet. Storage technology is the backend project's choice.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Uploading files used by other modules (avatar, registration attachments, community images) using a two-step direct upload, and reading file metadata. Downloads of existing files use `MediaAsset.url` or module-specific endpoints (for example certificate download URLs).

Flutter location: `lib/core/files/` (shared service used by features through its repository interface).

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. All endpoints require Bearer. The upload itself goes to `uploadUrl` (may be a different host) **without** the bearer token.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | POST | `/files/upload-intents` | Bearer + idempotency | Request an upload URL |
| 5.2 | (method from intent) | `uploadUrl` | None (signed URL) | Upload bytes |
| 5.3 | POST | `/files/{fileId}/complete` | Bearer | Confirm upload; server validates the file |
| 5.4 | GET | `/files/{fileId}` | Bearer | File metadata and status |

## 4. Models

**`UploadIntent`**: `fileId` (No), `uploadUrl` (No), `method` enum `PUT` \| `POST` (No), `headers` map string→string (No, may be empty; app must send exactly these), `formFields` map (No, may be empty; for `POST` multipart uploads), `expiresAt` (No), `maxSizeBytes` (No).

**`FileRecord`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `purpose` | enum `avatar` \| `registration_attachment` \| `community_image` \| `unknown` | No | |
| `status` | enum `pending_upload` \| `processing` \| `ready` \| `rejected` \| `unknown` | No | |
| `fileName` | string | Yes | |
| `mimeType` | string | No | |
| `sizeBytes` | integer | No | |
| `asset` | `MediaAsset` | Yes | Present when `ready` |
| `rejectionReason` | enum `too_large` \| `unsupported_type` \| `malware` \| `invalid_image` \| `unknown` | Yes | Present when `rejected` |

## 5. Endpoints

### 5.1 POST `/files/upload-intents`

**Headers:** `Idempotency-Key`.

```json
{ "purpose": "avatar", "fileName": "photo.jpg", "mimeType": "image/jpeg", "sizeBytes": 482113 }
```

| Purpose | Allowed MIME types | Max size (proposed) |
|---------|-------------------|---------------------|
| `avatar` | image/jpeg, image/png, image/heic | 5 MB |
| `community_image` | image/jpeg, image/png, image/heic | 10 MB |
| `registration_attachment` | per form field `allowedMimeTypes` | per field `maxFileSizeBytes`, ≤ 20 MB |

**Success — 201**

```json
{
  "data": {
    "fileId": "01JFP0A1B2C3D4E5F6G7H8J9KM",
    "uploadUrl": "https://uploads.example-platform.com/…signed…",
    "method": "PUT",
    "headers": { "Content-Type": "image/jpeg" },
    "formFields": {},
    "expiresAt": "2027-03-01T10:31:30Z",
    "maxSizeBytes": 5242880
  }
}
```

**Errors:** `422 validation_failed` (type or size), `403 forbidden`, `429 rate_limited`.

### 5.2 Upload

The app sends the bytes to `uploadUrl` with `method`, `headers` (and `formFields` for POST). This request uses a separate Dio instance without auth interceptors. Progress is reported to the UI. On expiry, request a new intent.

### 5.3 POST `/files/{fileId}/complete`

No body. **Success — 200:** `FileRecord` (`processing` or `ready`). If `processing`, poll 5.4 with backoff (max ~30 s) before using the file ID.
**Errors:** `409 upload_incomplete`, `404 not_found`.

### 5.4 GET `/files/{fileId}`

`FileRecord`.

## 6. Mock implementation behavior

- No network. Upload intent returns `uploadUrl: "mock://upload/<fileId>"`; the mock "upload" copies the local file into an in-memory or temporary store and simulates progress.
- `complete` returns `ready` with a `MediaAsset` whose `url` is a `file://` or memory reference the app's image widget can display in mock mode.
- Files larger than the limit or of wrong type → `422`; file name containing `malware` → `rejected` with `malware`.

## 7. Backend implementation notes

- Verify actual content type and size after upload; re-encode images; scanning per Q-37.
- Files belong to the uploader and the app's organization; only the owning module may attach them to resources.
- New error code: `upload_incomplete` (409).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
