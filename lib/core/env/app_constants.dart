import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

/// Environment + platform constants. Resolves the right backend URL based
/// on build mode (debug vs release) and platform (iOS sim, Android emu,
/// physical device).
abstract final class AppConstants {
  /// Host where the backend `dotnet run` listens on this Mac.
  /// - iOS Simulator + macOS + desktop: `localhost` works (shares net stack)
  /// - Android Emulator: must use `10.0.2.2` (Android's alias for host Mac)
  /// - Physical iOS/Android device: must use Mac's LAN IP, override via
  ///   the `BACKEND_HOST` `--dart-define` flag at run time, e.g.
  ///     flutter run --dart-define=BACKEND_HOST=192.168.1.42
  static String get _devHost {
    const override = String.fromEnvironment('BACKEND_HOST', defaultValue: '');
    if (override.isNotEmpty) return override;
    try {
      if (Platform.isAndroid) return '10.0.2.2';
    } catch (_) {
      // Platform not available (web) — fall through.
    }
    return 'localhost';
  }

  /// Local dev backend (matches dev-ports.md: 5102).
  static String get localBaseUrl => 'http://${_devHost}:5102/api';

  /// Staging (cloud-hosted) — used in release builds.
  static const String stagingBaseUrl =
      'https://green-api-staging.digisolf.com/api';

  /// Resolved API base URL. Debug builds → local backend; release → staging.
  /// Override at run with: `--dart-define=API_BASE_URL=https://...`
  static String get baseUrl {
    const override = String.fromEnvironment('API_BASE_URL', defaultValue: '');
    if (override.isNotEmpty) return override;
    return kDebugMode ? localBaseUrl : stagingBaseUrl;
  }

  static const String platformAndroid = 'android';
  static const String platformIos = 'ios';

  /// HTTP timeout for tablet API calls.
  static const Duration requestTimeout = Duration(seconds: 15);

  /// SharedPreferences keys.
  static const String prefDeviceToken = 'device_token';
  static const String prefPairedDeviceToken = 'paired_device_token';
  static const String prefLoggedInUser = 'logged_in_user_json';
}
