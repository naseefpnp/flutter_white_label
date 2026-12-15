# API — Notifications

> **Proposed frontend API contract.** Not implemented by any backend yet. Push provider is open (Q-10); the push token contract below is provider-neutral.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Push token registration, in-app notification inbox, unread count, and notification preferences.

Flutter location: `lib/features/notifications/`. Push SDK integration lives in `lib/core/push/` once Q-10 is decided; in mock mode a mock push service delivers local notifications.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. All endpoints require Bearer.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | PUT | `/me/devices/current/push-token` | Bearer | Register or update push token |
| 5.2 | DELETE | `/me/devices/current/push-token` | Bearer | Unregister (on logout or opt-out) |
| 5.3 | GET | `/me/notifications` | Bearer | Inbox (paginated) |
| 5.4 | GET | `/me/notifications/unread-count` | Bearer | Badge count |
| 5.5 | POST | `/me/notifications/{notificationId}/read` | Bearer | Mark one read |
| 5.6 | POST | `/me/notifications/read-all` | Bearer | Mark all read |
| 5.7 | GET | `/me/notification-preferences` | Bearer | Preferences |
| 5.8 | PUT | `/me/notification-preferences` | Bearer | Update preferences |

## 4. Models

**`AppNotification`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `category` | enum `announcement` \| `session_reminder` \| `registration` \| `community` \| `certificate` \| `account_security` \| `system` \| `unknown` | No | |
| `title` | string | No | |
| `body` | string | Yes | |
| `createdAt` | date-time | No | |
| `readAt` | date-time | Yes | Null = unread |
| `scope` | `ScopeRef` | Yes | |
| `target` | `DeepLinkTarget` ([organizations.md §4.3](organizations.md#43-announcement-dart-announcement-shared-with-events)) | Yes | Where tapping navigates; unknown types open the inbox |
| `image` | `MediaAsset` | Yes | |

**`NotificationPreference`**: `category` (No), `channel` enum `push` \| `email` (No), `enabled` boolean (No), `locked` boolean (No; e.g. `account_security` cannot be disabled).

**Push payload (provider message data)** — the server sends `notificationId`, `category`, and `target` fields as data so the app can route on tap, then fetches the full notification.

## 5. Endpoints

### 5.1 PUT `/me/devices/current/push-token`

**Body:** `{ "provider": "fcm" | "apns", "token": "…", "permission": "granted" | "denied" | "provisional" }` — provider values depend on Q-10.
**Success — 204.** **Errors:** `422 validation_failed`.

### 5.2 DELETE `/me/devices/current/push-token` → **204**.

### 5.3 GET `/me/notifications`

**Query:** `unreadOnly` (boolean), `category` (repeatable), `cursor`, `limit` (default 20, max 50). Sort `createdAt` desc. Scoped to the app's organization.

```json
{
  "data": [
    {
      "id": "01JFN0A1B2C3D4E5F6G7H8J9KM",
      "category": "session_reminder",
      "title": "Starting in 15 minutes",
      "body": "Opening Keynote — Auditorium A",
      "createdAt": "2027-03-10T08:45:00Z",
      "readAt": null,
      "scope": { "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN", "eventId": "01JF3QA1B2C3D4E5F6G7H8J9KM" },
      "target": { "type": "session", "id": "01JFG0A1B2C3D4E5F6G7H8J9KM", "url": null },
      "image": null
    }
  ],
  "meta": { "pagination": { "limit": 20, "nextCursor": null, "hasMore": false, "totalCount": null } }
}
```

### 5.4 GET `/me/notifications/unread-count`

`{ "data": { "unreadCount": 3 } }`.

### 5.5 / 5.6 Mark read

5.5 → **200** `AppNotification` (idempotent). 5.6 → **200** `{ "data": { "unreadCount": 0 } }`.

### 5.7 / 5.8 Preferences

5.7 → **200** list of `NotificationPreference`. 5.8 body: `{ "preferences": [{ "category": "community", "channel": "push", "enabled": false }] }` → **200** full list. **Errors:** `422 validation_failed` (changing a `locked` preference).

## 6. Mock implementation behavior

- ~30 notifications across categories; marking read updates the unread count.
- Mock push service: in demo builds, creating certain mock events (registration confirmed, link created, certificate ready) inserts an inbox item and optionally shows a local notification.
- No push provider calls in mock mode.

## 7. Backend implementation notes

- Push credentials are per client application (each app is a separate store app).
- Notification content must not include sensitive personal data in push payloads.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
