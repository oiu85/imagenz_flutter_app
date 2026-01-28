/// Clock abstraction for deterministic time access.
abstract class IClock {
  /// Returns the current time.
  DateTime now();
}

/// System-backed clock implementation.
class SystemClock implements IClock {
  @override
  DateTime now() => DateTime.now();
}
