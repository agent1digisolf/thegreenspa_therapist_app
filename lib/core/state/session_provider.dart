import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../models/claim_session.dart';

/// Current claimed session — populated by QrScannerScreen after a successful
/// /tablet/sessions/claim-by-code call. Read by BodyPreference, ActiveSession,
/// SessionRating to render customer/service info.
///
/// Reset to null when:
/// - Tablet returns to idle (after rating submit)
/// - Pairing is reset
final currentSessionProvider =
    StateProvider<ClaimSessionData?>((ref) => null);
