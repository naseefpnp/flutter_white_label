# API — Speakers

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Speaker list and profiles for an event, and "My sessions" for accounts linked to a speaker profile. Speaker self-editing is open (Q-22) and not specified.

Flutter location: `lib/features/speakers/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Lists and profiles follow event visibility. `/me/speaker-sessions` requires Bearer.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/events/{eventId}/speakers` | Public/Bearer | Speakers (search, paginated, ETag) |
| 5.2 | GET | `/events/{eventId}/speakers/{speakerId}` | Public/Bearer | Speaker profile with sessions |
| 5.3 | GET | `/me/speaker-sessions` | Bearer | Sessions where the account is a speaker |

## 4. Models

### 4.1 `SpeakerSummary`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `eventId` | string | No | |
| `name` | string | No | |
| `title` | string | Yes | Honorific, e.g. "Prof." (may already be part of `name`) |
| `jobTitle` | string | Yes | |
| `affiliation` | string | Yes | |
| `photo` | `MediaAsset` | Yes | Fallback: initials avatar |
| `featured` | boolean | No | Featured speakers first on dashboards |

### 4.2 `SpeakerDetail`

`SpeakerSummary` plus: `bio` (Yes), `links` list of `SocialLink` (No, may be empty; see [organizations.md §4.2](organizations.md#42-organization-dart-organization)), `sessions` list of `SessionSummary` ([sessions.md §4.1](sessions.md#41-sessionsummary)) (No, may be empty), `disclosures` string (Yes; conflict-of-interest text, relevant to CME, Q-13).

## 5. Endpoints

### 5.1 GET `/events/{eventId}/speakers`

**Query:** `q` (≤ 100; name, affiliation), `featured` (boolean), `sort` `name` (default) \| `-featured`, `cursor`, `limit` (default 50, max 200).

**Success — 200**

```json
{
  "data": [
    { "id": "01JFH0A1B2C3D4E5F6G7H8J9KM", "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM", "name": "Sam Lee", "title": "Prof.", "jobTitle": "Head of Cardiology", "affiliation": "Example University Hospital", "photo": null, "featured": true }
  ],
  "meta": { "pagination": { "limit": 50, "nextCursor": null, "hasMore": false, "totalCount": 1 } }
}
```

**Errors:** `404 not_found`, `403 module_not_enabled`. **Dart:** `SpeakersRepository.getSpeakers(eventId, SpeakerQuery, PageRequest) → Result<PageResult<SpeakerSummary>>`.

### 5.2 GET `/events/{eventId}/speakers/{speakerId}`

**Success — 200**

```json
{
  "data": {
    "id": "01JFH0A1B2C3D4E5F6G7H8J9KM",
    "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM",
    "name": "Sam Lee",
    "title": "Prof.",
    "jobTitle": "Head of Cardiology",
    "affiliation": "Example University Hospital",
    "photo": null,
    "featured": true,
    "bio": "Sam Lee leads translational research in heart failure…",
    "links": [],
    "sessions": [],
    "disclosures": null
  }
}
```

### 5.3 GET `/me/speaker-sessions`

**Query:** `eventId` (optional), `cursor`, `limit`. **Success:** paginated `SessionSummary`. Empty when the account is not a speaker.

## 6. Mock implementation behavior

- ~60 fixture speakers with a mix of present and missing photos, titles and bios (null-safety coverage); some speak in several sessions.
- Search, featured filter, sort and pagination in memory.
- `speaker@example.com` mock account returns two speaker sessions.

## 7. Backend implementation notes

- Speaker profiles link to accounts only after invitation acceptance ([organizations.md §5.5](organizations.md#54-get-invitationstoken-and-55-post-invitationstokenaccept)).
- Do not expose speaker email or phone in these endpoints.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
