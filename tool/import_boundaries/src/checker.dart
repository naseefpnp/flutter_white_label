import 'dart:convert';
import 'dart:io';

import 'path_pattern.dart';
import 'rules.dart';
import 'source_parser.dart';

/// Rule IDs for problems the checker reports regardless of the rule set.
/// Any of these makes the result unclean, so the checker fails safely
/// instead of skipping what it cannot analyze.
abstract final class CheckerDiagnostics {
  static const projectSetup = 'project-setup';
  static const missingEntry = 'missing-entry';
  static const unresolvedUri = 'unresolved-uri';
  static const parseError = 'parse-error';
}

/// One rule violation or checker diagnostic.
final class Violation {
  const Violation({
    required this.ruleId,
    required this.path,
    required this.message,
    this.line,
  });

  final String ruleId;

  /// Project-relative path of the offending file.
  final String path;

  /// 1-based line, when known.
  final int? line;

  final String message;

  @override
  String toString() {
    final location = line == null ? path : '$path:$line';
    return '$location [$ruleId] $message';
  }
}

/// The outcome of a check.
final class CheckResult {
  const CheckResult({required this.violations, required this.filesAnalyzed});

  final List<Violation> violations;
  final int filesAnalyzed;

  bool get isClean => violations.isEmpty;

  /// A multi-line report suitable for test failures and CLI output.
  String format() {
    if (isClean) {
      return 'Import boundaries: OK ($filesAnalyzed files analyzed).';
    }
    final buffer = StringBuffer(
      'Import boundaries: ${violations.length} violation(s) '
      'in $filesAnalyzed analyzed files.\n',
    );
    for (final violation in violations) {
      buffer.writeln('  $violation');
    }
    return buffer.toString();
  }
}

/// A resolved dependency edge.
final class _Edge {
  const _Edge({
    required this.target,
    required this.reference,
    required this.isProjectFile,
  });

  /// Project-relative path for project files; the URI for external targets.
  final String target;
  final DirectiveReference reference;
  final bool isProjectFile;
}

/// Checks import boundaries of a Dart package.
///
/// The checker builds the dependency graph syntactically from the files on
/// disk: imports, exports, every URI of conditional imports, and part files.
/// It is deliberately conservative: an unresolvable URI, an unknown package,
/// a missing file or a syntax error is reported as a violation rather than
/// ignored, because an edge it cannot follow could hide a forbidden path.
///
/// Scope: every `.dart` file under `lib/` is analyzed for all rules and for
/// resolvability; files outside `lib/` are analyzed when reached through an
/// edge. The checker uses only `dart:io` and the analyzer parser, so the
/// build CLI can reuse it unchanged (ADR-046).
final class ImportBoundaryChecker {
  ImportBoundaryChecker({required String projectRoot, required this.rules})
    : projectRoot = _stripTrailingSeparators(projectRoot);

  /// Absolute or working-directory-relative path of the package root,
  /// without trailing separators.
  final String projectRoot;

  final List<BoundaryRule> rules;

  final Map<String, ParsedSource> _parsed = {};
  final Map<String, List<_Edge>> _edges = {};
  final List<Violation> _violations = [];

  /// Files discovered through edges and not yet parsed. Parsing is deferred
  /// to avoid deep recursion on long import chains.
  final Set<String> _queue = {};

  /// Directory listings used for exact-case path checks, keyed by
  /// project-relative directory ('' is the project root).
  final Map<String, Set<String>> _directoryEntries = {};
  late final String _packageName;
  late final Set<String> _knownPackages;
  late final Set<String> _watchedIdentifiers;

  /// Runs all rules and returns the result. A checker instance is single-use.
  CheckResult check() {
    if (!_loadProjectSetup()) {
      return CheckResult(violations: List.of(_violations), filesAnalyzed: 0);
    }
    _watchedIdentifiers = {
      for (final rule in rules.whereType<IdentifierRule>()) ...rule.identifiers,
    };

    final libFiles = _listLibFiles();
    for (final path in libFiles) {
      _analyze(path);
    }
    // Files outside lib/ reached through relative URIs.
    _drainQueue();

    for (final rule in rules) {
      switch (rule) {
        case ReachabilityRule():
          _checkReachability(rule);
        case ImportRule():
          _checkImports(rule, libFiles);
        case IdentifierRule():
          _checkIdentifiers(rule, libFiles);
      }
    }

    _violations.sort(_compareViolations);
    return CheckResult(
      violations: List.unmodifiable(_violations),
      filesAnalyzed: _parsed.length,
    );
  }

