# API — Sessions (Agenda)

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

The event program: sessions, tracks, rooms, session detail, and the personal schedule. Feature key `sessions` (UI label is configurable, e.g. "Agenda").

Flutter location: `lib/features/sessions/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Program endpoints follow event visibility (public events may allow anonymous access). Personal schedule requires Bearer and event access.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/events/{eventId}/sessions` | Public/Bearer | Program (filterable, paginated, ETag) |
| 5.2 | GET | `/events/{eventId}/sessions/{sessionId}` | Public/Bearer | Session detail |
| 5.3 | GET | `/events/{eventId}/tracks` | Public/Bearer | Tracks |
| 5.4 | GET | `/events/{eventId}/rooms` | Public/Bearer | Rooms |
| 5.5 | GET | `/events/{eventId}/schedule` | Bearer | Personal schedule (session IDs) |
| 5.6 | PUT | `/events/{eventId}/schedule/{sessionId}` | Bearer | Add to schedule (idempotent) |
| 5.7 | DELETE | `/events/{eventId}/schedule/{sessionId}` | Bearer | Remove from schedule (idempotent) |

## 4. Models

### 4.1 `SessionSummary`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `eventId` | string | No | |
| `title` | string | No | |
| `startsAt` | date-time | No | |
| `endsAt` | date-time | No | |
| `type` | enum `keynote` \| `talk` \| `panel` \| `workshop` \| `break` \| `networking` \| `other` \| `unknown` | No | Breaks render compactly |
| `track` | `Track` | Yes | |
| `room` | `Room` | Yes | |
| `speakers` | list of `SpeakerRef` | No (may be empty) | |
| `tags` | list of string | No (may be empty) | |
| `isRestricted` | boolean | No | Restricted to some registration types; detail may be locked |
| `hasCme` | boolean | No | Shows CME badge when `cme` feature is enabled |

`Track`: `id` (No), `name` (No), `color` (Yes, `#RRGGBB`; app ensures contrast or ignores).
`Room`: `id` (No), `name` (No), `floor` (Yes), `capacity` (Yes, integer).
`SpeakerRef`: `id` (No), `name` (No), `photo` (`MediaAsset`, Yes), `role` enum `speaker` \| `moderator` \| `panelist` \| `unknown` (No).

### 4.2 `SessionDetail`

`SessionSummary` plus: `description` (Yes), `learningObjectives` list of string (No, may be empty), `materials` list of `{ id, title, file: MediaAsset }` (No, may be empty; only with access), `streamUrl` (Yes; only with access and online/hybrid), `locked` boolean (No; true when restricted and caller lacks access → description and materials omitted).

### 4.3 `PersonalSchedule`

`{ "eventId": string, "sessionIds": [string], "updatedAt": date-time }` — all No; `sessionIds` may be empty.

## 5. Endpoints

### 5.1 GET `/events/{eventId}/sessions`

**Query parameters**

| Name | Type | Description |
|------|------|-------------|
| `day` | date `YYYY-MM-DD` (event time zone) | Must be one of the event's `days` |
| `trackId` | string, repeatable | |
| `roomId` | string, repeatable | |
| `type` | enum, repeatable | |
| `q` | string ≤ 100 | Title, speaker name, tag |
| `startsAfter` | date-time | For "next sessions" sections |
| `sort` | `startsAt` (default) \| `title` | |
| `cursor`, `limit` | | default 50, **max 200** (full days load in one page) |

**Headers:** optional `If-None-Match`.

**Success — 200**

```json
{
  "data": [
    {
      "id": "01JFG0A1B2C3D4E5F6G7H8J9KM",
      "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM",
      "title": "Opening Keynote: The Future of Cardiac Care",
      "startsAt": "2027-03-10T09:00:00Z",
      "endsAt": "2027-03-10T10:00:00Z",
      "type": "keynote",
      "track": { "id": "01JFG1…", "name": "Main Stage", "color": "#0B3D91" },
      "room": { "id": "01JFG2…", "name": "Auditorium A", "floor": "Level 1", "capacity": 1200 },
      "speakers": [{ "id": "01JFH0…", "name": "Prof. Sam Lee", "photo": null, "role": "speaker" }],
      "tags": ["keynote"],
      "isRestricted": false,
      "hasCme": true
    }
  ],
  "meta": { "pagination": { "limit": 50, "nextCursor": null, "hasMore": false, "totalCount": 1 } }
}
```

**Errors:** `422 validation_failed` (bad `day`), `404 not_found`, `403 module_not_enabled`.
**Dart:** `SessionsRepository.getSessions(eventId, SessionQuery, PageRequest) → Result<PageResult<SessionSummary>>`.

### 5.2 GET `/events/{eventId}/sessions/{sessionId}`

**Success — 200:** `SessionDetail`.

```json
{
  "data": {
    "id": "01JFG0A1B2C3D4E5F6G7H8J9KM",
    "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM",
    "title": "Opening Keynote: The Future of Cardiac Care",
    "startsAt": "2027-03-10T09:00:00Z",
    "endsAt": "2027-03-10T10:00:00Z",
    "type": "keynote",
    "track": null,
    "room": null,
    "speakers": [],
    "tags": [],
    "isRestricted": false,
    "hasCme": false,
    "description": null,
    "learningObjectives": [],
    "materials": [],
    "streamUrl": null,
    "locked": false
  }
}
```

(Example shows the minimal valid shape; the UI must render it without empty sections.)

### 5.3 GET `/events/{eventId}/tracks` and 5.4 GET `/events/{eventId}/rooms`

Non-paginated lists of `Track` / `Room`, sorted by name.

### 5.5–5.7 Personal schedule

- 5.5 → **200** `PersonalSchedule`.
- 5.6 PUT (no body) → **200** `PersonalSchedule`. Adding a session already present is not an error.
- 5.7 DELETE → **200** `PersonalSchedule`. Removing an absent session is not an error.
- **Errors:** `401 unauthenticated`, `403 forbidden` (no event access), `404 not_found` (unknown session), `409 schedule_conflict` is **not** used — overlapping sessions are allowed; the app may warn locally.
- **Dart:** `getSchedule`, `addToSchedule`, `removeFromSchedule` → `Result<PersonalSchedule>`. The Cubit applies optimistic updates and reverts on failure.

## 6. Mock implementation behavior

- Fixture program: 3 days × ~25 sessions, 4 tracks, 6 rooms, breaks, a restricted workshop, sessions with zero to four speakers, generated relative to the mock clock.
- All filters, search, sorting and pagination implemented in memory.
- ETag: mock returns a hash of the dataset; `If-None-Match` match → 304 path exercised.
- Scenario `sessions_empty` (no program yet) and `sessions_slow` (3 s latency).

## 7. Backend implementation notes

- `day` is interpreted in the event's time zone.
- Restricted sessions must not leak description or materials to callers without access.
- Support ETags; agenda is the highest-traffic endpoint during live events.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
