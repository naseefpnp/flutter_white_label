import 'package:analyzer/dart/analysis/utilities.dart';
import 'package:analyzer/dart/ast/ast.dart';
import 'package:analyzer/dart/ast/token.dart';

/// The kind of dependency a directive creates.
enum DirectiveKind { import, export, part }

/// One URI referenced by a directive. A conditional import produces one
/// entry for its default URI and one for each configuration URI.
final class DirectiveReference {
  const DirectiveReference({
    required this.kind,
    required this.uri,
    required this.line,
    this.isConditional = false,
  });

  final DirectiveKind kind;

  /// The literal URI, or `null` when it is not a simple string literal.
  final String? uri;

  /// 1-based line of the directive.
  final int line;

  /// Whether the URI comes from an `if (...)` configuration.
  final bool isConditional;
}

/// A syntax error reported while parsing a file.
final class ParseIssue {
  const ParseIssue({required this.line, required this.message});

  final int line;
  final String message;
}

/// An occurrence of a watched identifier.
final class IdentifierOccurrence {
  const IdentifierOccurrence({required this.name, required this.line});

  final String name;
  final int line;
}

/// The facts the checker needs from one Dart file.
final class ParsedSource {
  const ParsedSource({
    required this.directives,
    required this.parseIssues,
    required this.identifiers,
  });

  final List<DirectiveReference> directives;
  final List<ParseIssue> parseIssues;
  final List<IdentifierOccurrence> identifiers;
}

/// Parses [content] syntactically (no resolution, no SDK needed) and returns
/// its directives, syntax errors and occurrences of [watchedIdentifiers].
ParsedSource parseSource({
  required String path,
  required String content,
  Set<String> watchedIdentifiers = const {},
}) {
  final result = parseString(
    content: content,
    path: path,
    throwIfDiagnostics: false,
  );
  final lineInfo = result.lineInfo;
  int lineOf(int offset) => lineInfo.getLocation(offset).lineNumber;

  final issues = [
    for (final diagnostic in result.errors)
      ParseIssue(line: lineOf(diagnostic.offset), message: diagnostic.message),
  ];

  final directives = <DirectiveReference>[];
  for (final directive in result.unit.directives) {
    final line = lineOf(directive.offset);
    if (directive is NamespaceDirective) {
      final kind = directive is ExportDirective
          ? DirectiveKind.export
          : DirectiveKind.import;
      directives.add(
        DirectiveReference(
          kind: kind,
          uri: directive.uri.stringValue,
          line: line,
        ),
      );
      for (final configuration in directive.configurations) {
        directives.add(
          DirectiveReference(
            kind: kind,
            uri: configuration.uri.stringValue,
            line: lineOf(configuration.offset),
            isConditional: true,
          ),
        );
      }
    } else if (directive is PartDirective) {
      directives.add(
        DirectiveReference(
          kind: DirectiveKind.part,
          uri: directive.uri.stringValue,
          line: line,
        ),
      );
    }
  }

  final identifiers = <IdentifierOccurrence>[];
  if (watchedIdentifiers.isNotEmpty) {
    Token? token = result.unit.beginToken;
    while (token != null && !token.isEof) {
      if (token.type == TokenType.IDENTIFIER &&
          watchedIdentifiers.contains(token.lexeme)) {
        identifiers.add(
          IdentifierOccurrence(name: token.lexeme, line: lineOf(token.offset)),
        );
      }
      token = token.next;
    }
  }

  return ParsedSource(
    directives: directives,
    parseIssues: issues,
    identifiers: identifiers,
  );
}
