# Backend Integration Requirements (External Backend)

Status: **Draft for review** · Owner topic: the boundary between this Flutter repository and the separate backend project; requirements the backend must satisfy

> **Scope.** The backend is a **separate project**. Nothing in this document is implemented in this repository, and this repository does not plan the backend's internal design. This document lists what the Flutter app depends on, so the backend team can implement compatible behavior. It replaces the earlier `backend_architecture.md`.

## 1. Integration boundary

```mermaid
flowchart LR
  subgraph This repository
    APP[Flutter app<br/>mock + remote data sources]
    CLI[Build CLI]
    DOCS[docs/api contracts]
  end
  subgraph Separate backend project
    API[REST API /v1]
  end
  APP -- HTTPS JSON per docs/api --> API
  DOCS -. contract .-> API
```

| This repository owns | The backend project owns |
|---------------------|-------------------------|
| API contracts the app consumes (`docs/api/`) | Implementing and verifying those contracts |
| Mock implementations that follow the contracts | Data storage, business rules, enforcement |
| Client configuration and build tooling | Client application registry, entitlements, accounts |
| Frontend security (secure storage, no secrets in app) | Server-side security, tenant isolation, authorization |

The backend's technology is the backend project's decision. The original Phase 0 brief named Laravel and MySQL with a shared multi-tenant database and a modular monolith; those decisions now belong to the backend project and are recorded only for context (ADR-002, ADR-003).

## 2. Contract compliance requirements

