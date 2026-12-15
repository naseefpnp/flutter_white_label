# API — Organizations, Memberships and Announcements

> **Proposed frontend API contract.** Not implemented by any backend yet. Conventions: [api_contract.md](../api_contract.md).
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Organization profile for the organization home, the signed-in account's organization memberships (access relationship, not the Membership programs module), invitation acceptance, and organization announcements.

Flutter location: `lib/features/organizations/`.

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Organization profile and announcements are public when anonymous browsing is allowed; otherwise Bearer. Memberships and invitations require Bearer. The `organizationId` must be the app's organization; any other ID returns `404 not_found`.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/organizations/{organizationId}` | Public/Bearer | Organization profile |
| 5.2 | GET | `/organizations/{organizationId}/announcements` | Public/Bearer | Announcements (paginated) |
| 5.3 | GET | `/me/memberships` | Bearer | Account's membership in the app's organization |
| 5.4 | GET | `/invitations/{token}` | Bearer | Preview an invitation |
| 5.5 | POST | `/invitations/{token}/accept` | Bearer + idempotency | Accept an invitation |

## 4. Models

### 4.1 `OrganizationSummary`

| Field | Type | Null? |
|-------|------|-------|
| `id` | string | No |
| `name` | string | No |
| `shortName` | string | Yes |
| `logo` | `MediaAsset` | Yes |

### 4.2 `Organization` (Dart `Organization`)

`OrganizationSummary` plus:

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `description` | string | Yes | Plain text with line breaks (rich text format: Q-50) |
| `websiteUrl` | string | Yes | |
| `contactEmail` | string | Yes | |
| `contactPhone` | string | Yes | |
| `timezone` | string (IANA) | No | |
| `socialLinks` | list of `SocialLink` | No (may be empty) | `{ type: enum website/linkedin/x/facebook/instagram/youtube/other, url }` |

Branding (colors, logo used in the app chrome) comes from the client configuration, not from this endpoint.

### 4.3 `Announcement` (Dart `Announcement`, shared with events)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `scope` | `ScopeRef` | No | |
| `title` | string | No | |
| `body` | string | Yes | |
| `publishedAt` | date-time | No | |
| `pinned` | boolean | No | Pinned first |
| `image` | `MediaAsset` | Yes | |
| `link` | `DeepLinkTarget` | Yes | `{ type: enum event/session/speaker/registration/url, id?: string, url?: string }` |

### 4.4 `OrganizationMembership` (Dart `OrganizationMembership`)

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `organizationId` | string | No | |
| `status` | enum `invited` \| `active` \| `suspended` \| `ended` \| `unknown` | No | |
| `roles` | list of string | No | Organization role keys |
| `validFrom` | date-time | Yes | |
| `validUntil` | date-time | Yes | |
| `memberNumber` | string | Yes | Display only |

### 4.5 `InvitationPreview`

`purpose` enum `membership` \| `event_access` \| `role` \| `speaker` (No), `organizationName` (No), `eventTitle` (Yes), `roleKey` (Yes), `expiresAt` (No), `invitedEmailMasked` (No).

## 5. Endpoints

### 5.1 GET `/organizations/{organizationId}`

**Success — 200**

```json
{
  "data": {
    "id": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN",
    "name": "Acme Medical Society",
    "shortName": "AMS",
    "logo": { "id": "01JFE0…", "url": "https://cdn.example-platform.com/o/ams/logo.png", "mimeType": "image/png", "width": 512, "height": 512, "expiresAt": null, "blurHash": null },
    "description": "A professional society for cardiovascular specialists.",
    "websiteUrl": "https://acme-society.example.org",
    "contactEmail": "info@acme-society.example.org",
    "contactPhone": null,
    "timezone": "Europe/London",
    "socialLinks": [{ "type": "linkedin", "url": "https://www.linkedin.com/company/example" }]
  }
}
```

**Errors:** `404 not_found`, `401 unauthenticated` (when anonymous browsing is not allowed).
**Dart:** `OrganizationRepository.getOrganization(id) → Result<Organization>`.

### 5.2 GET `/organizations/{organizationId}/announcements`

**Query parameters:** `cursor`, `limit` (default 20, max 50), `pinnedOnly` (boolean, default false).
**Sort:** pinned first, then `publishedAt` descending (fixed).

**Success — 200**

```json
{
  "data": [
    {
      "id": "01JFE1A1B2C3D4E5F6G7H8J9KM",
      "scope": { "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN", "eventId": null },
      "title": "Early registration for Summit 2027 is open",
      "body": "Members save 20% until 31 January.",
      "publishedAt": "2026-12-10T09:00:00Z",
      "pinned": true,
      "image": null,
      "link": { "type": "event", "id": "01JF3QA1B2C3D4E5F6G7H8J9KM", "url": null }
    }
  ],
  "meta": { "pagination": { "limit": 20, "nextCursor": null, "hasMore": false, "totalCount": null } }
}
```

**Dart:** `getAnnouncements(orgId, PageRequest) → Result<PageResult<Announcement>>`.

### 5.3 GET `/me/memberships`

Returns memberships **within the app's organization only** (application scope). At most one item.

**Success — 200**

```json
{
  "data": [
    { "id": "01JFE2…", "organizationId": "01JF3Q8Z7Y6X5W4V3T2S1R0QPN", "status": "active", "roles": ["org_member"], "validFrom": "2026-01-01T00:00:00Z", "validUntil": "2026-12-31T23:59:59Z", "memberNumber": "AMS-004211" }
  ]
}
```

Empty list = not a member.

### 5.4 GET `/invitations/{token}` and 5.5 POST `/invitations/{token}/accept`

Deep link `/<app-link-domain>/invite/{token}` opens the preview (domain Q-11). Accept requires `Idempotency-Key` and an empty body.
**Success:** 5.4 → 200 `InvitationPreview`; 5.5 → 200 `{ "data": { "purpose": "membership", "membership": { … } | null, "eventId": "…" | null } }`.
**Errors:** `404 not_found` (invalid token), `410 invitation_expired`, `409 invitation_email_mismatch` (signed-in account's verified identities do not include the invited address; the app explains and offers to switch account), `409 conflict` (already accepted).

## 6. Mock implementation behavior

- One fixture organization per test client plus the client's configured organization ID.
- 25 announcements (3 pinned) to exercise pagination; scenario `empty_announcements` returns none.
- Mock invitation tokens: `invite-membership-ok`, `invite-expired` (410), `invite-mismatch` (409).

## 7. Backend implementation notes

- Never return data for organizations other than the app's organization, even if the account has memberships elsewhere.
- Which history (registrations, certificates, CME) remains visible after a membership ends is open (Q-35); the app shows whatever the module endpoints return.
- New error codes: `invitation_expired` (410), `invitation_email_mismatch` (409).

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
