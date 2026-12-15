# API — Membership Programs

> **Proposed frontend API contract — PROVISIONAL.** Membership module scope is undefined (Q-12) and payments are undecided (Q-08). This document covers read-only membership plans and the account's subscriptions. Purchasing and renewal are excluded. Not implemented by any backend yet.
>
> **Contract revision:** 0.1 · **Status:** Proposed · Lifecycle and approval: [api_contract.md §11](../api_contract.md#11-contract-lifecycle-approval-and-change-management)

## 1. Overview

Shows an organization's membership programs and the signed-in account's membership status (for example on the organization dashboard and a member card screen). This is the business "Membership" module; the access relationship is `OrganizationMembership` in [organizations.md](organizations.md).

Flutter location: `lib/features/membership/`. Organization mode by default (event mode Q-06).

## 2. Base URL and authentication

`{apiBaseUrl}/v1`. Plans may be public; subscriptions require Bearer.

## 3. Endpoint summary

| # | Method | Path | Auth | Purpose |
|---|--------|------|------|--------|
| 5.1 | GET | `/organizations/{organizationId}/membership-plans` | Public/Bearer | Plans |
| 5.2 | GET | `/me/membership-subscriptions` | Bearer | Account's subscriptions in the app's organization |

## 4. Models

**`MembershipPlan`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `name` | string | No | |
| `description` | string | Yes | |
| `benefits` | list of string | No (may be empty) | |
| `durationMonths` | integer | Yes | Null = no fixed term |
| `priceDisplay` | string | Yes | Informational text only (Q-08) |
| `joinUrl` | string | Yes | External join/renew page if the organization uses one (Q-08, Q-12) |

**`MembershipSubscription`**

| Field | Type | Null? | Description |
|-------|------|-------|-------------|
| `id` | string | No | |
| `plan` | `{ id, name }` | No | |
| `status` | enum `active` \| `grace` \| `expired` \| `cancelled` \| `pending` \| `unknown` | No | |
| `startsAt` | date-time | No | |
| `endsAt` | date-time | Yes | |
| `memberNumber` | string | Yes | |
| `card` | `MemberCard` | Yes | `{ qrPayload?: string, displayName: string }` for a digital member card |

## 5. Endpoints

### 5.1 GET `/organizations/{organizationId}/membership-plans`

**Success — 200** (not paginated)

```json
{
  "data": [
    { "id": "01JFK0A1B2C3D4E5F6G7H8J9KM", "name": "Full member", "description": "For practising specialists.", "benefits": ["Member pricing at events", "Journal access"], "durationMonths": 12, "priceDisplay": null, "joinUrl": null }
  ]
}
```

**Errors:** `404 not_found`, `403 module_not_enabled`.

### 5.2 GET `/me/membership-subscriptions`

**Query:** `status` (optional, repeatable). **Success — 200:** list (not paginated; few items).

```json
{
  "data": [
    { "id": "01JFK1…", "plan": { "id": "01JFK0…", "name": "Full member" }, "status": "active", "startsAt": "2026-01-01T00:00:00Z", "endsAt": "2026-12-31T23:59:59Z", "memberNumber": "AMS-004211", "card": { "qrPayload": null, "displayName": "Dr Alex Morgan" } }
  ]
}
```

Empty list → "not a member" state with plans and `joinUrl` if present.

## 6. Mock implementation behavior

- Three plans; `member@acme-society.org` has an active subscription, `alex.morgan@example.com` has an expired one, others none.
- Scenario `membership_grace` sets status `grace` to test expiry banners.

## 7. Backend implementation notes

- Subscription status must be consistent with `OrganizationMembership` (members-only access depends on it).
- If purchasing is added (Q-08), app store rules for digital goods versus real-world services must be assessed before designing the contract.

## 8. Changelog

| Revision | Date | Change | Class | Approved by |
|----------|------|--------|-------|-------------|
| 0.1 | 2026-12-15 | Initial proposed contract | — | Contract owner (pending) |
