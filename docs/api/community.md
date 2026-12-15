# API — Community

> **Proposed frontend API contract — PROVISIONAL.** Community scope is undefined (Q-09). This document specifies a minimal baseline (spaces, posts, comments, reactions, reporting, blocking, moderation) that satisfies app store user-generated content rules. It must be confirmed or revised before implementation of this module. Not implemented by any backend yet.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Discussion spaces scoped to an organization or an event. Store policies for user-generated content require: reporting content, blocking users, and timely moderation. Direct messaging and attendee directories are **not** included (not in requirements).

Flutter location: `lib/features/community/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. All endpoints require Bearer. Space access is decided by the server (event access, membership or role).

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/community/spaces` | Bearer | Spaces available in a scope |
| 5.2 | GET | `/community/spaces/{spaceId}/posts` | Bearer | Posts (paginated) |
| 5.3 | POST | `/community/spaces/{spaceId}/posts` | Bearer + idempotency | Create post |
| 5.4 | GET | `/community/posts/{postId}` | Bearer | Post detail |
| 5.5 | DELETE | `/community/posts/{postId}` | Bearer | Delete own post |
| 5.6 | GET | `/community/posts/{postId}/comments` | Bearer | Comments (paginated) |
| 5.7 | POST | `/community/posts/{postId}/comments` | Bearer + idempotency | Add comment |
| 5.8 | DELETE | `/community/comments/{commentId}` | Bearer | Delete own comment |
| 5.9 | PUT / DELETE | `/community/posts/{postId}/reaction` | Bearer | Like / unlike |
| 5.10 | POST | `/community/reports` | Bearer | Report post, comment or user |
| 5.11 | GET / PUT / DELETE | `/me/blocks` · `/me/blocks/{accountId}` | Bearer | Block list |
| 5.12 | POST | `/community/posts/{postId}/moderation` | Bearer (`community.post.moderate`) | Hide or remove |

## 4. Models

**`CommunitySpace`**: `id` (No), `scope` `ScopeRef` (No), `name` (No), `description` (Yes), `canPost` boolean (No), `postCount` integer (Yes), `lastActivityAt` date-time (Yes).

**`AuthorRef`**: `accountId` (No), `displayName` (No; server provides a fallback such as "Attendee"), `avatar` `MediaAsset` (Yes), `badge` enum `speaker` \| `organizer` \| `moderator` \| `none` \| `unknown` (No).

**`CommunityPost`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `spaceId` | string | No | |
| `author` | `AuthorRef` | No | |
| `body` | string | No | Plain text, 1–5000 chars |
| `images` | list of `MediaAsset` | No (may be empty) | Max 4 |
| `createdAt` | date-time | No | |
| `editedAt` | date-time | Yes | |
| `reactionCount` | integer | No | |
| `commentCount` | integer | No | |
| `viewerHasReacted` | boolean | No | |
| `viewerCanDelete` | boolean | No | |
| `status` | enum `visible` \| `hidden` \| `removed` \| `unknown` | No | Non-visible posts are returned only to authors and moderators |

**`CommunityComment`**: `id`, `postId`, `author`, `body` (1–2000), `createdAt`, `viewerCanDelete`, `status` — all No.

## 5. Endpoints

### 5.1 GET `/community/spaces`

**Query:** `organizationId` (required), `eventId` (optional). **Success — 200:** list of `CommunitySpace` (not paginated).

### 5.2 GET `/community/spaces/{spaceId}/posts`

**Query:** `cursor`, `limit` (default 20, max 50). Sort: newest first. Posts by blocked accounts are excluded server-side.

```json
{
  "data": [
    {
      "id": "01JFJ0A1B2C3D4E5F6G7H8J9KM",
      "spaceId": "01JFJ1…",
      "author": { "accountId": "01JFB0…", "displayName": "Alex Morgan", "avatar": null, "badge": "none" },
      "body": "Who else is attending the imaging workshop tomorrow?",
      "images": [],
      "createdAt": "2027-03-10T12:30:00Z",
      "editedAt": null,
      "reactionCount": 4,
      "commentCount": 2,
      "viewerHasReacted": false,
      "viewerCanDelete": true,
      "status": "visible"
    }
  ],
  "meta": { "pagination": { "limit": 20, "nextCursor": "Y3Vyc29y", "hasMore": true, "totalCount": null } }
}
```

### 5.3 POST `/community/spaces/{spaceId}/posts`

**Body:** `{ "body": "…", "imageFileIds": [] }` — body 1–5000 chars after trim; up to 4 images uploaded with purpose `community_image`.
**Success — 201:** `CommunityPost`. **Errors:** `422 validation_failed`, `403 forbidden` (`canPost` false), `422 content_rejected` (automatic filter, if the backend implements one), `429 rate_limited`.

### 5.4–5.9

- 5.4 → `CommunityPost`; 5.5, 5.8 → 204 (`403 forbidden` if not own and not moderator).
- 5.6 → paginated `CommunityComment`, oldest first. 5.7 body `{ "body": "…" }` → 201 `CommunityComment`.
- 5.9 PUT/DELETE (no body) → 200 `{ "data": { "reactionCount": 5, "viewerHasReacted": true } }`.

### 5.10 POST `/community/reports`

**Body:** `{ "targetType": "post" | "comment" | "account", "targetId": "…", "reason": "spam" | "harassment" | "inappropriate" | "misinformation" | "other", "comment": null }`.
**Success — 202:** `{ "data": { "reportId": "…", "status": "received" } }`. The app hides the reported item locally for the reporter.

### 5.11 Blocks

GET `/me/blocks` → list of `AuthorRef`; PUT `/me/blocks/{accountId}` → 204; DELETE → 204.

### 5.12 POST `/community/posts/{postId}/moderation`

**Body:** `{ "action": "hide" | "remove" | "restore", "reason": null }` → 200 `CommunityPost`. **Errors:** `403 forbidden`.

## 6. Mock implementation behavior

- Two spaces (organization "General", event "Summit 2027 Lounge"), ~80 posts with comments, some with images, some by blocked users (excluded).
- Create, delete, react, report and block mutate the mock store; reports hide content for the reporter.
- Body containing `"trigger-reject"` returns `422 content_rejected`.

## 7. Backend implementation notes

- Required by store policies: report handling workflow, blocking, moderation within a defined time, and an EULA/terms acceptance covering objectionable content.
- Never expose posts from spaces the caller cannot access.
- New error code: `content_rejected` (422).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
