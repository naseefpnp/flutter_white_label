// Generates or checks the committed development runtime configuration.
//
// Usage (from the repository root):
//   dart run tool/generate_dev_runtime_config.dart          check only
//   dart run tool/generate_dev_runtime_config.dart --write  (re)write the file
//
// Exit codes: 0 up to date (or written), 1 out of date or missing (check
// mode), 2 the sample client is invalid or the command could not run.
//
// Interim tool until the build CLI (Phase 1 step 7) writes this file with
// `wl prepare`. The same comparison runs in the test suite (test/tool/).
import 'dart:io';

import 'dev_runtime_config/dev_runtime_config.dart';

void main(List<String> arguments) {
  final unknown = arguments.where((a) => a != '--write').toList();
  if (unknown.isNotEmpty) {
    stderr.writeln('Unknown arguments: ${unknown.join(' ')}');
    stderr.writeln(
      'Usage: dart run tool/generate_dev_runtime_config.dart '
      '[--write]',
    );
    exitCode = 2;
    return;
  }
  final write = arguments.contains('--write');

  final source = File(devClientPath);
  if (!File('pubspec.yaml').existsSync() || !source.existsSync()) {
    stderr.writeln('Run from the repository root; $devClientPath not found.');
    exitCode = 2;
    return;
  }

  // Read as bytes so a leading byte-order mark is rejected, not dropped.
  switch (generateDevRuntimeConfigFromBytes(source.readAsBytesSync())) {
    case DevRuntimeConfigFailed(:final issues):
      stderr.writeln('$devClientPath is invalid; nothing was written:');
      for (final issue in issues) {
        stderr.writeln('  $issue');
      }
      exitCode = 2;
    case DevRuntimeConfigGenerated(:final text, :final warnings):
      for (final warning in warnings) {
        stdout.writeln('  $warning');
      }
      final target = File(runtimeConfigAssetPath);
      final current = target.existsSync() ? target.readAsStringSync() : null;
      if (current == text) {
        stdout.writeln('$runtimeConfigAssetPath is up to date.');
      } else if (write) {
        target.parent.createSync(recursive: true);
        target.writeAsStringSync(text);
        stdout.writeln('Wrote $runtimeConfigAssetPath.');
      } else {
        stderr.writeln(
          '$runtimeConfigAssetPath is ${current == null ? 'missing' : 'out of '
                    'date'}. Run with --write, review and commit the result.',
        );
        exitCode = 1;
      }
  }
}
