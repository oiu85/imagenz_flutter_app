/// Thrown when a response arrives after a newer request.
class StaleResultException implements Exception {
  final String message;

  StaleResultException([this.message = 'Stale result discarded.']);

  @override
  String toString() => message;
}
