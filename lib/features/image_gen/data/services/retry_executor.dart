import 'dart:async';

/// Retry executor with fixed backoff delays (200/400/800ms).
class RetryExecutor {
  static const List<Duration> _delays = [
    Duration(milliseconds: 200),
    Duration(milliseconds: 400),
    Duration(milliseconds: 800),
  ];

  Future<T> execute<T>(Future<T> Function() task) async {
    var attempt = 0;
    while (true) {
      try {
        return await task();
      } catch (_) {
        if (attempt >= _delays.length) rethrow;
        await Future<void>.delayed(_delays[attempt]);
        attempt += 1;
      }
    }
  }
}