  // ---------------------------------------------------------------------
  // Project setup
  // ---------------------------------------------------------------------

  bool _loadProjectSetup() {
    final pubspec = File(_absolute('pubspec.yaml'));
    if (!pubspec.existsSync()) {
      _addSetupViolation('pubspec.yaml', 'pubspec.yaml not found.');
      return false;
    }
    final nameMatch = RegExp(
      r'^name:\s*([A-Za-z_][A-Za-z0-9_]*)\s*$',
      multiLine: true,
    ).firstMatch(pubspec.readAsStringSync());
    if (nameMatch == null) {
      _addSetupViolation('pubspec.yaml', 'Package name not found.');
      return false;
    }
    _packageName = nameMatch.group(1)!;

    const configPath = '.dart_tool/package_config.json';
    final config = File(_absolute(configPath));
    if (!config.existsSync()) {
      _addSetupViolation(
        configPath,
        'Package configuration not found. Run `flutter pub get` first; '
        'without it, package imports cannot be verified.',
      );
      return false;
    }
    try {
      final json =
          jsonDecode(config.readAsStringSync()) as Map<String, Object?>;
      final packages = json['packages']! as List<Object?>;
      _knownPackages = {
        for (final entry in packages)
          (entry! as Map<String, Object?>)['name']! as String,
      };
    } on Object catch (error) {
      _addSetupViolation(
        configPath,
        'Unreadable package configuration: $error',
      );
      return false;
    }
    return true;
  }

  void _addSetupViolation(String path, String message) {
    _violations.add(
      Violation(
        ruleId: CheckerDiagnostics.projectSetup,
        path: path,
        message: message,
      ),
    );
  }

  List<String> _listLibFiles() {
    final lib = Directory(_absolute('lib'));
    if (!lib.existsSync()) {
      return const [];
    }
    final files = <String>[];
    for (final entity in lib.listSync(recursive: true, followLinks: false)) {
      final path = _relative(entity.path);
      if (entity is Link) {
        // A linked file or directory would be skipped by the listing but
        // could still be compiled, so it is rejected rather than ignored.
        _addSetupViolation(
          path,
          'Symbolic links under lib/ are not supported.',
        );
      } else if (entity is File && path.endsWith('.dart')) {
        files.add(path);
      }
    }
    return files..sort();
  }

  // ---------------------------------------------------------------------
  // Graph construction
  // ---------------------------------------------------------------------

  /// Parses [path] (once) and resolves its edges. Returns false when the
  /// file does not exist.
  bool _analyze(String path) {
    if (_parsed.containsKey(path)) {
      return true;
    }
    final file = File(_absolute(path));
    if (!file.existsSync()) {
      return false;
    }
    final parsed = parseSource(
      path: path,
      content: file.readAsStringSync(),
      watchedIdentifiers: _watchedIdentifiers,
    );
    _parsed[path] = parsed;

    for (final issue in parsed.parseIssues) {
      _violations.add(
        Violation(
          ruleId: CheckerDiagnostics.parseError,
          path: path,
          line: issue.line,
          message: issue.message,
        ),
      );
    }

    final edges = <_Edge>[];
    for (final reference in parsed.directives) {
      final edge = _resolve(path, reference);
      if (edge != null) {
        edges.add(edge);
      }
    }
    _edges[path] = edges;
    return true;
  }

