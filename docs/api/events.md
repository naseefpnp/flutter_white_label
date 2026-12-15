# API — Events

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Event directory (organization mode), "My events" (organization mode), event details (both modes) and event announcements.

Flutter location: `lib/features/events/`. In event mode only the fixed event is requested; a different `eventId` returns `404 not_found`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Directory and detail are public for `public` events when anonymous browsing is allowed; `/me/events` requires Bearer. Visibility levels are pending Q-24.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/organizations/{organizationId}/events` | Public/Bearer | Event directory (paginated, filterable) |
| 5.2 | GET | `/me/events` | Bearer | Events the account is registered for or has access to |
| 5.3 | GET | `/events/{eventId}` | Public/Bearer | Event detail (supports ETag) |
| 5.4 | GET | `/events/{eventId}/announcements` | Public/Bearer | Event announcements (paginated) |

## 4. Models

### 4.1 `EventSummary`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `organizationId` | string | No | |
| `title` | string | No | |
| `startsAt` | date-time | No | |
| `endsAt` | date-time | No | |
| `timezone` | string (IANA) | No | Display times in this zone (Q-42) |
| `status` | enum `published` \| `ended` \| `archived` \| `cancelled` \| `unknown` | No | Drafts are never returned |
| `visibility` | enum `public` \| `members_only` \| `invite_only` \| `unknown` | No | |
| `cover` | `MediaAsset` | Yes | Fallback: branded placeholder |
| `venueName` | string | Yes | Null for online events |
| `city` | string | Yes | |
| `format` | enum `in_person` \| `online` \| `hybrid` \| `unknown` | Yes | |
| `access` | `EventAccess` | Yes | Present when the request is authenticated |

### 4.2 `EventAccess`

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `hasAccess` | boolean | No | Can use attendee features |
| `isRegistered` | boolean | No | |
| `registrationStatus` | enum (see [registration.md §4.4](registration.md#44-registration)) | Yes | |
| `lockedReason` | enum `requires_registration` \| `members_only` \| `invite_only` \| `unknown` | Yes | Set when `hasAccess` is false |

### 4.3 `EventDetail` (Dart `EventDetail`)

`EventSummary` plus:

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `summary` | string | Yes | Short text |
| `description` | string | Yes | Long text (rich text format Q-50) |
| `venue` | `Venue` | Yes | |
| `onlineUrl` | string | Yes | Only when `access.hasAccess` |
| `websiteUrl` | string | Yes | |
| `contactEmail` | string | Yes | |
| `gallery` | list of `MediaAsset` | No (may be empty) | |
| `days` | list of `CalendarDate` (`YYYY-MM-DD`, event time zone) | No | Used by the sessions day picker |
| `modules` | list of feature key | No | Modules enabled for this event (narrows app features) |
| `customFields` | list of `EventField` | No (may be empty) | Server-defined label/value pairs for the event details workflow |

`Venue`: `name` (No), `addressLine1` (Yes), `addressLine2` (Yes), `city` (Yes), `postalCode` (Yes), `country` (Yes, ISO 3166-1 alpha-2), `latitude` (Yes, number), `longitude` (Yes), `mapUrl` (Yes).

`EventField`: `key` (No), `label` (No), `value` (No), `type` enum `text` \| `url` \| `email` \| `phone` (No).

`Announcement`: see [organizations.md §4.3](organizations.md#43-announcement-dart-announcement-shared-with-events).

## 5. Endpoints

### 5.1 GET `/organizations/{organizationId}/events`

**Query parameters**

| Name | Type | Default | Description |
|------|------|---------|-------------|
| `timeframe` | enum `upcoming` \| `ongoing` \| `past` \| `all` | `upcoming` | `upcoming` includes ongoing |
| `q` | string (≤ 100) | — | Title and venue search |
| `from`, `to` | date (`YYYY-MM-DD`) | — | Starts within range |
| `format` | enum | — | |
| `sort` | `startsAt` \| `-startsAt` | `startsAt` for upcoming, `-startsAt` for past | |
| `cursor`, `limit` | | limit 20, max 50 | |

**Success — 200**

```json
{
  "data": [
    {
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
      "city": "London",
      "format": "in_person",
      "access": { "hasAccess": false, "isRegistered": false, "registrationStatus": null, "lockedReason": "requires_registration" }
    }
  ],
  "meta": { "pagination": { "limit": 20, "nextCursor": "c2VjcmV0", "hasMore": true, "totalCount": null } }
}
```

**Errors:** `422 validation_failed` (invalid filter), `404 not_found`.
**Dart:** `EventsRepository.getDirectory(EventDirectoryQuery, PageRequest) → Result<PageResult<EventSummary>>`.
**Mock:** 40 fixture events across past, ongoing, upcoming; filters and sort applied in memory; `members_only` events visible only to the member account.

### 5.2 GET `/me/events`

**Query:** `timeframe` (default `upcoming`), `cursor`, `limit`. **Success:** paginated `EventSummary` with `access` populated. Empty list → "no events yet" state.

### 5.3 GET `/events/{eventId}`

**Headers:** optional `If-None-Match`. **Success — 200** (with `ETag`) or **304**.

```json
{
  "data": {
    "id": "01JF3QA1B2C3D4E5F6G7H8J9KM",
    "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN",
    "title": "Acme Summit 2027",
    "startsAt": "2027-03-10T08:00:00Z",
    "endsAt": "2027-03-12T17:00:00Z",
    "timezone": "Europe/London",
    "status": "published",
    "visibility": "public",
    "cover": { "id": "01JFE3…", "url": "https://cdn.example-platform.com/e/summit/cover.jpg", "mimeType": "image/jpeg", "width": 1600, "height": 900, "expiresAt": null, "blurHash": "LEHV6nWB2yk8pyo0adR*.7kCMdnj" },
    "venueName": "ExCeL London",
    "city": "London",
    "format": "in_person",
    "access": { "hasAccess": true, "isRegistered": true, "registrationStatus": "confirmed", "lockedReason": null },
    "summary": "Three days of cardiovascular science and practice.",
    "description": "Join 2,000 specialists…",
    "venue": { "name": "ExCeL London", "addressLine1": "Royal Victoria Dock", "addressLine2": null, "city": "London", "postalCode": "E16 1XL", "country": "GB", "latitude": 51.5081, "longitude": 0.0295, "mapUrl": null },
    "onlineUrl": null,
    "websiteUrl": "https://summit.example.org",
    "contactEmail": "summit@acme-society.example.org",
    "gallery": [],
    "days": ["2027-03-10", "2027-03-11", "2027-03-12"],
    "modules": ["sessions", "speakers", "registration", "certificates"],
    "customFields": [{ "key": "dress_code", "label": "Dress code", "value": "Business casual", "type": "text" }]
  }
}
```

**Errors:** `404 not_found` (unknown, draft, hidden, or outside app scope), `401 unauthenticated` (non-public event without token).
**Dart:** `getEvent(eventId) → Result<EventDetail>`.
**Mock:** returns the fixture event; scenario `event_cancelled` sets `status: cancelled`; `event_minimal` returns only required fields (all nullable fields null, lists empty) to test null-safe UI.

### 5.4 GET `/events/{eventId}/announcements`

Same shape, pagination and sorting as [organizations.md §5.2](organizations.md#52-get-organizationsorganizationidannouncements), with `scope.eventId` set.

## 6. Mock implementation behavior

- Fixture dates are generated relative to "now" (mock clock) so upcoming/ongoing/past states stay realistic over time. The mock clock can be pinned in tests.
- Scenario `directory_empty` returns empty pages; `directory_error` returns `500 internal_error` on page 2 to test pagination error handling.

## 7. Backend implementation notes

- Event apps: only the fixed event is accessible; organization apps: only the app organization's events.
- `access` must reflect registration, membership rule, invitation and role sources.
- `modules` must equal the server-side entitlement used for enforcement.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
