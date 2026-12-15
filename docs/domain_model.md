# Domain Model (Conceptual)

Status: **Draft for review** · Owner topic: conceptual entities, ownership and relationships behind the API contracts

> **Scope.** This is a conceptual model to explain the API contracts and the app's assumptions. It is **not** a database design; storage is the separate backend project's decision. It replaces the earlier `database_design.md`.

## 1. Entities and relationships

```mermaid
erDiagram
  ORGANIZATION ||--o{ CLIENT_APPLICATION : owns
  ORGANIZATION ||--o{ EVENT : owns
  ORGANIZATION ||--o| IDENTITY_REALM : "may own"
  CLIENT_APPLICATION }o--o| EVENT : "fixed event (event mode)"
  IDENTITY_REALM ||--o{ ACCOUNT : contains
  ACCOUNT ||--o{ AUTH_IDENTITY : "signs in with"
  ACCOUNT ||--o{ LINK : "global side / org side"
  ACCOUNT ||--o{ ORGANIZATION_MEMBERSHIP : has
  ACCOUNT ||--o{ EVENT_ACCESS : has
  ACCOUNT ||--o{ ROLE_ASSIGNMENT : has
  EVENT ||--o{ REGISTRATION_TYPE : offers
  ACCOUNT ||--o{ REGISTRATION : makes
  EVENT ||--o{ SESSION : schedules
  SESSION }o--o{ SPEAKER : features
  ACCOUNT ||--o{ PERSONAL_SCHEDULE_ITEM : saves
  EVENT ||--o{ CME_ACTIVITY : offers
  ACCOUNT ||--o{ CME_CLAIM : makes
  ACCOUNT ||--o{ CERTIFICATE : receives
  ORGANIZATION ||--o{ COMMUNITY_SPACE : has
  ORGANIZATION ||--o{ MEMBERSHIP_PLAN : offers
  ACCOUNT ||--o{ MEMBERSHIP_SUBSCRIPTION : holds
  ACCOUNT ||--o{ NOTIFICATION : receives
  ORGANIZATION ||--o{ ANNOUNCEMENT : publishes
```

## 2. Ownership (tenant) rules

| Entity | Owner | API module |
|--------|-------|-----------|
| Client application | Organization (platform-managed) | App bootstrap |
| Organization | — (tenant) | Organizations |
| Event | Organization | Events |
| Identity realm | Platform (global) or organization | Authentication |
| Account | Its realm | Authentication, Profile |
| Link | Global account + organization account; tenant = organization | Authentication |
| Organization membership | Organization | Organizations |
| Event access | Event | Events (as `EventAccess`) |
| Role assignment | Platform, organization or event scope | Profile (capabilities) |
| Announcement | Organization or event | Organizations, Events |
| Registration type, registration | Event | Registration |
| Session, track, room, personal schedule | Event | Sessions |
| Speaker | Event | Speakers |
| Community space, post, comment | Organization or event | Community |
| Membership plan, subscription | Organization | Membership |
| CME activity, claim | Event (transcript: organization) | CME |
| Certificate | Organization or event | Certificates |
| Notification | Account within an organization | Notifications |
| File | Uploading account within an organization | Files |

## 3. Assumptions the app makes

1. An event belongs to exactly one organization.
2. A client application belongs to exactly one organization, and an organization may own many client applications (Q-01 resolved). An event app has exactly one fixed event. Client application, organization and event are separate entities with separate identifiers.
3. An account belongs to exactly one realm; organization-realm accounts belong to the app's organization.
4. The app acts as one account at a time.
5. All data shown in an app belongs to the app's organization (application scope), even if the account has memberships elsewhere.
6. Registrations, CME claims and certificates belong to the account that created or received them; linking or unlinking does not move them.
7. "Organization membership" (access) and "Membership subscription" (business module) are different entities.

## 4. Mock store mapping

The mock backend (`lib/mock/store`) keeps one in-memory table per entity above, seeded from fixtures, with the same ownership rules: mock data sources filter by the app's organization and (event mode) fixed event, so isolation behavior can be demonstrated and tested in mock mode.
