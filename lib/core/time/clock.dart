/// The current time, injectable so time-dependent logic (token expiry) is
/// testable.
abstract interface class Clock {
  /// The current time, in UTC.
  DateTime now();
}

/// The device clock.
final class SystemClock implements Clock {
  const SystemClock();

  @override
  DateTime now() => DateTime.now().toUtc();
}
