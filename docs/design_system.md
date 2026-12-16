# Design System Requirements

Status: **Draft for review** · Owner topic: design tokens, components, states, accessibility, design process

No final visual designs exist or are assumed. This document defines what the design system must support and the process to produce designs before screens are implemented.

## 1. Principles

1. **One component library, many brands.** Components are styled only through tokens derived from client branding.
2. **Brand expression is bounded.** Clients control color, logo, typeface and a few shape choices. Layout, spacing, component behavior and accessibility rules are platform-owned, which keeps quality consistent and testing tractable.
3. **Accessible by default.** A brand that cannot meet contrast requirements is adjusted at validation time, not at runtime.
4. **Platform-appropriate.** Material-based (the repository uses the `material_ui` package) with adaptive behavior where iOS users expect it (back gestures, date pickers, share sheets).

## 2. Token model

| Layer | Examples | Source |
|-------|----------|--------|
| Brand inputs | `primary`, `secondary`, logo, font family | `runtime.branding` |
| Semantic color roles | `primary`, `onPrimary`, `surface`, `surfaceVariant`, `outline`, `success`, `warning`, `error`, `info` | Derived by `ThemeBuilder` (missing roles generated from brand inputs) |
| Typography scale | display, headline, title, body, label (sizes, weights, line heights) | Platform-owned scale; font family from branding; `scale` option adjusts size steps |
| Spacing | 4-pt grid: 4, 8, 12, 16, 24, 32, 48 | Platform-owned |
| Shape | corner radius set (`none`/`small`/`medium`/`large`) | Branding option |
| Elevation and motion | levels, durations, curves | Platform-owned; respect reduced-motion |
| Iconography | approved icon keys → icon glyphs | Platform-owned set; config references keys |

Status colors (`success`, `warning`, `info`) are platform defaults adjusted for contrast against the brand surface. They are not client-configurable in schema 1.0, to protect meaning consistency.

## 3. Branding resolution

1. Load resolved branding from runtime config.
2. Build light `ColorScheme` (and dark if provided; otherwise light only, Q-40).
3. Register bundled fonts with `FontLoader` at startup; fall back to platform font if loading fails (logged).
4. Create `ThemeData` plus a `ThemeExtension` for semantic roles not in Material (status colors, brand gradients if approved later).
5. Logo widget chooses `logo.onPrimary` on primary surfaces.

## 4. Navigation patterns

