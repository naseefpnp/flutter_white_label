/// The event a screen works in (mobile_architecture.md §12): the fixed
/// event in event mode, or the event in the route in organization mode.
///
/// Phase 1 step 4: only the event ID. The ID is opaque (api_contract.md:
/// the app never parses IDs), so it is not checked for any format, and it
/// is not known to exist: nothing has been loaded. The loaded event
/// summary is added with the events feature (Phase 4).
///
/// It is navigation state derived from the route, not an application
/// service: it is never registered in the service locator and never
/// persisted. It is separate from, and does not change, `AppScope`.
final class EventScope {
  /// Throws an [ArgumentError] if [eventId] is empty.
  EventScope(this.eventId) {
    if (eventId.isEmpty) {
      throw ArgumentError.value(eventId, 'eventId', 'must not be empty');
    }
  }

  final String eventId;

  @override
  bool operator ==(Object other) =>
      other is EventScope && other.eventId == eventId;

  @override
  int get hashCode => eventId.hashCode;

  @override
  String toString() => 'EventScope($eventId)';
}
