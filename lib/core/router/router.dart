import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../features/body_preference/body_preference_screen.dart';
import '../../features/pairing/device_pairing_screen.dart';
import '../../features/rating/session_rating_screen.dart';
import '../../features/scanner/qr_scanner_screen.dart';
import '../../features/session/active_session_screen.dart';
import '../../features/splash/splash_screen.dart';
import '../../features/standby/standby_screen.dart';

/// Top-level GoRouter. Linear flow per DESIGN.md:
///   splash → pairing (one-time) → standby → scanner → body-preference
///        → active-session → rating → back to standby.
///
/// SessionTimer (FF page) is replaced wholesale by ActiveSession landscape
/// redesign; no portrait timer variant in the new app.
final routerProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      GoRoute(
        path: '/',
        name: 'splash',
        builder: (_, __) => const SplashScreen(),
      ),
      GoRoute(
        path: '/pairing',
        name: 'pairing',
        builder: (_, __) => const DevicePairingScreen(),
      ),
      GoRoute(
        path: '/standby',
        name: 'standby',
        builder: (_, __) => const StandbyScreen(),
      ),
      GoRoute(
        path: '/scanner',
        name: 'scanner',
        builder: (_, __) => const QrScannerScreen(),
      ),
      GoRoute(
        path: '/body-preference',
        name: 'body-preference',
        builder: (_, __) => const BodyPreferenceScreen(),
      ),
      GoRoute(
        path: '/active-session',
        name: 'active-session',
        builder: (_, __) => const ActiveSessionScreen(),
      ),
      GoRoute(
        path: '/rating',
        name: 'rating',
        builder: (_, __) => const SessionRatingScreen(),
      ),
    ],
  );
});
