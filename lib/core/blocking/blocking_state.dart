/// A state that takes precedence over all normal navigation
/// (mobile_architecture.md §11: blocking states come first in the guard
/// order).
///
/// Phase 1 step 4 provides the states and the screens only. Nothing sets a
/// blocking state yet: Step 5 (global API error handling, for example
/// `426 app_version_unsupported`) and Step 6 (bootstrap) will.
///
/// Hand-written (not Freezed) with value equality, so setting an
/// equivalent state again changes nothing.
sealed class BlockingState {
  const BlockingState();

  /// Whether this state blocks navigation.
  bool get isBlocking => this is! NoBlocking;
}

/// Normal operation: nothing is blocked.
final class NoBlocking extends BlockingState {
  const NoBlocking();

  @override
  bool operator ==(Object other) => other is NoBlocking;

  @override
  int get hashCode => (NoBlocking).hashCode;

  @override
  String toString() => 'NoBlocking()';
}

/// The client application is disabled (api_contract.md §7.1
/// `client_app_disabled`; app_bootstrap.md `status: disabled`).
final class AppDisabled extends BlockingState {
  const AppDisabled({this.message});

  /// Server-provided text, shown as plain text; null for the default text.
  final String? message;

  @override
  bool operator ==(Object other) =>
      other is AppDisabled && other.message == message;

  @override
  int get hashCode => Object.hash(AppDisabled, message);

  @override
  String toString() => 'AppDisabled(message: $message)';
}

/// This app version is no longer supported (`426 app_version_unsupported`).
final class UpdateRequired extends BlockingState {
  const UpdateRequired({this.storeUrl});

  /// The store link as received; it is only used through [storeUri].
  final String? storeUrl;

  /// [storeUrl] if it is a usable link: an absolute `https` URL with a
  /// host, without credentials or whitespace. Otherwise null. No URL is
  /// ever constructed or guessed.
  Uri? get storeUri {
    final url = storeUrl;
    if (url == null || url.isEmpty || url.contains(RegExp(r'\s'))) {
      return null;
    }
    final uri = Uri.tryParse(url);
    if (uri == null ||
        uri.scheme != 'https' ||
        uri.host.isEmpty ||
        uri.userInfo.isNotEmpty) {
      return null;
    }
    return uri;
  }

  @override
  bool operator ==(Object other) =>
      other is UpdateRequired && other.storeUrl == storeUrl;

  @override
  int get hashCode => Object.hash(UpdateRequired, storeUrl);

  @override
  String toString() => 'UpdateRequired(storeUrl: $storeUrl)';
}

/// Planned maintenance.
final class Maintenance extends BlockingState {
  const Maintenance({this.message});

  /// Server-provided text, shown as plain text; null for the default text.
  final String? message;

  @override
  bool operator ==(Object other) =>
      other is Maintenance && other.message == message;

  @override
  int get hashCode => Object.hash(Maintenance, message);

  @override
  String toString() => 'Maintenance(message: $message)';
}
