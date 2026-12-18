import 'dart:convert';

import 'package:hawalayk/core/model/user.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<User> saveLogin(String email, {String? name, String? phone});
  User? getCurrentUser();
  bool isLoggedIn();
  Future<void> logout();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  /// المستخدم بينحفظ كـ User.toJson() بمفتاح StorageKeys.currentUser
  @override
  Future<User> saveLogin(String email, {String? name, String? phone}) async {
    final existing = getCurrentUser();
    // إذا نفس الإيميل: نحافظ على الـ id وباقي البيانات
    final prev = (existing != null && existing.email == email) ? existing : null;

    final user = User(
      id: prev?.id ?? DateTime.now().millisecondsSinceEpoch.toString(),
      name: (name != null && name.isNotEmpty)
          ? name
          : (prev?.name ?? email.split('@').first),
      email: email,
      phone: phone ?? prev?.phone ?? '',
    );

    await _prefs.setString(StorageKeys.currentUser, jsonEncode(user.toJson()));
    await _prefs.setBool(StorageKeys.isLoggedIn, true);
    return user;
  }

  @override
  User? getCurrentUser() {
    final raw = _prefs.getString(StorageKeys.currentUser);
    if (raw == null) return null;
    try {
      return User.fromJson(jsonDecode(raw) as Map<String, dynamic>);
    } catch (_) {
      return null; // بيانات قديمة بدون id
    }
  }

  @override
  bool isLoggedIn() => _prefs.getBool(StorageKeys.isLoggedIn) ?? false;

  @override
  Future<void> logout() => _prefs.setBool(StorageKeys.isLoggedIn, false);
}