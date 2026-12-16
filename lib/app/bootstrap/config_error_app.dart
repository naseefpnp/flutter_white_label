import 'package:client_config/client_config.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter_white_label/core/config/config_failure.dart';
import 'package:material_ui/material_ui.dart';

/// Whether the configuration error app may show internal details
/// (configuration spec §6; Step 4 decision D9): in the mock variant, and in
/// non-release builds of the production variant. Production release builds
/// show neutral text only.
bool configErrorDetailsVisible({
  required BuildVariant compiled,
  bool releaseMode = kReleaseMode,
}) => compiled == BuildVariant.mock || !releaseMode;

/// The minimal app shown when startup cannot obtain a usable runtime
/// configuration ("This app cannot start").
///
/// Self-contained: needs no service locator, router, theme from branding or
/// data access, and reads no global state; everything it shows is passed
/// in. Neutral Material styling only.
class ConfigErrorApp extends StatelessWidget {
  const ConfigErrorApp({
    super.key,
    required this.failure,
    required this.showDetails,
  });

  final ConfigFailure failure;

  /// See [configErrorDetailsVisible].
  final bool showDetails;

  static const String title = 'This app cannot start';
  static const String explanation =
      'The app is not configured correctly. Please try again later or '
      'contact the app provider.';

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: title,
      home: ConfigErrorScreen(
        failure: failure,
        showDetails: showDetails,
      ),
    );
  }
}

/// The content of [ConfigErrorApp].
class ConfigErrorScreen extends StatelessWidget {
  const ConfigErrorScreen({
    super.key,
    required this.failure,
    required this.showDetails,
  });

  final ConfigFailure failure;
  final bool showDetails;

  @override
  Widget build(BuildContext context) {
    final textTheme = Theme.of(context).textTheme;
    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.all(24),
          children: [
            const Icon(Icons.error_outline, size: 48, semanticLabel: 'Error'),
            const SizedBox(height: 16),
            Semantics(
              header: true,
              child: Text(
                ConfigErrorApp.title,
                style: textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
            ),
            const SizedBox(height: 12),
            Text(
              ConfigErrorApp.explanation,
              style: textTheme.bodyLarge,
              textAlign: TextAlign.center,
            ),
            if (showDetails) ...[
              const SizedBox(height: 32),
              Text(
                'Configuration details (${failure.kind.name}); not shown in '
                'production releases',
                style: textTheme.titleSmall,
              ),
              const SizedBox(height: 8),
              for (final line in failure.diagnostics)
                Padding(
                  padding: const EdgeInsets.only(bottom: 8),
                  child: SelectableText(line, style: textTheme.bodySmall),
                ),
            ],
          ],
        ),
      ),
    );
  }
}
