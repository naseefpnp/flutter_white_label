/// The keys this app uses in secure storage, all in one place so they
/// cannot collide. They are fixed names: no key ever contains a token,
/// identifier or other secret.
abstract final class SecureStorageKeys {
  /// The signed-in API session (tokens, account ID and binding) as one JSON
  /// entry, so restoring it at startup is a single read.
  static const String apiSession = 'wl.api.session';

  /// The random install ID sent as `X-Device-Id`.
  static const String deviceId = 'wl.device.id';
}
