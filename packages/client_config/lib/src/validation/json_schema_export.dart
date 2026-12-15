import 'dart:convert';

import 'package:client_config/src/validation/schema_node.dart';
import 'package:client_config/src/validation/schema_v1.dart';

/// Draft 2020-12 meta-schema URI.
const String jsonSchemaDialect = 'https://json-schema.org/draft/2020-12/schema';

/// The JSON Schema of `client.json` (schema 1.0), generated from
/// [SchemaV1.document].
Map<String, Object?> clientConfigJsonSchema() => {
  r'$schema': jsonSchemaDialect,
  'title':
      'Client configuration (client.json), schema version '
      '${SchemaV1.version}',
  r'$comment':
      'Generated from packages/client_config (SchemaV1); do not edit by '
      'hand. Regenerate with `dart run tool/generate_json_schema.dart` in '
      'packages/client_config. Structural rules only: cross-field rules '
      '(for example mode-dependent fields and mixed mock/API rules) and '
      'content rules (secrets, http:// URLs) are enforced by the Dart '
      'validator. Formats are enforced with patterns; "format" is an '
      'annotation.',
  ...toJsonSchema(SchemaV1.document),
};

/// [clientConfigJsonSchema] as committed: two-space indentation and a
/// trailing newline.
String encodeClientConfigJsonSchema() =>
    '${const JsonEncoder.withIndent('  ').convert(clientConfigJsonSchema())}\n';
