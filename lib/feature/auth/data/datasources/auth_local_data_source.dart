import 'dart:convert';
import 'package:bazar_app/core/error/exception.dart';
import 'package:bazar_app/feature/auth/data/models/auth_models.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// Local data source for authentication using SharedPreferences
class AuthLocalDataSource {
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _userKey = 'user_data';
  static const String _isLoggedInKey = 'is_logged_in';

  final SharedPreferences prefs;

  AuthLocalDataSource({required this.prefs});

  /// Save tokens (access and refresh)
  Future<void> saveTokens(LoginResponse tokens) async {
    try {
      await prefs.setString(_tokenKey, tokens.accessToken);
      await prefs.setString(_refreshTokenKey, tokens.refreshToken);
      await prefs.setBool(_isLoggedInKey, true);
    } catch (e) {
      throw CacheException(message: 'Failed to save tokens: $e');
    }
  }

  /// Save user data
  Future<void> saveUser(UserResponse user) async {
    try {
      final userJson = user.toJsonString();
      await prefs.setString(_userKey, userJson);
    } catch (e) {
      throw CacheException(message: 'Failed to save user: $e');
    }
  }

  /// Get access token
  String? getAccessToken() {
    return prefs.getString(_tokenKey);
  }

  /// Get refresh token
  String? getRefreshToken() {
    return prefs.getString(_refreshTokenKey);
  }

  /// Get saved user
  UserResponse? getUser() {
    final userJson = prefs.getString(_userKey);
    if (userJson != null) {
      return UserResponse.fromJson(json.decode(userJson));
    }
    return null;
  }

  /// Check if user is logged in
  bool isLoggedIn() {
    return prefs.getBool(_isLoggedInKey) ?? false;
  }

  /// Clear all auth data (logout)
  Future<void> clearAuthData() async {
    await prefs.remove(_tokenKey);
    await prefs.remove(_refreshTokenKey);
    await prefs.remove(_userKey);
    await prefs.remove(_isLoggedInKey);
  }
}
