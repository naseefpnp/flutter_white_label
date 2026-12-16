import 'package:flutter/widgets.dart';
import 'package:flutter_white_label/core/scope/event_scope.dart';

/// Provides the [EventScope] of the current event route to the pages below
/// it. Organization-level pages have none.
class EventScopeProvider extends InheritedWidget {
  const EventScopeProvider({
    super.key,
    required this.scope,
    required super.child,
  });

  final EventScope scope;

  /// The nearest event scope, or null outside an event.
  static EventScope? maybeOf(BuildContext context) =>
      context.dependOnInheritedWidgetOfExactType<EventScopeProvider>()?.scope;

  /// The nearest event scope. Throws a [StateError] outside an event.
  static EventScope of(BuildContext context) =>
      maybeOf(context) ??
      (throw StateError('No EventScope: this page is not inside an event.'));

  @override
  bool updateShouldNotify(EventScopeProvider oldWidget) =>
      scope != oldWidget.scope;
}