  /// Resolves one directive URI, or records an unresolved-URI violation and
  /// returns null.
  _Edge? _resolve(String fromPath, DirectiveReference reference) {
    final uri = reference.uri;
    String? failure;
    _Edge? edge;

    if (uri == null || uri.isEmpty) {
      failure = 'URI is not a plain string literal.';
    } else if (uri.startsWith('dart:')) {
      edge = _Edge(target: uri, reference: reference, isProjectFile: false);
    } else if (uri.startsWith('package:')) {
      final rest = uri.substring('package:'.length);
      final slash = rest.indexOf('/');
      if (slash <= 0 || slash == rest.length - 1) {
        failure = 'Malformed package URI.';
      } else {
        final package = rest.substring(0, slash);
        if (package == _packageName) {
          final path = _normalize('lib/${rest.substring(slash + 1)}');
          if (path == null || !path.startsWith('lib/')) {
            failure = 'Package URI escapes lib/.';
          } else if (_missingReason(path) case final reason?) {
            failure = reason;
          } else {
            _queueForAnalysis(path);
            edge = _Edge(
              target: path,
              reference: reference,
              isProjectFile: true,
            );
          }
        } else if (_knownPackages.contains(package)) {
          edge = _Edge(target: uri, reference: reference, isProjectFile: false);
        } else {
          failure = 'Unknown package "$package" (not in package_config.json).';
        }
      }
    } else if (RegExp('^[A-Za-z][A-Za-z0-9+.-]*:').hasMatch(uri)) {
      failure = 'Unsupported URI scheme.';
    } else {
      final directory = fromPath.contains('/')
          ? fromPath.substring(0, fromPath.lastIndexOf('/'))
          : '';
      final path = _normalize(directory.isEmpty ? uri : '$directory/$uri');
      if (path == null) {
        failure = 'Relative URI escapes the project root.';
      } else if (_missingReason(path) case final reason?) {
        failure = reason;
      } else {
        _queueForAnalysis(path);
        edge = _Edge(target: path, reference: reference, isProjectFile: true);
      }
    }

    if (failure != null) {
      final conditional = reference.isConditional ? 'conditional ' : '';
      _violations.add(
        Violation(
          ruleId: CheckerDiagnostics.unresolvedUri,
          path: fromPath,
          line: reference.line,
          message:
              'Cannot resolve $conditional${reference.kind.name} '
              '"${uri ?? '<non-literal>'}": $failure',
        ),
      );
    }
    return edge;
  }

  /// Queues a project file for parsing (it may be reached before or outside
  /// the lib/ listing).
  void _queueForAnalysis(String path) {
    if (!_parsed.containsKey(path)) {
      _queue.add(path);
    }
  }

  /// Why [path] cannot be used as a dependency target, or null if it is a
  /// file whose every path segment matches the file system exactly.
  ///
  /// Exact case matters: on a case-insensitive file system `Mock/x.dart`
  /// opens `mock/x.dart`, so the compiler would include the file while a
  /// pattern such as `lib/mock/**` would not match the differently-cased
  /// path. Such URIs are therefore rejected.
  String? _missingReason(String path) {
    if (!File(_absolute(path)).existsSync()) {
      return 'File not found: $path.';
    }
    var directory = '';
    for (final segment in path.split('/')) {
      final entries = _directoryEntries.putIfAbsent(
        directory,
        () => {
          for (final entity in Directory(
            directory.isEmpty ? projectRoot : _absolute(directory),
          ).listSync(followLinks: false))
            entity.path.substring(
              entity.path.lastIndexOf(Platform.pathSeparator) + 1,
            ),
        },
      );
      if (!entries.contains(segment)) {
        return 'Path case does not match the file system: $path '
            '(the compiler may still load it on a case-insensitive '
            'file system).';
      }
      directory = directory.isEmpty ? segment : '$directory/$segment';
    }
    return null;
  }

  void _drainQueue() {
    while (_queue.isNotEmpty) {
      final path = _queue.first;
      _queue.remove(path);
      _analyze(path);
    }
  }

  // ---------------------------------------------------------------------
  // Rules
  // ---------------------------------------------------------------------

