import 'import_boundaries.dart';

/// Files that make up the mock side of the app (ADR-041). Mock data source
/// files live in feature folders but belong to the mock side.
const List<String> _mockSide = [
  'lib/mock/**',
  'lib/main_mock.dart',
  '**/*_mock_datasource.dart',
];

/// The import-boundary rules of this project.
///
/// Sources: ADR-041 (production/mock separation), mobile_architecture.md
/// §4.3 (presentation must not reach data sources, Dio or mocks) and §17
/// (no `clientId` checks in shared code). The workflow-registrant rule is
/// deferred until the workflow registry exists (ADR-029).
final List<BoundaryRule> projectRules = [
  ReachabilityRule(
    id: 'production-excludes-mock',
    description:
        'The production entrypoint must not reach mock code, directly or '
        'transitively (ADR-041).',
    entry: 'lib/main.dart',
    forbidden: _mockSide,
  ),
  ImportRule(
    id: 'mock-imports-only-from-mock-side',
    description:
        'Only lib/mock/**, lib/main_mock.dart and *_mock_datasource.dart '
        'files may reference mock code (ADR-041).',
    from: const ['lib/**'],
    except: _mockSide,
    forbidden: _mockSide,
  ),
  ImportRule(
    id: 'presentation-no-data-access',
    description:
        'Presentation code must not use Dio, data sources or mock code '
        '(mobile_architecture.md §4.3).',
    from: const ['lib/features/*/presentation/**'],
    forbidden: const [
      'package:dio/**',
      'lib/mock/**',
      'lib/features/*/data/datasources/**',
    ],
  ),
  IdentifierRule(
    id: 'no-client-id-checks',
    description:
        'Shared code must not branch on the client application '
        '(mobile_architecture.md §17); use configuration or workflows.',
    identifiers: const {'clientId'},
    scope: const ['lib/**'],
    except: const ['lib/core/config/**', 'lib/core/logging/**'],
  ),
];
