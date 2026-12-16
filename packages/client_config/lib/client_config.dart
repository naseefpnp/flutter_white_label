/// Client configuration for the white-label platform (ADR-033).
///
/// Pure Dart: shared by the Flutter app and the build CLI. Three layers:
///
/// - `ClientConfig`: the user-provided `client.json` (schema 1.0).
/// - `ValidatedClientConfig`: a configuration that passed structural,
///   content and cross-field validation (`parseClientConfig`).
/// - `RuntimeConfig`: the resolved configuration of one environment
///   (`resolveRuntimeConfig`), bundled as `runtime_config.json`.
///
/// `resolveBuildTarget` calculates build values (variant, entrypoint, app
/// identity). Every function reports all issues with JSON paths and never
/// throws on invalid input.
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
export 'src/models/runtime_config.dart';
export 'src/parse.dart' show parseClientConfig;
export 'src/resolution/build_target.dart';
export 'src/resolution/defaults.dart' show Defaults;
export 'src/resolution/resolver.dart' show resolveRuntimeConfig;
export 'src/result.dart';
export 'src/runtime_config_io.dart';
export 'src/validated_client_config.dart';
export 'src/validation/contrast.dart' show contrastRatio;
export 'src/validation/data_source_rules.dart' show effectiveModes;
export 'src/validation/issue.dart';
export 'src/validation/json_schema_export.dart'
    show
        clientConfigJsonSchema,
        encodeClientConfigJsonSchema,
        jsonSchemaDialect;
export 'src/validation/structural_validator.dart'
    show supportedSchemaVersions, validateClientConfigStructure;
