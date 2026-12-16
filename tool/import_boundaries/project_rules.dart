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
/// (no `clientId` checks in shared code), and Phase 1 step 5 decision E-5
/// (secure storage confined to core/storage; no real credentials, storage
/// or network on the mock side). The workflow-registrant rule is deferred
/// until the workflow registry exists (ADR-029).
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
  ImportRule(
    id: 'secure-storage-confined',
    description:
        'Only lib/core/storage/** may import flutter_secure_storage; the '
        'rest of the app uses the SecureKeyValueStore abstraction (ADR-026).',
    from: const ['lib/**'],
    except: const ['lib/core/storage/**'],
    forbidden: const ['package:flutter_secure_storage/**'],
  ),
  ImportRule(
    id: 'mock-no-real-credentials',
    description:
        'The mock side must not reach real credentials, secure storage or '
        'the network: no Dio, core/network (apart from the shared '
        'data_source_exception.dart), core/storage, secure token store or '
        'remote token refresher (ADR-041, Phase 1 step 5 E-5).',
    from: _mockSide,
    forbidden: const [
      'package:dio/**',
      'package:flutter_secure_storage/**',
      'lib/core/network/**',
      'lib/core/storage/**',
      'lib/core/auth_session/secure_token_store.dart',
      'lib/core/auth_session/remote_token_refresher.dart',
    ],
    allowed: const ['lib/core/network/data_source_exception.dart'],
  ),
  ImportRule(
    id: 'mock-datasource-no-credentials',
    description:
        'Mock data sources see the session only through SessionReader: no '
        'tokens, token store, session controller, refresh or executor '
        '(Phase 1 step 5).',
    from: const ['**/*_mock_datasource.dart'],
    forbidden: const ['lib/core/auth_session/**'],
    allowed: const [
      'lib/core/auth_session/session_reader.dart',
      'lib/core/auth_session/session_state.dart',
    ],
  ),
  ImportRule(
    id: 'features-no-session-internals',
    description:
        'Features use the session only through SessionReader (read-only '
        'state) and AuthenticatedExecutor; tokens (AuthTokens), the session '
        'controller, token stores, refresh and token source stay internal '
        '(Phase 1 step 5, P-6).',
    from: const ['lib/features/**'],
    forbidden: const ['lib/core/auth_session/**'],
    allowed: const [
      'lib/core/auth_session/session_reader.dart',
      'lib/core/auth_session/session_state.dart',
      'lib/core/auth_session/authenticated_executor.dart',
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
