import 'dart:convert';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:intecworks/common/entities/entities.dart';
import 'package:intecworks/common/enums/enums.dart';
import 'package:intecworks/common/values/constant.dart';

class StorageService {
  late final SharedPreferences _prefs;

  Future<StorageService> init() async {
    _prefs = await SharedPreferences.getInstance();
    return this;
  }

  // ── Generic ──

  Future<bool> setBool(String key, bool value) async =>
      _prefs.setBool(key, value);

  bool getBool(String key) => _prefs.getBool(key) ?? false;

  Future<bool> setString(String key, String value) async =>
      _prefs.setString(key, value);

  String? getString(String key) => _prefs.getString(key);

  Future<bool> remove(String key) async => _prefs.remove(key);

  // ── Device First Open ──

  bool getDeviceFirstOpen() =>
      _prefs.getBool(AppConstants.storageDeviceFirstOpen) ?? false;

  Future<bool> setDeviceFirstOpen(bool value) =>
      _prefs.setBool(AppConstants.storageDeviceFirstOpen, value);

  // ── Auth Token ──

  bool getIsLoggedIn() {
    final token = _prefs.getString(AppConstants.storageUserTokenKey);
    return token != null && token.isNotEmpty;
  }

  String getUserToken() =>
      _prefs.getString(AppConstants.storageUserTokenKey) ?? '';

  Future<bool> setUserToken(String token) =>
      _prefs.setString(AppConstants.storageUserTokenKey, token);

  String getRefreshToken() =>
      _prefs.getString(AppConstants.storageRefreshTokenKey) ?? '';

  Future<bool> setRefreshToken(String token) =>
      _prefs.setString(AppConstants.storageRefreshTokenKey, token);

  // ── User Role ──

  UserRole? getUserRole() {
    final roleStr = _prefs.getString(AppConstants.storageUserRoleKey);
    if (roleStr == null) return null;
    return UserRole.values.firstWhere(
      (e) => e.name == roleStr,
      orElse: () => UserRole.client,
    );
  }

  Future<bool> setUserRole(UserRole role) =>
      _prefs.setString(AppConstants.storageUserRoleKey, role.name);

  // ── User Profile ──

  User? getUserProfile() {
    try {
      final raw = _prefs.getString(AppConstants.storageUserProfileKey);
      if (raw != null && raw.isNotEmpty) {
        return User.fromJson(jsonDecode(raw));
      }
    } catch (e) {
      // ignore parse errors
    }
    return null;
  }

  Future<bool> setUserProfile(User user) async {
    try {
      return await _prefs.setString(
        AppConstants.storageUserProfileKey,
        jsonEncode(user.toJson()),
      );
    } catch (_) {
      return false;
    }
  }

  // ── Logout ──

  Future<void> clearSession() async {
    await _prefs.remove(AppConstants.storageUserTokenKey);
    await _prefs.remove(AppConstants.storageRefreshTokenKey);
    await _prefs.remove(AppConstants.storageUserProfileKey);
    await _prefs.remove(AppConstants.storageUserRoleKey);
  }
}
