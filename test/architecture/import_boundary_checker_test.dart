// Self-tests for the import-boundary checker, run against throwaway
// projects created in a temporary directory.
import 'dart:convert';
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/import_boundaries/import_boundaries.dart';
import '../../tool/import_boundaries/project_rules.dart';

/// Writes a minimal package named `app` with [files] (project-relative
/// path -> content) and returns its root.
String createProject(
  Map<String, String> files, {
  List<String> packages = const ['app', 'dio', 'flutter'],
  bool withPackageConfig = true,
}) {
  final root = Directory.systemTemp.createTempSync('import_boundaries_');
  addTearDown(() => root.deleteSync(recursive: true));
  void write(String path, String content) {
    File('${root.path}/$path')
      ..createSync(recursive: true)
      ..writeAsStringSync(content);
  }

  write('pubspec.yaml', 'name: app\n');
  if (withPackageConfig) {
    write(
      '.dart_tool/package_config.json',
      jsonEncode({
        'configVersion': 2,
        'packages': [
          for (final name in packages)
            {'name': name, 'rootUri': '../$name', 'packageUri': 'lib/'},
        ],
      }),
    );
  }
  files.forEach(write);
  return root.path;
}

final ReachabilityRule productionRule = ReachabilityRule(
  id: 'production-excludes-mock',
  description: 'No mock code.',
  entry: 'lib/main.dart',
  forbidden: const ['lib/mock/**', '**/*_mock_datasource.dart'],
);

CheckResult runCheck(String root, [List<BoundaryRule>? rules]) =>
    ImportBoundaryChecker(
      projectRoot: root,
      rules: rules ?? [productionRule],
    ).check();

List<String> ruleIds(CheckResult result) =>
    result.violations.map((violation) => violation.ruleId).toList();

