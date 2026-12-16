import 'package:client_config/client_config.dart';

/// The application's fixed scope (mobile_architecture.md §10): its mode,
/// the configured organization and, in event mode only, the configured
/// event. Taken from `client` of the validated runtime configuration;
/// nothing is defaulted, invented or selected. Immutable.
///
/// The two modes are separate types, so event-mode code always has an
/// event ID and organization-mode code never has a fixed one.
sealed class AppScope {
  const AppScope._(this.organizationId);

  /// The scope of [config].
  ///
  /// `client_config` validation guarantees `eventId` exactly in event mode
  /// and non-empty identifiers. A configuration that breaks this can only
  /// come from code that skipped validation; it throws a [StateError].
  factory AppScope.fromRuntimeConfig(RuntimeConfig config) {
    final client = config.client;
    final eventId = client.eventId;
    return switch (client.mode) {
      AppMode.event when eventId != null => EventAppScope(
        organizationId: client.organizationId,
        eventId: eventId,
      ),
      AppMode.event => throw StateError(
        'Invalid app scope: event mode requires client.eventId.',
      ),
      AppMode.organization when eventId != null => throw StateError(
        'Invalid app scope: organization mode must not have a fixed '
        'client.eventId.',
      ),
      AppMode.organization => OrganizationAppScope(
        organizationId: client.organizationId,
      ),
    };
  }

  /// The organization that owns this client application (ADR-045).
  final String organizationId;

  AppMode get mode;

  static String _require(String value, String name) {
    if (value.isEmpty) {
      throw StateError('Invalid app scope: $name must not be empty.');
    }
    return value;
  }
}

/// Event mode: one fixed event.
final class EventAppScope extends AppScope {
  EventAppScope({required String organizationId, required String eventId})
    : eventId = AppScope._require(eventId, 'eventId'),
      super._(AppScope._require(organizationId, 'organizationId'));

  /// The configured event; the app never shows another one.
  final String eventId;

  @override
  AppMode get mode => AppMode.event;

  @override
  bool operator ==(Object other) =>
      other is EventAppScope &&
      other.organizationId == organizationId &&
      other.eventId == eventId;

  @override
  int get hashCode => Object.hash(AppMode.event, organizationId, eventId);

  @override
  String toString() =>
      'EventAppScope(organizationId: $organizationId, eventId: $eventId)';
}

/// Organization mode: events are chosen by the user, never fixed here.
final class OrganizationAppScope extends AppScope {
  OrganizationAppScope({required String organizationId})
    : super._(AppScope._require(organizationId, 'organizationId'));

  @override
  AppMode get mode => AppMode.organization;

  @override
  bool operator ==(Object other) =>
      other is OrganizationAppScope && other.organizationId == organizationId;

  @override
  int get hashCode => Object.hash(AppMode.organization, organizationId);

  @override
  String toString() => 'OrganizationAppScope(organizationId: $organizationId)';
}
