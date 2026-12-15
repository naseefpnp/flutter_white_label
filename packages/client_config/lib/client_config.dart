/// Client configuration for the white-label platform (ADR-033).
///
/// Pure Dart: shared by the Flutter app and the build CLI. Parses and
/// validates `client.json` (schema 1.0) and reports every issue with its
/// JSON path.
library;

export 'src/keys.dart';
export 'src/models/branding.dart';
export 'src/models/build.dart';
export 'src/models/client.dart';
export 'src/models/client_config.dart';
export 'src/models/environment.dart';
export 'src/models/features.dart';
export 'src/models/navigation.dart';
export 'src/models/runtime.dart';
export 'src/parse.dart';
export 'src/validation/issue.dart';
export 'src/validation/json_schema_export.dart'
    show
        clientConfigJsonSchema,
        encodeClientConfigJsonSchema,
        jsonSchemaDialect;
export 'src/validation/structural_validator.dart'
    show supportedSchemaVersions, validateClientConfigStructure;
