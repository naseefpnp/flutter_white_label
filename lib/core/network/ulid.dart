import 'dart:math';

/// Generates ULIDs (https://github.com/ulid/spec) for `X-Request-Id`
/// (api_contract.md §4): 26 Crockford base32 characters, a 48-bit
/// millisecond timestamp followed by 80 random bits.
///
/// The random part comes from [Random.secure] by default. IDs are not
/// monotonic within one millisecond; they only need to be unique.
final class UlidGenerator {
  UlidGenerator({Random? random, DateTime Function()? now})
    : _random = random ?? Random.secure(),
      _now = now ?? DateTime.now;

  static const String _alphabet = '0123456789ABCDEFGHJKMNPQRSTVWXYZ';
  static const int _maxTime = 0xFFFFFFFFFFFF; // 2^48 - 1

  final Random _random;
  final DateTime Function() _now;

  /// A new ULID.
  String next() {
    final time = _now().millisecondsSinceEpoch;
    if (time < 0 || time > _maxTime) {
      throw StateError('Time outside the ULID range.');
    }
    final chars = List.filled(26, '0');
    var remaining = time;
    for (var i = 9; i >= 0; i--) {
      chars[i] = _alphabet[remaining % 32];
      remaining ~/= 32;
    }
    for (var i = 10; i < 26; i++) {
      chars[i] = _alphabet[_random.nextInt(32)];
    }
    return chars.join();
  }
}
