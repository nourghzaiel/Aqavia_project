import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';
import 'package:hawalayk/core/util/app_constants.dart';

abstract class AuthLocalDataSource {
  Future<void> saveLogin(String email, {String? name, String? phone});
  bool isLoggedIn();
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  /// المستخدم بينحفظ كـ JSON: {"name": ..., "email": ..., "phone": ...}
  @override
  Future<void> saveLogin(String email, {String? name, String? phone}) async {
    final user = {
      'name': (name == null || name.isEmpty) ? email.split('@').first : name,
      'email': email,
      'phone': phone ?? '',
    };
    await _prefs.setString(StorageKeys.currentUser, jsonEncode(user));
    await _prefs.setBool(StorageKeys.isLoggedIn, true);
  }

  @override
  bool isLoggedIn() => _prefs.getBool(StorageKeys.isLoggedIn) ?? false;
}
