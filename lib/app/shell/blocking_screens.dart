import 'package:flutter_white_label/core/blocking/blocking_state.dart';
import 'package:material_ui/material_ui.dart';

/// The screen for a blocking [state] (Phase 1 step 4; basic Material until
/// the Phase 2 design system). No screen has an action: nothing can be
/// retried yet, and no store link can be opened (no URL launcher).
/// Server-provided text is shown as plain text.
class BlockingScreen extends StatelessWidget {
  const BlockingScreen({super.key, required this.state});

  final BlockingState state;

  @override
  Widget build(BuildContext context) => switch (state) {
    AppDisabled(:final message) => AppDisabledScreen(message: message),
    final UpdateRequired update => UpdateRequiredScreen(
      storeUri: update.storeUri,
    ),
    Maintenance(:final message) => MaintenanceScreen(message: message),
    // Only visible for a moment while the router leaves /blocked.
    NoBlocking() => const Scaffold(body: SizedBox.shrink()),
  };
}

/// The client application is disabled.
class AppDisabledScreen extends StatelessWidget {
  const AppDisabledScreen({super.key, this.message});

  static const String title = 'This app is not available';
  static const String defaultMessage = 'This app is currently unavailable.';

  final String? message;

  @override
  Widget build(BuildContext context) => _BlockingLayout(
    icon: Icons.block,
    title: title,
    children: [
      Text(_messageOr(message, defaultMessage), textAlign: TextAlign.center),
    ],
  );
}

/// This app version is no longer supported.
class UpdateRequiredScreen extends StatelessWidget {
  const UpdateRequiredScreen({super.key, this.storeUri});

  static const String title = 'Update required';
  static const String instructions =
      'This version of the app is no longer supported. Please update the '
      "app through your device's app store.";

  /// A validated store link (`UpdateRequired.storeUri`), shown as
  /// selectable text; null shows no link.
  final Uri? storeUri;

  @override
  Widget build(BuildContext context) => _BlockingLayout(
    icon: Icons.system_update,
    title: title,
    children: [
      const Text(instructions, textAlign: TextAlign.center),
      if (storeUri case final uri?) ...[
        const SizedBox(height: 16),
        SelectableText(uri.toString(), textAlign: TextAlign.center),
      ],
    ],
  );
}

/// Planned maintenance.
class MaintenanceScreen extends StatelessWidget {
  const MaintenanceScreen({super.key, this.message});

  static const String title = 'Under maintenance';
  static const String defaultMessage =
      'The app is temporarily unavailable while maintenance is carried out.';

  final String? message;

  @override
  Widget build(BuildContext context) => _BlockingLayout(
    icon: Icons.construction,
    title: title,
    children: [
      Text(_messageOr(message, defaultMessage), textAlign: TextAlign.center),
    ],
  );
}

String _messageOr(String? message, String fallback) =>
    message == null || message.trim().isEmpty ? fallback : message;

class _BlockingLayout extends StatelessWidget {
  const _BlockingLayout({
    required this.icon,
    required this.title,
    required this.children,
  });

  final IconData icon;
  final String title;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Scaffold(
    body: SafeArea(
      child: Center(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(24),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(icon, size: 48),
              const SizedBox(height: 16),
              Text(
                title,
                style: Theme.of(context).textTheme.headlineSmall,
                textAlign: TextAlign.center,
              ),
              const SizedBox(height: 8),
              ...children,
            ],
          ),
        ),
      ),
    ),
  );
}
