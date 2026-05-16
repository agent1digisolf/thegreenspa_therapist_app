import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../env/app_constants.dart';

/// Persisted device token after pairing. Long-lived (no expiry — backend
/// invalidates on explicit unpair).
class DeviceTokenRepository {
  DeviceTokenRepository(this._prefs);

  final SharedPreferences _prefs;

  String? get token => _prefs.getString(AppConstants.prefDeviceToken);

  Future<void> save(String token) =>
      _prefs.setString(AppConstants.prefDeviceToken, token);

  Future<void> clear() => _prefs.remove(AppConstants.prefDeviceToken);

  bool get isPaired => (token ?? '').isNotEmpty;
}

final sharedPreferencesProvider = FutureProvider<SharedPreferences>((ref) {
  return SharedPreferences.getInstance();
});

final deviceTokenRepositoryProvider =
    FutureProvider<DeviceTokenRepository>((ref) async {
  final prefs = await ref.watch(sharedPreferencesProvider.future);
  return DeviceTokenRepository(prefs);
});
