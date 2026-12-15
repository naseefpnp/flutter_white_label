// Unit tests for the workspace handling of tool/check_generated.dart.
import 'dart:io';

import 'package:flutter_test/flutter_test.dart';

import '../../tool/generated_code/workspace.dart';

void main() {
  group('parseWorkspaceMembers', () {
    test('no workspace key means no members', () {
      expect(parseWorkspaceMembers('name: app\n'), isEmpty);
    });

    test('block list with comments and blank lines', () {
      const pubspec = '''
name: app
# comment
workspace: # members
  - packages/a

  # another
  - packages/b # trailing
environment:
  sdk: ^3.0.0
''';
      expect(parseWorkspaceMembers(pubspec), ['packages/a', 'packages/b']);
    });

    test('the repository pubspec lists client_config', () {
      expect(
        parseWorkspaceMembers(File('pubspec.yaml').readAsStringSync()),
        ['packages/client_config'],
      );
    });

    for (final (label, pubspec) in [
      ('inline list', 'workspace: [packages/a]\n'),
      ('empty list', 'workspace:\nname: x\n'),
      ('quoted entry', 'workspace:\n  - "packages/a"\n'),
      ('nested mapping', 'workspace:\n  path: packages/a\n'),
      ('duplicate key', 'workspace:\n  - a1\nworkspace:\n  - b1\n'),
      ('duplicate member', 'workspace:\n  - pkgs/a\n  - pkgs/a\n'),
      ('absolute path', 'workspace:\n  - /abs/a\n'),
      ('parent segment', 'workspace:\n  - ../a\n'),
      ('dot segment', 'workspace:\n  - ./a\n'),
      ('trailing slash', 'workspace:\n  - packages/a/\n'),
      ('glob', 'workspace:\n  - packages/*\n'),
      ('backslash', 'workspace:\n  - packages\\a\n'),
      ('inside lib', 'workspace:\n  - lib/a\n'),
      ('inside tool', 'workspace:\n  - tool\n'),
    ]) {
      test('rejects $label', () {
        expect(
          () => parseWorkspaceMembers(pubspec),
          throwsA(isA<WorkspaceError>()),
        );
      });
    }
  });

  group('validateWorkspaceMember', () {
    late Directory root;

    setUp(() => root = Directory.systemTemp.createTempSync('ws_test_'));
    tearDown(() => root.deleteSync(recursive: true));

    void member(String path, {String pubspec = 'resolution: workspace\n'}) {
      Directory('${root.path}/$path').createSync(recursive: true);
      File('${root.path}/$path/pubspec.yaml').writeAsStringSync(pubspec);
    }

    test('accepts a real member directory', () {
      member('packages/a');
      validateWorkspaceMember(root.path, 'packages/a');
    });

    test('rejects a missing directory', () {
      expect(
        () => validateWorkspaceMember(root.path, 'packages/a'),
        throwsA(isA<WorkspaceError>()),
      );
    });

    test('rejects a member without resolution: workspace', () {
      member('packages/a', pubspec: 'name: a\n');
      expect(
        () => validateWorkspaceMember(root.path, 'packages/a'),
        throwsA(isA<WorkspaceError>()),
      );
    });

    test('rejects a symbolic link on the member path', () {
      member('real/a');
      Link('${root.path}/packages').createSync('${root.path}/real');
      expect(
        () => validateWorkspaceMember(root.path, 'packages/a'),
        throwsA(isA<WorkspaceError>()),
      );
    });

    test('rejects a symlinked pubspec.yaml', () {
      Directory('${root.path}/packages/a').createSync(recursive: true);
      File('${root.path}/p.yaml').writeAsStringSync('resolution: workspace\n');
      Link('${root.path}/packages/a/pubspec.yaml')
          .createSync('${root.path}/p.yaml');
      expect(
        () => validateWorkspaceMember(root.path, 'packages/a'),
        throwsA(isA<WorkspaceError>()),
      );
    });
  });

  test('hasPathDependency', () {
    expect(hasPathDependency('dependencies:\n  a:\n    path: ../a\n'), isTrue);
    expect(hasPathDependency('dependencies:\n  a: ^1.0.0\n'), isFalse);
    expect(hasPathDependency('resolution: workspace\n'), isFalse);
  });
}
