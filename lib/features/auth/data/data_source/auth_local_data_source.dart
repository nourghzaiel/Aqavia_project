import 'dart:convert';
import 'dart:io';

import 'package:hawalayk/core/model/user.dart';
import 'package:hawalayk/core/util/app_constants.dart';
import 'package:path_provider/path_provider.dart';
import 'package:shared_preferences/shared_preferences.dart';

abstract class AuthLocalDataSource {
  Future<User> saveLogin(String email, {String? name, String? phone});
  User? getCurrentUser();
  bool isLoggedIn();
  Future<void> logout();
  String? getAvatarPath();
  Future<String> saveAvatar(String sourcePath);
  Future<User> updateUser({
    required String name,
    required String email,
    required String phone,
  });
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  /// المستخدم بينحفظ كـ User.toJson() بمفتاح StorageKeys.currentUser
  @override
  Future<User> saveLogin(String email, {String? name, String? phone}) async {
    final saved = _prefs.getString('user_$email');
    final existing = saved != null
        ? User.fromJson(jsonDecode(saved) as Map<String, dynamic>)
        : getCurrentUser();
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
    await _prefs.setString('user_$email', jsonEncode(user.toJson()));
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

  /// تعديل بيانات المستخدم الحالي (نفس الـ id، فتضل صورتو ومفضلتو لإلو)
  @override
  Future<User> updateUser({
    required String name,
    required String email,
    required String phone,
  }) async {
    final current = getCurrentUser();
    if (current == null) throw StateError('لا يوجد مستخدم مسجّل');

    final user = User(id: current.id, name: name, email: email, phone: phone);
    await _prefs.setString('user_$email', jsonEncode(user.toJson()));
    await _prefs.setString(StorageKeys.currentUser, jsonEncode(user.toJson()));
    return user;
  }

  @override
  bool isLoggedIn() => _prefs.getBool(StorageKeys.isLoggedIn) ?? false;

  @override
  Future<void> logout() => _prefs.setBool(StorageKeys.isLoggedIn, false);

  /// مفتاح الصورة لكل مستخدم لحاله (حتى ما تتبدل صورة حساب بحساب تاني)
  String? _avatarKey() {
    final user = getCurrentUser();
    return user == null ? null : 'profile_avatar_${user.id}';
  }

  @override
  String? getAvatarPath() {
    final key = _avatarKey();
    if (key == null) return null;
    final path = _prefs.getString(key);
    if (path == null || !File(path).existsSync()) return null;
    return path;
  }

  @override
  Future<String> saveAvatar(String sourcePath) async {
    final key = _avatarKey();
    if (key == null) throw StateError('لا يوجد مستخدم مسجّل');

    final dir = await getApplicationDocumentsDirectory();
    final dot = sourcePath.lastIndexOf('.');
    final ext =
        (dot != -1 && sourcePath.length - dot <= 5) ? sourcePath.substring(dot) : '.jpg';
    // اسم فريد حتى ما يستعمل Flutter الصورة القديمة من الكاش
    final target = '${dir.path}/avatar_${DateTime.now().millisecondsSinceEpoch}$ext';
    await File(sourcePath).copy(target);

    final old = _prefs.getString(key);
    await _prefs.setString(key, target);
    if (old != null) {
      try {
        await File(old).delete();
      } catch (_) {}
    }
    return target;
  }
}
