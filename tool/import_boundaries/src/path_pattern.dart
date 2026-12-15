/// A glob-style pattern over project-relative POSIX paths or import URIs.
///
/// Supported syntax:
/// - `*` matches any run of characters except `/`.
/// - `**` matches any run of characters including `/`.
/// - `**/` matches zero or more whole directories.
///
/// Every other character matches itself. Patterns are anchored at both ends.
final class PathPattern {
  PathPattern(this.pattern) : _regExp = _compile(pattern);

  /// The original glob.
  final String pattern;

  final RegExp _regExp;

  /// Whether [path] (a project-relative path such as `lib/a/b.dart`, or an
  /// external URI such as `package:dio/dio.dart`) matches this pattern.
  bool matches(String path) => _regExp.hasMatch(path);

  /// Whether any of [patterns] matches [path].
  static bool anyMatches(Iterable<PathPattern> patterns, String path) =>
      patterns.any((pattern) => pattern.matches(path));

  static RegExp _compile(String glob) {
    final buffer = StringBuffer('^');
    var index = 0;
    while (index < glob.length) {
      final char = glob[index];
      if (char != '*') {
        buffer.write(RegExp.escape(char));
        index += 1;
        continue;
      }
      final isDoubleStar = index + 1 < glob.length && glob[index + 1] == '*';
      if (!isDoubleStar) {
        buffer.write('[^/]*');
        index += 1;
        continue;
      }
      final followedBySlash = index + 2 < glob.length && glob[index + 2] == '/';
      if (followedBySlash) {
        buffer.write('(?:.*/)?');
        index += 3;
      } else {
        buffer.write('.*');
        index += 2;
      }
    }
    buffer.write(r'$');
    return RegExp(buffer.toString());
  }

  @override
  String toString() => pattern;
}
