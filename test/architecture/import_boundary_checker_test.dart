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
