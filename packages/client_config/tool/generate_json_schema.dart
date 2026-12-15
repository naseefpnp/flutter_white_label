// Writes the JSON Schema generated from SchemaV1 to
// schemas/client-config/1.0.json.
//
// Usage (from packages/client_config): dart run tool/generate_json_schema.dart
//
// A test fails when the committed schema differs from the generator output.
import 'dart:io';

import 'package:client_config/client_config.dart';

void main() {
  final target = File('../../schemas/client-config/1.0.json');
  if (!target.parent.existsSync()) {
    stderr.writeln(
      'Run from packages/client_config: ${target.parent.path} not found.',
    );
    exitCode = 2;
    return;
  }
  target.writeAsStringSync(encodeClientConfigJsonSchema());
  stdout.writeln('Wrote ${target.path}');
}
