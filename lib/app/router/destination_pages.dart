import 'package:flutter_white_label/core/scope/event_scope_provider.dart';
import 'package:material_ui/material_ui.dart';

/// Temporary page for a destination whose feature is not implemented yet
/// (Step 4 decision D8). Removed as features land.
class PlaceholderDestinationPage extends StatelessWidget {
  const PlaceholderDestinationPage({
    super.key,
    required this.destination,
    required this.title,
    this.standalone = false,
  });

  final String destination;
  final String title;

  /// True outside a navigation shell: the page brings its own app bar.
  final bool standalone;

  /// Shown under an event: nothing about the event has been loaded, and
  /// its ID has not been checked against any data.
  static String eventNotice(String eventId) =>
      'Event $eventId: event details are not loaded or verified.';

  @override
  Widget build(BuildContext context) {
    final event = EventScopeProvider.maybeOf(context);
    return _Page(
      title: title,
      standalone: standalone,
      children: [
        Text(title, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('Not implemented yet (destination: $destination).'),
        if (event != null) ...[
          const SizedBox(height: 8),
          Text(eventNotice(event.eventId), textAlign: TextAlign.center),
        ],
      ],
    );
  }
}

/// A destination whose feature is disabled (mobile_architecture.md §11).
class NotAvailablePage extends StatelessWidget {
  const NotAvailablePage({super.key, this.standalone = true});

  static const String message = 'This feature is not available in this app.';

  /// True outside a navigation shell: the page brings its own app bar.
  final bool standalone;

  @override
  Widget build(BuildContext context) {
    return _Page(
      title: 'Not available',
      standalone: standalone,
      children: const [Text(message, textAlign: TextAlign.center)],
    );
  }
}

/// Organization mode: an event destination opened without a selected
/// event (Step 4 decision D4). No event is chosen or invented; the user can
/// go to the event directory when it is enabled.
class SelectEventFirstPage extends StatelessWidget {
  const SelectEventFirstPage({
    super.key,
    required this.title,
    required this.onBrowseEvents,
    this.standalone = false,
  });

  static const String message = 'Select an event first';
  static const String browseLabel = 'Browse events';

  final String title;

  /// Opens the event directory; null when it is not enabled.
  final VoidCallback? onBrowseEvents;

  final bool standalone;

  @override
  Widget build(BuildContext context) {
    return _Page(
      title: title,
      standalone: standalone,
      children: [
        Text(message, style: Theme.of(context).textTheme.headlineSmall),
        const SizedBox(height: 8),
        Text('$title belongs to an event.'),
        if (onBrowseEvents case final browse?) ...[
          const SizedBox(height: 16),
          FilledButton(onPressed: browse, child: const Text(browseLabel)),
        ],
      ],
    );
  }
}

class _Page extends StatelessWidget {
  const _Page({
    required this.title,
    required this.standalone,
    required this.children,
  });

  final String title;
  final bool standalone;
  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    final body = Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(mainAxisSize: MainAxisSize.min, children: children),
      ),
    );
    return standalone
        ? Scaffold(
            appBar: AppBar(title: Text(title)),
            body: body,
          )
        : body;
  }
}
