# Client configuration schema changelog

Each schema version has a JSON Schema file in this directory. The files are
generated from `packages/client_config` (`SchemaV1`) and must not be edited
by hand; regenerate with `dart run tool/generate_json_schema.dart` inside
`packages/client_config`. A package test fails when a committed file differs
from the generator output.

The JSON Schema covers structural rules only. Cross-field rules (for example
mode-dependent fields, feature/navigation consistency and mixed mock/API
rules) and content rules (secret-like key names, `http://` values, credential
heuristics) are enforced by the Dart validator, which is authoritative. Duplicate object
keys are rejected by the Dart parser, which reads the source text; a JSON
Schema validator sees only decoded data, where duplicates are already lost. See
[configuration_specification.md](../../docs/configuration_specification.md).

## 1.0 (unreleased)

Initial schema (Draft 2020-12):

- Root: `schemaVersion` (`"1.0"`), `client`, `build`, `runtime`; optional
  `$schema` editor hint.
- Unknown properties are rejected in every object.
- `build.demo` for demo-build identity (ADR-039).
- `runtime.environments.<env>.dataSourceOverrides` keys are the 14 API
  module keys.
- Formats (URLs, email, colors, ULIDs, locales, asset paths) are enforced
  with `pattern`; `format` is an annotation only.