1. Implement endpoints, fields, enums, status codes and error codes exactly as documented in `docs/api/`, or propose changes through the contract change process ([api_contract.md §11](api_contract.md#11-contract-lifecycle-approval-and-change-management)).
2. Use the common envelope, pagination, error format, headers and data conventions in [api_contract.md](api_contract.md).
3. Respect nullability: fields marked `No` are always present and non-null.
4. Never remove or rename fields in `/v1`; additive changes only.
5. Return unknown enum values only after the app version handling them is the minimum supported version, or rely on the app's `unknown` fallback where acceptable.
6. Provide a staging environment where the app's remote data sources can be verified before a module is switched from mock to API.

## 3. Multi-tenancy and isolation requirements

| ID | Requirement |
|----|-------------|
| BR-TEN-01 | The organization is the tenant. No API path may read or write another organization's data. |
| BR-TEN-02 | `X-Client-App` is a public identifier. It must never authenticate a request or grant permissions. |
| BR-TEN-03 | Application scope: requests from an organization app may access only that organization's resources; requests from an event app may access only its organization's non-event resources and its fixed event. |
| BR-TEN-04 | Tenant context comes from the resource accessed and the caller's memberships and roles, checked against application scope — not from client-supplied headers alone. |
| BR-TEN-05 | Resources outside the caller's scope return `404 not_found` (no existence disclosure). |
| BR-TEN-06 | Identifiers exposed to the app must be non-sequential (ULID recommended). Authorization must not depend on ID secrecy. |
| BR-TEN-07 | Automated tenant isolation tests covering every endpoint are strongly recommended (the original Phase 0 testing design is a good starting point). |

## 4. Identity and authentication requirements

| ID | Requirement |
|----|-------------|
| BR-ID-01 | One global realm; zero or one organization realm per organization; verified identifiers unique per realm. |
| BR-ID-02 | Each client application has a server-side list of accepted realms (global and/or its own organization realm), returned in bootstrap and enforced on sign-in. |
| BR-ID-03 | No account enumeration in challenge, recovery, sign-up or linking responses. |
| BR-ID-04 | OTPs hashed at rest, expiring, attempt-limited, rate-limited per identifier and IP. |
| BR-ID-05 | Access tokens short-lived; refresh tokens rotate on every use; reuse of a used refresh token revokes the whole token family. |
| BR-ID-06 | Tokens bound to the client application and device they were issued for; mismatch → `401 auth_token_client_mismatch`. |
| BR-ID-07 | Linking only global ↔ organization; at most one active link per organization realm per global account and one global link per organization account; requires full authentication as both accounts and explicit consent (version recorded). Matching emails are never sufficient. |
| BR-ID-08 | Every request acts as exactly one account. Switching (`POST /auth/switch`) issues tokens for a linked account only if the current app accepts its realm; realm policy may require re-authentication as the target. |
| BR-ID-09 | Unlinking moves no data; tokens obtained via switching are revoked. |
| BR-ID-10 | Recovery uses verified channels of the same account only and revokes existing refresh tokens. |
| BR-ID-11 | Lifecycle: membership end, organization offboarding, account deletion (with grace period) revoke tokens and links as described in [authentication_and_identity.md](authentication_and_identity.md). |
| BR-ID-12 | Audit and notify for link, unlink, switch, recovery, password change, deletion request. |
| BR-ID-13 | Store requirement: in-app account deletion must be supported (`POST /me/deletion-request`). |

## 5. Authorization requirements

| ID | Requirement |
|----|-------------|
| BR-AZ-01 | All authorization is enforced by the API. The app only hides what the API would refuse. |
| BR-AZ-02 | Roles are scoped to platform, organization or event; role names and permission keys used by the app are listed in [user_roles_and_flows.md](user_roles_and_flows.md). |
| BR-AZ-03 | `GET /me/capabilities` must reflect the same rules used for enforcement, including application scope. |
| BR-AZ-04 | Module entitlements (`bootstrap.modules`, `event.modules`) must match enforcement; a disabled module returns `403 module_not_enabled`. |
| BR-AZ-05 | Platform staff access must not be possible through client application tokens. |

## 6. Data protection requirements

- Sensitive data (registration answers marked `isSensitive`, professional identifiers if added) must be protected at rest and access-logged.
- Push payloads must not contain sensitive personal data.
- Certificate verification returns minimal data.
- Retention and deletion rules depend on Q-14 and Q-36.

## 7. Operational requirements the app depends on

| ID | Requirement |
|----|-------------|
| BR-OP-01 | Bootstrap returns version policy; `426 app_version_unsupported` enforces the minimum version. |
| BR-OP-02 | Client applications can be disabled server-side (`client_app_disabled`). |
| BR-OP-03 | ETag support on event detail, sessions and speakers (high traffic during live events). |
| BR-OP-04 | Idempotency keys honored for 24 h on creating endpoints. |
| BR-OP-05 | `X-Request-Id` echoed; `requestId` in error bodies. |
| BR-OP-06 | Push credentials per client application (each app is a separate store app; provider per Q-10). |
| BR-OP-07 | HTTPS only (TLS 1.2+). Certificate pinning decision (Q-17) affects certificate rotation procedures. |
| BR-OP-08 | Signed URLs for private media with `expiresAt`. |

## 8. Recommendations carried over from the original Phase 0 design

These were proposed when the backend was in scope. They are **recommendations for the backend project**, not decisions of this repository:

- Laravel modular monolith with modules mirroring `docs/api` modules; cross-module access through contracts and events.
- `organization_id` on every tenant-owned row, `event_id` plus composite foreign keys on event-owned rows.
- Internal BIGINT keys with public ULIDs.
- Scoped role assignments with a code-defined permission catalog.
- Opaque access tokens with platform-owned rotating refresh tokens (Sanctum-style), unless third-party OAuth clients are needed (Q-28).
- Redis for cache, rate limiting and queues; queued jobs for notifications, certificate generation and deletion processing.
- An interim administration mechanism before the management dashboard exists (Q-03).

The conceptual data model behind the contracts is in [domain_model.md](domain_model.md).

## 9. Questions owned by the backend project

Not blocking frontend work: Q-03 (interim administration), Q-18 (load targets), Q-28 (third-party API consumers), Q-34 (account consolidation), Q-36 (retention periods), Q-37 (malware scanning), Q-38 (hosting and storage). See [phase_0_review.md](phase_0_review.md).
