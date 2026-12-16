# Changelog

## 0.1.0 (unreleased)

Phase 1 Step 3A.

- Pure-Dart package in the pub workspace (ADR-010, ADR-033).
- Freezed models for `client.json` schema 1.0, including `build.demo`
  (ADR-039).
- Central keys: the 14 API module keys (`ApiModule`), feature keys,
  environment names, navigation destinations and the interim workflow ID
  table.
- Structural validation that collects every issue with its JSON path:
  types, required and unknown properties (errors everywhere), enums,
  patterns, lengths, ranges and array rules; `schemaVersion` gate.
- Duplicate object keys rejected at every nesting level (`duplicate-key`)
  before the document is interpreted; no first or last value is selected.
- Integers follow JSON Schema Draft 2020-12: integral numbers such as
  `12.0` are accepted and read as `int`; `12.5` is rejected.
- Dart-only content rules: forbidden key names, `http://` URLs, credential
  heuristic (warning), recommended store identifier rule (warning).
- `parseClientConfig` / `parseClientConfigJson` returning
  `ConfigParseSuccess` or `ConfigParseFailure`; never throw on bad input.
- JSON Schema (Draft 2020-12) generated from the same structural
  description and committed as `schemas/client-config/1.0.json`.

Phase 1 Step 3B:

- Three layers: `ClientConfig` (as provided), `ValidatedClientConfig` (only
  obtainable through validation) and `RuntimeConfig` (resolved).
  `parseClientConfig` / `parseClientConfigJson` now return
  `ConfigParseResult<ValidatedClientConfig>`; `ValidatedClientConfig.validate`
  validates typed configurations with the same rules.
- Cross-field rules: client mode fields, launcher icon, demo identity,
  contrast (WCAG), typography, localization, realm labels, feature modes,
  navigation (item counts, duplicates, disabled features, tab label length,
  event shell) and workflows (mode, registration slot).
- Environment and mixed mock/API rules (ADR-042) for every declared
  environment: production always API without overrides, demo always mock
  without overrides, identity group, mock identity ⇒ all mock, files,
  soft-group warnings, base URL required/unused.
- Central defaults (`Defaults`) and `resolveRuntimeConfig`: deterministic,
  selected environment only, validated before it is returned.
- `parseRuntimeConfig`, `validateRuntimeConfig`, `encodeRuntimeConfig`.
- `resolveBuildTarget`: variant from effective module modes, entrypoint
  from variant, app identity from variant (demo identity for every
  mock-variant build), version and splash color.
- Deeply immutable models: decoded input is copied into unmodifiable
  collections before the models are built, and typed models passed to
  `ValidatedClientConfig.validate` / `validateRuntimeConfig` are rebuilt
  from such a copy, so nothing (including nested workflow `params`) can be
  changed after validation.
- Canonical `encodeRuntimeConfig` output driven by the runtime structural
  description: API module maps in `ApiModule` order, locale maps and
  workflow `params` (recursively) with sorted keys, arrays in order.
- Clearer `type` message for maps that are not typed
  `Map<String, Object?>`.
- Deferred: `membership` in event mode (Q-06), profile reachability
  (ADR-029); startup variant agreement, loading runtime JSON as text, base
  URL joining and BOM handling (configuration spec §5.3).