void main() {
  group('PathPattern', () {
    test('single star stays within one segment', () {
      final pattern = PathPattern('lib/features/*/presentation/**');
      expect(pattern.matches('lib/features/a/presentation/x.dart'), isTrue);
      expect(pattern.matches('lib/features/a/b/presentation/x.dart'), isFalse);
    });

    test('double star with slash matches zero or more directories', () {
      final pattern = PathPattern('**/*_mock_datasource.dart');
      expect(pattern.matches('a_mock_datasource.dart'), isTrue);
      expect(pattern.matches('lib/f/data/a_mock_datasource.dart'), isTrue);
      expect(pattern.matches('lib/f/data/a_remote_datasource.dart'), isFalse);
    });

    test('matches external URIs and escapes regex characters', () {
      expect(
        PathPattern('package:dio/**').matches('package:dio/dio.dart'),
        isTrue,
      );
      expect(PathPattern('lib/a.dart').matches('lib/aXdart'), isFalse);
    });
  });

  group('reachability', () {
    test('clean project has no violations', () {
      final root = createProject({
        'lib/main.dart': "import 'package:app/a.dart';\nvoid main() {}\n",
        'lib/a.dart': "import 'dart:async';\nimport 'package:dio/dio.dart';\n",
        'lib/mock/mock_backend.dart': '',
      });
      final result = runCheck(root);
      expect(result.isClean, isTrue, reason: result.format());
    });

    test('detects a transitive import and reports the chain', () {
      final root = createProject({
        'lib/main.dart': "import 'a.dart';\n",
        'lib/a.dart': "import 'package:app/b.dart';\n",
        'lib/b.dart': "import 'mock/mock_backend.dart';\n",
        'lib/mock/mock_backend.dart': '',
      });
      final result = runCheck(root);
      expect(ruleIds(result), ['production-excludes-mock']);
      expect(
        result.violations.single.message,
        contains(
          'lib/main.dart -> lib/a.dart -> lib/b.dart -> '
          'lib/mock/mock_backend.dart',
        ),
      );
    });

    test('follows exports', () {
      final root = createProject({
        'lib/main.dart': "import 'barrel.dart';\n",
        'lib/barrel.dart': "export 'f/x_mock_datasource.dart';\n",
        'lib/f/x_mock_datasource.dart': '',
      });
      expect(ruleIds(runCheck(root)), ['production-excludes-mock']);
    });

    test('follows every URI of a conditional import', () {
      final root = createProject({
        'lib/main.dart':
            "import 'stub.dart' if (dart.library.io) 'mock/io_mock.dart';\n",
        'lib/stub.dart': '',
        'lib/mock/io_mock.dart': '',
      });
      final result = runCheck(root);
      expect(ruleIds(result), ['production-excludes-mock']);
      expect(
        result.violations.single.message,
        contains('lib/mock/io_mock.dart'),
      );
    });

    test('follows conditional exports', () {
      final root = createProject({
        'lib/main.dart': "export 'stub.dart' if (dart.library.js_interop) 'mock/web.dart';\n",
        'lib/stub.dart': '',
        'lib/mock/web.dart': '',
      });
      expect(ruleIds(runCheck(root)), ['production-excludes-mock']);
    });

    test('includes part files in the closure', () {
      final root = createProject({
        'lib/main.dart': "part 'mock/generated_part.dart';\n",
        'lib/mock/generated_part.dart': "part of '../main.dart';\n",
      });
      expect(ruleIds(runCheck(root)), ['production-excludes-mock']);
    });

    test('handles import cycles', () {
      final root = createProject({
        'lib/main.dart': "import 'a.dart';\n",
        'lib/a.dart': "import 'b.dart';\n",
        'lib/b.dart': "import 'a.dart';\nimport 'main.dart';\n",
      });
      expect(runCheck(root).isClean, isTrue);
    });

    test('follows relative imports outside lib/', () {
      final root = createProject({
        'lib/main.dart': "import '../shared/helper.dart';\n",
        'shared/helper.dart': "import '../lib/mock/m.dart';\n",
        'lib/mock/m.dart': '',
      });
      expect(ruleIds(runCheck(root)), ['production-excludes-mock']);
    });

    test('reports a missing entrypoint', () {
      final root = createProject({'lib/other.dart': ''});
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.missingEntry]);
    });
  });

  group('fails safely', () {
    test('on a missing relative import', () {
      final root = createProject({'lib/main.dart': "import 'missing.dart';\n"});
      final result = runCheck(root);
      expect(ruleIds(result), [CheckerDiagnostics.unresolvedUri]);
      expect(result.violations.single.line, 1);
    });

    test('on a missing own-package import', () {
      final root = createProject({
        'lib/main.dart': "import 'package:app/missing.dart';\n",
      });
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.unresolvedUri]);
    });

    test('on a missing conditional import target', () {
      final root = createProject({
        'lib/main.dart':
            "import 'stub.dart' if (dart.library.io) 'missing_io.dart';\n",
        'lib/stub.dart': '',
      });
      final result = runCheck(root);
      expect(ruleIds(result), [CheckerDiagnostics.unresolvedUri]);
      expect(result.violations.single.message, contains('conditional'));
    });

    test('on a missing part file', () {
      final root = createProject({'lib/main.dart': "part 'main.g.dart';\n"});
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.unresolvedUri]);
    });

    test('on an unknown package', () {
      final root = createProject({
        'lib/main.dart': "import 'package:unknown/x.dart';\n",
      });
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.unresolvedUri]);
    });

    test('on a URI escaping the project root', () {
      final root = createProject({
        'lib/main.dart': "import '../../outside.dart';\n",
      });
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.unresolvedUri]);
    });

    test('on an unsupported scheme', () {
      final root = createProject({
        'lib/main.dart': "import 'file:///tmp/x.dart';\n",
      });
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.unresolvedUri]);
    });

    test('in files not reachable from the entrypoint', () {
      final root = createProject({
        'lib/main.dart': '',
        'lib/orphan.dart': "import 'gone.dart';\n",
      });
      final result = runCheck(root);
      expect(ruleIds(result), [CheckerDiagnostics.unresolvedUri]);
      expect(result.violations.single.path, 'lib/orphan.dart');
    });

    test('on a syntax error', () {
      final root = createProject({'lib/main.dart': 'import "a.dart"\nclass {'});
      expect(ruleIds(runCheck(root)), contains(CheckerDiagnostics.parseError));
    });

    test('without a package configuration', () {
      final root = createProject(
        {'lib/main.dart': ''},
        withPackageConfig: false,
      );
      expect(ruleIds(runCheck(root)), [CheckerDiagnostics.projectSetup]);
    });
  });

  group('path handling', () {
    test('rejects a URI whose case differs from the file system', () {
      // On a case-insensitive file system the compiler would load
      // lib/mock/backend.dart; the checker must not treat it as a different,
      // unmatched path.
      final root = createProject({
        'lib/main.dart': "import 'Mock/backend.dart';\n",
        'lib/mock/backend.dart': '',
      });
      final result = runCheck(root);
      expect(ruleIds(result), [CheckerDiagnostics.unresolvedUri]);
    });

    test('rejects symbolic links under lib/', () {
      final root = createProject({'lib/main.dart': '', 'shared/x.dart': ''});
      Link('$root/lib/linked.dart').createSync('$root/shared/x.dart');
      final result = runCheck(root);
      expect(ruleIds(result), [CheckerDiagnostics.projectSetup]);
      expect(result.violations.single.path, 'lib/linked.dart');
    }, skip: Platform.isWindows ? 'Symlinks need privileges on Windows' : null);

    test('accepts a project root with a trailing separator', () {
      final root = createProject({
        'lib/main.dart': "import 'mock/m.dart';\n",
        'lib/mock/m.dart': '',
      });
      final result = runCheck('$root${Platform.pathSeparator}');
      expect(ruleIds(result), ['production-excludes-mock']);
    });
  });

  group('import rules', () {
    final mockSideRule = ImportRule(
      id: 'mock-side',
      description: 'Mock only from mock side.',
      from: const ['lib/**'],
      except: const [
        'lib/mock/**',
        'lib/main_mock.dart',
        '**/*_mock_datasource.dart',
      ],
      forbidden: const [
        'lib/mock/**',
        'lib/main_mock.dart',
        '**/*_mock_datasource.dart',
      ],
    );

    test('mock side may reference mock code; others may not', () {
      final root = createProject({
        'lib/main_mock.dart': "import 'mock/backend.dart';\n",
        'lib/mock/backend.dart': '',
        'lib/mock/registrations/r.dart': "import 'package:app/features/s/data/datasources/s_mock_datasource.dart';\n",
        'lib/features/s/data/datasources/s_mock_datasource.dart':
            "import 'package:app/mock/backend.dart';\n",
        'lib/features/s/s_feature.dart':
            "import 'data/datasources/s_mock_datasource.dart';\n",
      });
      final result = runCheck(root, [mockSideRule]);
      expect(ruleIds(result), ['mock-side']);
      expect(result.violations.single.path, 'lib/features/s/s_feature.dart');
    });

    test('presentation may not use Dio or data sources', () {
      final root = createProject({
        'lib/features/s/presentation/screen.dart':
            "import 'package:dio/dio.dart';\n"
            "import '../data/datasources/s_datasource.dart';\n"
            "import '../domain/repositories/s_repository.dart';\n",
        'lib/features/s/data/datasources/s_datasource.dart': '',
        'lib/features/s/domain/repositories/s_repository.dart': '',
      });
      final rule = projectRules.whereType<ImportRule>().singleWhere(
        (rule) => rule.id == 'presentation-no-data-access',
      );
      final result = runCheck(root, [rule]);
      expect(ruleIds(result), [rule.id, rule.id]);
      expect(result.violations.map((violation) => violation.line), [1, 2]);
    });
  });

  group('secure storage and credential rules (step 5, E-5)', () {
    ImportRule rule(String id) =>
        projectRules.whereType<ImportRule>().singleWhere((r) => r.id == id);
    const packages = ['app', 'dio', 'flutter', 'flutter_secure_storage'];
    const plugin =
        "import 'package:flutter_secure_storage/flutter_secure_storage.dart';\n";

    test('only core/storage may import flutter_secure_storage', () {
      final confined = rule('secure-storage-confined');
      final root = createProject({
        'lib/core/storage/secure_key_value_store.dart': plugin,
        'lib/core/auth_session/secure_token_store.dart': plugin,
        'lib/features/s/data/s_repository.dart': plugin,
        'lib/main.dart': plugin,
      }, packages: packages);
      final result = runCheck(root, [confined]);
      expect(ruleIds(result), [confined.id, confined.id, confined.id]);
      expect(result.violations.map((v) => v.path), [
        'lib/core/auth_session/secure_token_store.dart',
        'lib/features/s/data/s_repository.dart',
        'lib/main.dart',
      ]);
    });

    test('the mock side may not reach real credentials or the network', () {
      final noCredentials = rule('mock-no-real-credentials');
      final root = createProject({
        'lib/mock/auth/store.dart':
            "import 'package:app/core/storage/secure_key_value_store.dart';\n"
            "import 'package:app/core/auth_session/secure_token_store.dart';\n"
            "import 'package:app/core/auth_session/remote_token_refresher.dart';\n"
            "import 'package:app/core/auth_session/token_store.dart';\n",
        'lib/main_mock.dart':
            "import 'package:dio/dio.dart';\n"
            "import 'core/network/api_client.dart';\n",
        'lib/features/s/data/datasources/s_mock_datasource.dart': plugin,
        'lib/core/storage/secure_key_value_store.dart': '',
        'lib/core/auth_session/secure_token_store.dart': '',
        'lib/core/auth_session/remote_token_refresher.dart': '',
        'lib/core/auth_session/token_store.dart': '',
        'lib/core/network/api_client.dart': "import 'package:dio/dio.dart';\n",
        'lib/features/s/data/datasources/s_remote_datasource.dart':
            "import 'package:app/core/network/api_client.dart';\n",
      }, packages: packages);
      final result = runCheck(root, [noCredentials]);
      expect(
        result.violations.map((v) => '${v.path}:${v.line}'),
        unorderedEquals([
          'lib/mock/auth/store.dart:1',
          'lib/mock/auth/store.dart:2',
          'lib/mock/auth/store.dart:3',
          'lib/main_mock.dart:1',
          'lib/main_mock.dart:2',
          'lib/features/s/data/datasources/s_mock_datasource.dart:1',
        ]),
      );
    });
  });

  group('mock-side session and credential rules (step 5, CP5)', () {
    ImportRule rule(String id) =>
        projectRules.whereType<ImportRule>().singleWhere((r) => r.id == id);
    const packages = ['app', 'dio', 'flutter', 'flutter_secure_storage'];
    final coreFiles = {
      for (final path in [
        'lib/core/network/data_source_exception.dart',
        'lib/core/network/api_client.dart',
        'lib/core/network/request_context.dart',
        'lib/core/network/interceptors/access_token_interceptor.dart',
        'lib/core/storage/secure_key_value_store.dart',
        'lib/core/auth_session/token_store.dart',
        'lib/core/auth_session/auth_tokens.dart',
        'lib/core/auth_session/stored_session.dart',
        'lib/core/auth_session/secure_token_store.dart',
        'lib/core/auth_session/remote_token_refresher.dart',
        'lib/core/auth_session/token_refresher.dart',
        'lib/core/auth_session/session_controller.dart',
        'lib/core/auth_session/session_reader.dart',
        'lib/core/auth_session/session_state.dart',
      ])
        path: '',
    };
    String imports(List<String> files) =>
        files.map((f) => "import 'package:app/$f';\n").join();

    test('mock auth may implement TokenStore, never the secure store', () {
      final root = createProject({
        ...coreFiles,
        'lib/mock/auth/mock_token_store.dart': imports([
          'core/auth_session/token_store.dart',
          'core/auth_session/stored_session.dart',
          'core/auth_session/auth_tokens.dart',
          'core/auth_session/token_refresher.dart',
          'core/auth_session/secure_token_store.dart',
          'core/storage/secure_key_value_store.dart',
        ]),
      }, packages: packages);
      final result = runCheck(root, [rule('mock-no-real-credentials')]);
      expect(result.violations.map((v) => v.line), [5, 6]);
    });

    test('mock code may use the shared exceptions, not the network', () {
      final root = createProject({
        ...coreFiles,
        'lib/mock/engine/errors.dart': imports([
          'core/network/data_source_exception.dart',
          'core/network/api_client.dart',
          'core/network/request_context.dart',
          'core/network/interceptors/access_token_interceptor.dart',
        ]),
        'lib/features/s/data/datasources/s_mock_datasource.dart': imports([
          'core/network/data_source_exception.dart',
        ]),
      }, packages: packages);
      final result = runCheck(root, [rule('mock-no-real-credentials')]);
      expect(result.violations.map((v) => '${v.path}:${v.line}'), [
        'lib/mock/engine/errors.dart:2',
        'lib/mock/engine/errors.dart:3',
        'lib/mock/engine/errors.dart:4',
      ]);
    });

    test('mock data sources get SessionReader, never credentials', () {
      final noCredentials = rule('mock-datasource-no-credentials');
      final root = createProject({
        ...coreFiles,
        'lib/features/s/data/datasources/s_mock_datasource.dart': imports([
          'core/auth_session/session_reader.dart',
          'core/auth_session/session_state.dart',
          'core/auth_session/token_store.dart',
          'core/auth_session/auth_tokens.dart',
          'core/auth_session/session_controller.dart',
        ]),
        // Mock auth (not a data source) is not limited by this rule.
        'lib/mock/auth/mock_token_store.dart': imports([
          'core/auth_session/token_store.dart',
        ]),
      }, packages: packages);
      final result = runCheck(root, [noCredentials]);
      expect(ruleIds(result), [
        noCredentials.id,
        noCredentials.id,
        noCredentials.id,
      ]);
      expect(result.violations.map((v) => v.line), [3, 4, 5]);
    });

    test('allowed targets narrow forbidden ones only', () {
      final narrow = ImportRule(
        id: 'narrow',
        description: 'Narrow.',
        from: const ['lib/a/**'],
        forbidden: const ['lib/b/**'],
        allowed: const ['lib/b/shared.dart'],
      );
      final root = createProject({
        'lib/a/x.dart':
            "import '../b/shared.dart';\n"
            "import '../b/private.dart';\n",
        'lib/b/shared.dart': '',
        'lib/b/private.dart': '',
      });
      final result = runCheck(root, [narrow]);
      expect(result.violations.map((v) => v.line), [2]);
    });
  });

  group('features and session internals (step 5, P-6)', () {
    final featuresRule = projectRules.whereType<ImportRule>().singleWhere(
      (r) => r.id == 'features-no-session-internals',
    );
    const sessionFiles = [
      'session_reader.dart',
      'session_state.dart',
      'authenticated_executor.dart',
      'auth_tokens.dart',
      'session_controller.dart',
      'token_store.dart',
      'secure_token_store.dart',
      'session_refresh_coordinator.dart',
      'stored_session.dart',
      'token_refresher.dart',
      'remote_token_refresher.dart',
      'session_access_token_source.dart',
    ];

    test('features may use SessionReader, SessionState and the executor '
        'only', () {
      final root = createProject({
        for (final f in sessionFiles) 'lib/core/auth_session/$f': '',
        'lib/features/s/data/s_repository.dart': [
          for (final f in sessionFiles)
            "import 'package:app/core/auth_session/$f';\n",
        ].join(),
      });
      final result = runCheck(root, [featuresRule]);
      expect(result.violations.map((v) => v.line), [
        for (var line = 4; line <= sessionFiles.length; line++) line,
      ]);
      expect(
        result.violations.map((v) => v.message.split(': ').last),
        [for (final f in sessionFiles.skip(3)) 'lib/core/auth_session/$f'],
      );
    });

    test('the allowlist is exactly the three public session files', () {
      expect(featuresRule.allowed.map((p) => p.pattern), [
        'lib/core/auth_session/session_reader.dart',
        'lib/core/auth_session/session_state.dart',
        'lib/core/auth_session/authenticated_executor.dart',
      ]);
    });

    test('a feature importing auth_tokens.dart is rejected', () {
      final root = createProject({
        'lib/core/auth_session/auth_tokens.dart': '',
        'lib/features/authentication/data/models/auth_session.dart':
            "import 'package:app/core/auth_session/auth_tokens.dart';\n",
        'lib/features/s/presentation/screen.dart':
            "import '../../../core/auth_session/auth_tokens.dart';\n",
      });
      final result = runCheck(root, [featuresRule]);
      expect(result.violations.map((v) => '${v.path}:${v.line}'), [
        'lib/features/authentication/data/models/auth_session.dart:1',
        'lib/features/s/presentation/screen.dart:1',
      ]);
      expect(
        result.violations.map((v) => v.message),
        everyElement(endsWith('lib/core/auth_session/auth_tokens.dart')),
      );
    });

    test('presentation is covered too; app/di and the session and network '
        'infrastructure are not affected', () {
      final root = createProject({
        for (final f in sessionFiles) 'lib/core/auth_session/$f': '',
        'lib/core/network/api_client.dart': '',
        'lib/features/s/presentation/screen.dart':
            "import 'package:app/core/auth_session/session_reader.dart';\n"
            "import 'package:app/core/auth_session/session_controller.dart';\n",
        'lib/app/di/session_services.dart':
            "import 'package:app/core/auth_session/session_controller.dart';\n"
            "import 'package:app/core/auth_session/token_store.dart';\n"
            "import 'package:app/core/auth_session/auth_tokens.dart';\n",
        'lib/app/di/network_services.dart':
            "import 'package:app/core/auth_session/secure_token_store.dart';\n"
            "import 'package:app/core/auth_session/remote_token_refresher.dart';\n",
        'lib/app/bootstrap/bootstrap.dart':
            "import 'package:app/core/auth_session/session_controller.dart';\n",
        'lib/core/auth_session/secure_token_store.dart':
            "import 'auth_tokens.dart';\n",
        'lib/core/auth_session/remote_token_refresher.dart':
            "import 'auth_tokens.dart';\n"
            "import 'package:app/core/network/api_client.dart';\n",
      });
      final result = runCheck(root, [featuresRule]);
      expect(result.violations.map((v) => '${v.path}:${v.line}'), [
        'lib/features/s/presentation/screen.dart:2',
      ]);
    });
  });

  group('identifier rule', () {
    final rule = projectRules.whereType<IdentifierRule>().single;

    test('flags clientId in shared code, not in comments or strings', () {
      final root = createProject({
        'lib/features/s/x.dart':
            '// clientId in a comment\n'
            "const label = 'clientId';\n"
            "bool check(String clientId) => clientId == 'acme';\n",
      });
      final result = runCheck(root, [rule]);
      expect(ruleIds(result), [rule.id, rule.id]);
      expect(result.violations.map((violation) => violation.line), [3, 3]);
    });

    test('allows clientId in core/config and core/logging', () {
      final root = createProject({
        'lib/core/config/c.dart': 'const clientId = 1;\n',
        'lib/core/logging/l.dart': 'const clientId = 1;\n',
      });
      expect(runCheck(root, [rule]).isClean, isTrue);
    });
  });

  test('project rules cover the production entrypoint', () {
    final rule = projectRules.whereType<ReachabilityRule>().single;
    expect(rule.entry, 'lib/main.dart');
    for (final path in [
      'lib/mock/x.dart',
      'lib/main_mock.dart',
      'lib/features/a/data/datasources/a_mock_datasource.dart',
    ]) {
      expect(
        PathPattern.anyMatches(rule.forbidden, path),
        isTrue,
        reason: path,
      );
    }
  });
}
