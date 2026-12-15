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

Not yet included (Step 3B): cross-field and mixed mock/API rules, defaults,
environment resolution, the runtime config, entrypoint selection.
