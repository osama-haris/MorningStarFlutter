import '../utils/user_data_prefs.dart';

class TokenStorage {
  Future<String?> getAccessToken() async =>
      await UserPrefsHelper.getAuthToken();

  Future<String?> getRefreshToken() async =>
      await UserPrefsHelper.getRefreshToken();

  Future<void> saveAccessToken(String token) async =>
      await UserPrefsHelper.setAuthToken(token);

  Future<void> saveRefreshToken(String token) async =>
      await UserPrefsHelper.setRefreshToken(token);

  Future<void> clear() async {
    await UserPrefsHelper.clearAuthToken();
    await UserPrefsHelper.clearRefreshToken();
  }

  Future<void> clearAuthData() async {
    await UserPrefsHelper.clearAuthData();
  }

}
