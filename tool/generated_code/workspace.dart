/// Pub workspace handling for the generated-code check (ADR-010, ADR-047).
///
/// Self-contained (dart:io only) so it can be unit tested. Anything that is
/// not understood with certainty is rejected: a check that silently skipped
/// a workspace member would report "consistent" without having looked.
library;

import 'dart:io';

/// The workspace cannot be checked reliably.
final class WorkspaceError implements Exception {
  const WorkspaceError(this.message);

  final String message;

  @override
  String toString() => message;
}

/// Directory names a member must not start with: they are already copied as
/// root sources (`lib`, `test`, `tool`) or are build output.
const Set<String> _reservedTopLevel = {
  'lib',
  'test',
  'tool',
  'build',
  '.dart_tool',
};

final RegExp _topLevelWorkspace = RegExp(r'^workspace\s*:(.*)$');
final RegExp _memberLine = RegExp(r'^\s+-\s+([^\s#\x27"]+)\s*(?:#.*)?$');
final RegExp _commentOrBlank = RegExp(r'^\s*(?:#.*)?$');
final RegExp _globCharacters = RegExp(r'[*?\[\]{}]');

/// The workspace members listed in root [pubspec] source, in order.
///
/// Supports only the block-list form with unquoted relative paths:
///
/// ```yaml
/// workspace:
///   - packages/client_config
/// ```
///
/// Returns an empty list when there is no top-level `workspace` key. Throws
/// [WorkspaceError] for any other form, an empty list, duplicates, or a
/// path that is not a plain normalized relative path.
List<String> parseWorkspaceMembers(String pubspec) {
  final lines = pubspec.split(RegExp(r'\r?\n'));
  final starts = [
    for (var i = 0; i < lines.length; i++)
      if (_topLevelWorkspace.hasMatch(lines[i])) i,
  ];
  if (starts.isEmpty) {
    return const [];
  }
  if (starts.length > 1) {
    throw const WorkspaceError('pubspec.yaml has more than one "workspace:".');
  }
  final rest = _topLevelWorkspace.firstMatch(lines[starts.single])![1]!;
  if (!_commentOrBlank.hasMatch(rest)) {
    throw const WorkspaceError(
      'Unsupported "workspace:" syntax; use a block list of relative paths.',
    );
  }

  final members = <String>[];
  for (var i = starts.single + 1; i < lines.length; i++) {
    final line = lines[i];
    if (_commentOrBlank.hasMatch(line)) {
      continue;
    }
    if (!line.startsWith(' ') && !line.startsWith('\t')) {
      break; // Next top-level key.
    }
    final match = _memberLine.firstMatch(line);
    if (match == null) {
      throw WorkspaceError('Unsupported workspace entry: "${line.trim()}".');
    }
    members.add(match[1]!);
  }

  if (members.isEmpty) {
    throw const WorkspaceError('"workspace:" lists no members.');
  }
  final seen = <String>{};
  for (final member in members) {
    _checkMemberSyntax(member);
    if (!seen.add(member)) {
      throw WorkspaceError('Workspace member listed twice: $member');
    }
  }
  return List.unmodifiable(members);
}

void _checkMemberSyntax(String member) {
  if (member.startsWith('/') ||
      member.contains(r'\') ||
      member.contains(':') ||
      _globCharacters.hasMatch(member)) {
    throw WorkspaceError(
      'Workspace member must be a plain relative path: $member',
    );
  }
  final segments = member.split('/');
  if (segments.any((s) => s.isEmpty || s == '.' || s == '..')) {
    throw WorkspaceError(
      'Workspace member must be a normalized path without ".", ".." or '
      'empty segments: $member',
    );
  }
  if (_reservedTopLevel.contains(segments.first)) {
    throw WorkspaceError(
      'Workspace member must not be inside ${segments.first}/: $member',
    );
  }
}

/// Checks that [member] is a real directory below [root] (no symbolic link
/// anywhere on the path) containing a regular `pubspec.yaml` that opts into
/// the workspace.
void validateWorkspaceMember(String root, String member) {
  var path = root;
  for (final segment in member.split('/')) {
    path = '$path/$segment';
    final type = FileSystemEntity.typeSync(path, followLinks: false);
    if (type == FileSystemEntityType.link) {
      throw WorkspaceError(
        'Symbolic links are not supported in workspace member paths: $path',
      );
    }
    if (type != FileSystemEntityType.directory) {
      throw WorkspaceError('Workspace member directory not found: $member');
    }
  }
  final pubspec = '$path/pubspec.yaml';
  final type = FileSystemEntity.typeSync(pubspec, followLinks: false);
  if (type != FileSystemEntityType.file) {
    throw WorkspaceError(
      'Workspace member has no regular pubspec.yaml: $member',
    );
  }
  if (!RegExp(
    r'^resolution:\s*workspace\s*(?:#.*)?$',
    multiLine: true,
  ).hasMatch(File(pubspec).readAsStringSync())) {
    throw WorkspaceError(
      'Workspace member pubspec.yaml lacks "resolution: workspace": $member',
    );
  }
}

/// Whether [pubspec] source declares a `path:` dependency. A copied project
/// cannot resolve those, so the check refuses to run.
bool hasPathDependency(String pubspec) =>
    RegExp(r'^\s+path\s*:', multiLine: true).hasMatch(pubspec);