| Pattern | Used for |
|---------|---------|
| Bottom tabs (2–5) | Default for both modes |
| Drawer | Clients with many destinations |
| Event shell inside organization mode | Event-level tabs or a segmented header when inside `/events/:id`. Its tabs do not keep separate navigation stacks: switching tabs or events replaces the page, and leaving the event returns to the organization level |
| Back navigation | Standard stack per tab (stateful shell keeps each tab's stack) for the top-level shells; not for the organization event shell (above) |
| Blocking screens | Update required, app unavailable, maintenance, configuration error |

**Blocking screens in Phase 1 step 4** (basic Material, not the components of this design system; [mobile_architecture.md §11.1](mobile_architecture.md#111-blocking-states-phase-1-step-4)):

- **App unavailable** ("This app is not available"): the server message, or a neutral default text.
- **Update required:** neutral instructions to update the app through the device's app store. A store URL is shown as selectable text only when it is a valid `https` URL; otherwise no link is shown.
- **Maintenance:** the server message, or a neutral default text.
- None of them has an action yet: no update button (opening a store link is deferred) and no maintenance retry (it needs the bootstrap repository, step 6). Server text is shown as plain text.
- The configuration error screen is separate: it is shown at startup, before the app's navigation exists, when the bundled configuration is invalid or does not match the build variant.

## 5. Dashboard structure

Dashboards are composed of **sections** provided by dashboard workflows (see [extension_architecture.md](extension_architecture.md#6-dashboard-composition-example-of-parameters-not-code)). Each section is a self-contained component with its own loading, empty and error state, so one failing section does not break the dashboard.

- Event mode dashboard: hero (event name, dates, venue, cover), countdown or live indicator, next sessions, announcements, quick links, my registration.
- Organization mode dashboard: organization header, announcements, upcoming events, my events, membership status, CME summary.

Exact sections and visual hierarchy are to be designed (section 7).

## 6. Component inventory (to be designed and built)

| Group | Components |
|-------|-----------|
| Foundations | BrandLogo, AppText styles, Icon set mapping, Spacing helpers |
| Actions | PrimaryButton, SecondaryButton, TextButton, IconButton, FAB (if needed) |
| Inputs | TextField, OTP input, Select, MultiSelect, Checkbox, Radio group, Date input, File picker field, Search field |
| Containers | Card, ListTile variants, Section header, Bottom sheet, Dialog |
| Navigation | Tab bar, Drawer, App bar (with logo variant), Segmented control |
| Content | Avatar, Badge/Chip, Tag, Countdown, Date-time range display (time-zone aware), QR code display, Empty illustration slot |
| Feedback | Loading skeletons, Inline error, Full-page error, Empty state, Snackbar/toast, Offline banner, Progress indicator |
| Domain composites (owned by features) | Session card, Speaker card, Event card, Registration status card, Certificate card, Post card |

### 6.1 State views

Every data-driven screen and section must define:

| State | Requirement |
|-------|-------------|
| Loading | Skeletons matching the final layout for lists and cards; spinner only for short actions |
| Empty | Explains why it is empty and the next action, if any |
| Error | User-safe message from error code mapping; retry where meaningful |
| Offline | Shows cached data with an offline banner, or an offline-specific error when nothing is cached |
| Partial | Section-level errors don't fail the whole screen |
| Unauthorized/unavailable | Feature not available, sign-in required, or access restricted, with appropriate action |

## 7. Design process before implementation

1. **Inventory and flows.** UX maps the flows in [user_roles_and_flows.md](user_roles_and_flows.md) into screen lists for both modes, marking shared screens.
2. **Low-fidelity wireframes.** For all MVP screens, including every state in 6.1. Review with product for requirement gaps.
3. **Design tokens and components in a design tool**, built on the token model in section 2, with brand variables.
4. **Multi-brand validation.** Render key screens with at least three contrasting test brands (light/dark primary, long app names, long localized strings, a display font with large x-height). Fix layouts that only work for one brand.
5. **Accessibility review.** Contrast, touch targets, focus order, screen reader labels, text scaling to 200%.
6. **High-fidelity designs and prototype** for core flows (onboarding, sign-in, registration, agenda, certificates).
7. **Design sign-off** by product and engineering. Only then are screens implemented. Components may be implemented earlier from approved tokens.
8. **Design QA** in Phase 3+: golden tests per brand and manual review on devices.

Deliverables required before screen implementation: approved wireframes, component specifications, token mapping, accessibility annotations, content guidelines (tone, truncation rules).

## 8. Accessibility requirements

| Area | Requirement |
|------|-------------|
| Contrast | Text ≥ 4.5:1 (large text ≥ 3:1); UI components ≥ 3:1. Enforced in config validation for brand pairs and in golden tests |
| Touch targets | ≥ 48×48 dp (Android) / 44×44 pt (iOS) |
| Text scaling | Layouts work up to 200% system text size without clipped critical content |
| Screen readers | Semantic labels on icons and images; logical reading order; announced state changes (errors, loading complete) |
| Motion | Respect reduced-motion settings |
| Color independence | Status not conveyed by color alone |
| Forms | Labels always visible; errors associated with fields |
| Time | Session times show event time zone clearly; option for device time zone (Q-42) |

## 9. Responsive mobile layouts

- Target phones first, portrait. Support small phones (≈ 320 dp width) to large phones.
- Tablets: layouts must not break; tablet-optimized layouts are out of scope unless confirmed (Q-43). iOS builds should declare device family per that decision.
- Landscape: allowed but not optimized (decision Q-43).
- Use breakpoints from the design system, not device checks in features.

## 10. Content and localization

- All user-facing strings in localization files; no hard-coded strings in widgets.
- Client-provided labels (navigation) come from config `localizedString`.
- RTL readiness (directional padding, mirrored icons) depends on Q-16; building with directional APIs from the start costs little and is recommended.
