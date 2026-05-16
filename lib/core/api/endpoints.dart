/// Tablet API endpoint paths. Port of the strings hard-coded across the
/// FF `lib/custom_code/actions/*.dart` files.
abstract final class Endpoints {
  // Device pairing
  static const String pair = '/tablet/pair';
  static const String unpair = '/tablet/unpair';
  static const String status = '/tablet/status';

  // Session lifecycle (code-based — id-based endpoints were dropped in api-001)
  static const String claimByCode = '/tablet/sessions/claim-by-code';
  static const String startByCode = '/tablet/sessions/start-by-code';
  static const String pauseByCode = '/tablet/sessions/pause-by-code';
  static const String continueByCode = '/tablet/sessions/continue-by-code';
  static const String completeByCode = '/tablet/sessions/complete-by-code';
  static const String rateByCode = '/tablet/sessions/rate-by-code';

  // Body preference (id-based — kept per api-001 decision)
  static String bodyPreference(int sessionId) =>
      '/tablet/sessions/$sessionId/body-preference';

  // Room queue (id-based, currently unused but kept per api-001)
  static String roomQueue(int roomId) => '/tablet/rooms/$roomId/queue';
}
