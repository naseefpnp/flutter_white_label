import 'package:client_config/src/keys.dart';
import 'package:client_config/src/validation/schema_node.dart';
import 'package:client_config/src/validation/schema_v1.dart';

/// Structural description of the resolved runtime configuration
/// (`runtime_config.json`, schema 1.0).
///
/// Built from the `client.json` description ([SchemaV1]) wherever the shape
/// is the same, so the two cannot drift. Differences: only the selected
/// environment (`environment` plus `runtime.api`), no `build`, and every
/// defaulted value is required. Unknown properties are errors everywhere.
/// Validated in Dart only; no JSON Schema file is generated (R2).
abstract final class RuntimeSchemaV1 {
  static SchemaNode _at(List<String> path) {
    SchemaNode node = SchemaV1.document;
    for (final key in path) {
      node = (node as ObjectNode).properties[key]!;
    }
    return node;
  }

  static ObjectNode _object(List<String> path) => _at(path) as ObjectNode;

  /// Same properties as [source], all required (resolved defaults).
  static ObjectNode _allRequired(ObjectNode source) =>
      ObjectNode(source.properties, required: source.properties.keys.toSet());

  static final ObjectNode _environment = _object([
    'runtime',
    'environments',
    'production',
  ]);

  static final ObjectNode _typography = _object([
    'runtime',
    'branding',
    'typography',
  ]);

  static final ObjectNode _features = _object(['runtime', 'features']);

  static ObjectNode _feature(FeatureKey key) {
    final input = _features.properties[key.key]! as ObjectNode;
    final options = input.properties['options']! as ObjectNode;
    return options.properties.isEmpty
        ? const ObjectNode({'enabled': BooleanNode()}, required: {'enabled'})
        : ObjectNode(
            {'enabled': const BooleanNode(), 'options': _allRequired(options)},
            required: const {'enabled', 'options'},
          );
  }

  static final ObjectNode _workflows = _object(['runtime', 'workflows']);

  /// The root node of the resolved runtime configuration.
  static final ObjectNode document = ObjectNode(
    {
      'schemaVersion': _at(['schemaVersion']),
      'environment': StringNode(
        values: [for (final e in EnvironmentName.values) e.key],
      ),
      'client': _at(['client']),
      'runtime': ObjectNode(
        {
          'api': ObjectNode(
            {
              'dataSource': _environment.properties['dataSource']!,
              'baseUrl': _environment.properties['apiBaseUrl']!,
              'dataSourceOverrides':
                  _environment.properties['dataSourceOverrides']!,
            },
            required: const {'dataSource', 'dataSourceOverrides'},
          ),
          'branding': ObjectNode(
            {
              'colors': _at(['runtime', 'branding', 'colors']),
              'logo': _allRequired(
                _object(['runtime', 'branding', 'logo']),
              ),
              'typography': ObjectNode(
                {
                  'fontFamily': _typography.properties['fontFamily']!,
                  // Empty when the platform font is used.
                  'fonts': ArrayNode(
                    (_typography.properties['fonts']! as ArrayNode).items,
                  ),
                  'scale': _typography.properties['scale']!,
                },
                required: const {'fonts', 'scale'},
              ),
              'shape': _allRequired(
                _object(['runtime', 'branding', 'shape']),
              ),
            },
            required: const {'colors', 'logo', 'typography', 'shape'},
          ),
          'localization': _at(['runtime', 'localization']),
          'auth': ObjectNode(
            _object(['runtime', 'auth']).properties,
            required: const {'realms', 'allowAnonymousBrowsing'},
          ),
          'features': ObjectNode(
            {for (final key in FeatureKey.values) key.key: _feature(key)},
            required: {for (final key in FeatureKey.values) key.key},
          ),
          'navigation': _at(['runtime', 'navigation']),
          'workflows': ObjectNode(
            _workflows.properties,
            required: const {'dashboard', 'eventDetails', 'custom'},
          ),
          'links': _at(['runtime', 'links']),
        },
        required: const {
          'api',
          'branding',
          'localization',
          'auth',
          'features',
          'navigation',
          'workflows',
          'links',
        },
      ),
    },
    required: const {'schemaVersion', 'environment', 'client', 'runtime'},
  );
}
