import 'package:shared_preferences/shared_preferences.dart';

import '../constant/app_key.dart';

class SharedPreferencesService {
  final SharedPreferences _preferences;

  SharedPreferencesService._(this._preferences);

  static Future<SharedPreferencesService> create() async {
    final preferences = await SharedPreferences.getInstance();

    return SharedPreferencesService._(preferences);
  }

  Future<bool> saveTokens({
    required String accessToken,
    required String refreshToken,
  }) async {
    final accessTokenSaved = await _preferences.setString(
      AppKey.accessToken,
      accessToken,
    );

    final refreshTokenSaved = await _preferences.setString(
      AppKey.refreshToken,
      refreshToken,
    );

    return accessTokenSaved && refreshTokenSaved;
  }

  String? getAccessToken() {
    return _preferences.getString(AppKey.accessToken);
  }

  String? getRefreshToken() {
    return _preferences.getString(AppKey.refreshToken);
  }

  bool get hasToken {
    final token = getAccessToken();

    return token != null && token.isNotEmpty;
  }

  Future<void> clearTokens() async {
    await _preferences.remove(AppKey.accessToken);
    await _preferences.remove(AppKey.refreshToken);
  }

  Future<bool> setHasSeenOnboarding(bool value) {
    return _preferences.setBool(AppKey.hasSeenOnboarding, value);
  }

  bool get hasSeenOnboarding {
    return _preferences.getBool(AppKey.hasSeenOnboarding) ?? false;
  }
}