  void _checkReachability(ReachabilityRule rule) {
    _drainQueue();
    if (!_analyze(rule.entry)) {
      _violations.add(
        Violation(
          ruleId: CheckerDiagnostics.missingEntry,
          path: rule.entry,
          message: 'Entrypoint for rule "${rule.id}" not found.',
        ),
      );
      return;
    }
    _drainQueue();

    // Breadth-first search; parents give the shortest chain for reports.
    final parents = <String, String?>{rule.entry: null};
    final pending = <String>[rule.entry];
    var cursor = 0;
    while (cursor < pending.length) {
      final node = pending[cursor];
      cursor += 1;
      for (final edge in _edges[node] ?? const <_Edge>[]) {
        if (parents.containsKey(edge.target)) {
          continue;
        }
        parents[edge.target] = node;
        if (edge.isProjectFile) {
          pending.add(edge.target);
        }
      }
    }

    for (final node in parents.keys) {
      if (node == rule.entry || !PathPattern.anyMatches(rule.forbidden, node)) {
        continue;
      }
      final chain = <String>[node];
      for (
        var parent = parents[node];
        parent != null;
        parent = parents[parent]
      ) {
        chain.add(parent);
      }
      _violations.add(
        Violation(
          ruleId: rule.id,
          path: rule.entry,
          message:
              '${rule.description} Reachable: ${chain.reversed.join(' -> ')}',
        ),
      );
    }
  }

  void _checkImports(ImportRule rule, List<String> libFiles) {
    for (final path in libFiles) {
      if (!PathPattern.anyMatches(rule.from, path) ||
          PathPattern.anyMatches(rule.except, path)) {
        continue;
      }
      for (final edge in _edges[path] ?? const <_Edge>[]) {
        if (PathPattern.anyMatches(rule.forbidden, edge.target) &&
            !PathPattern.anyMatches(rule.allowed, edge.target)) {
          _violations.add(
            Violation(
              ruleId: rule.id,
              path: path,
              line: edge.reference.line,
              message:
                  '${rule.description} Forbidden '
                  '${edge.reference.kind.name}: ${edge.target}',
            ),
          );
        }
      }
    }
  }

  void _checkIdentifiers(IdentifierRule rule, List<String> libFiles) {
    for (final path in libFiles) {
      if (!PathPattern.anyMatches(rule.scope, path) ||
          PathPattern.anyMatches(rule.except, path)) {
        continue;
      }
      for (final occurrence
          in _parsed[path]?.identifiers ?? const <IdentifierOccurrence>[]) {
        if (rule.identifiers.contains(occurrence.name)) {
          _violations.add(
            Violation(
              ruleId: rule.id,
              path: path,
              line: occurrence.line,
              message:
                  '${rule.description} Identifier "${occurrence.name}" '
                  'is not allowed here.',
            ),
          );
        }
      }
    }
  }

  // ---------------------------------------------------------------------
  // Paths
  // ---------------------------------------------------------------------

  String _absolute(String relativePath) =>
      '$projectRoot${Platform.pathSeparator}'
      '${relativePath.replaceAll('/', Platform.pathSeparator)}';

  String _relative(String absolutePath) {
    final prefix = '$projectRoot${Platform.pathSeparator}';
    if (!absolutePath.startsWith(prefix)) {
      // Never fall back to an unmatched path: rules would silently not apply.
      throw StateError('$absolutePath is outside project root $projectRoot.');
    }
    return absolutePath
        .substring(prefix.length)
        .replaceAll(Platform.pathSeparator, '/');
  }

  static String _stripTrailingSeparators(String path) {
    var result = path;
    while (result.length > 1 &&
        (result.endsWith('/') || result.endsWith(Platform.pathSeparator))) {
      result = result.substring(0, result.length - 1);
    }
    return result;
  }

  /// Normalizes `.` and `..` segments. Returns null if the path escapes the
  /// project root.
  static String? _normalize(String path) {
    final segments = <String>[];
    for (final segment in path.split('/')) {
      if (segment.isEmpty || segment == '.') {
        continue;
      }
      if (segment == '..') {
        if (segments.isEmpty) {
          return null;
        }
        segments.removeLast();
      } else {
        segments.add(segment);
      }
    }
    return segments.join('/');
  }

  static int _compareViolations(Violation a, Violation b) {
    final byPath = a.path.compareTo(b.path);
    if (byPath != 0) {
      return byPath;
    }
    final byLine = (a.line ?? 0).compareTo(b.line ?? 0);
    return byLine != 0 ? byLine : a.ruleId.compareTo(b.ruleId);
  }
}
