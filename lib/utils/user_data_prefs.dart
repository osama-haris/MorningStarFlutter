import 'package:morningstar/models/login_response.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'dart:convert';

import '../models/SocailUserResponse.dart';
import '../models/auth_data.dart';
import '../models/user_detailResponse.dart';

class UserPrefsHelper {
  static const _authDataKey = 'login_data';
  static const _userDataKey = 'user_data';
  static const _authTokenKey = 'access_token'; // <-- token key
  static const _refreshTokenKey = 'refresh_token'; // (optional)
  static const _firstLaunchKey = "is_first_launch";

  static Future<void> setAuthData(LoginResponse data) async {
    final prefs = await SharedPreferences.getInstance();
    final dynamic authMap = data.toJson();
    final String jsonStr = json.encode(authMap);

    await prefs.setString(_authDataKey, jsonStr);
  }
  static Future<void> setUserData(SocailUserResponse data) async {
    final prefs = await SharedPreferences.getInstance();
    final dynamic authMap = data.toJson();
    final String jsonStr = json.encode(authMap);

    await prefs.setString(_userDataKey, jsonStr);
  }

  static Future<SocailUserResponse?> getUserData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonStr = prefs.getString(_userDataKey);

    if (jsonStr == null || jsonStr.isEmpty) return null;

    try {
      final dynamic authMap = json.decode(jsonStr);
      return SocailUserResponse.fromJson(authMap);
    } catch (e) {
      // Handle error in parsing
      return null;
    }
  }

  static Future<bool> isFirstLaunch() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getBool(_firstLaunchKey) ?? true;
  }

  static Future<void> setFirstLaunchDone() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setBool(_firstLaunchKey, false);
  }
  /// Retrieve AuthData object from preferences
  static Future<LoginResponse?> getAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    final String? jsonStr = prefs.getString(_authDataKey);

    if (jsonStr == null || jsonStr.isEmpty) return null;

    try {
      final dynamic authMap = json.decode(jsonStr);

      // Deserialize using your built_value model
      return LoginResponse.fromJson(authMap);
    } catch (e) {
      // Handle error in parsing
      return null;
    }
  }

  /// Remove saved AuthData
  static Future<void> clearAuthData() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_authDataKey);
    await prefs.remove(_authTokenKey);
    await prefs.remove(_refreshTokenKey);
  }

  /// Save Auth Token (JWT etc)
  static Future<void> setAuthToken(String token) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_authTokenKey, token);
  }
  static Future<void> clearAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_authTokenKey);
  }

  /// Get Auth Token
  static Future<String?> getAuthToken() async {
    final prefs = await SharedPreferences.getInstance();
    // Return null if not found OR use '' if you want empty by default
    return prefs.getString(_authTokenKey);
  }

  /// Save Refresh Token (optional)
  static Future<void> setRefreshToken(String refreshToken) async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.setString(_refreshTokenKey, refreshToken);
  }

  static Future<void> clearRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove(_refreshTokenKey);
  }
  /// Get Refresh Token (optional)
  static Future<String?> getRefreshToken() async {
    final prefs = await SharedPreferences.getInstance();
    return prefs.getString(_refreshTokenKey);
  }
}
