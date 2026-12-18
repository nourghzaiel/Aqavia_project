import 'package:hawalayk/core/model/user.dart';

abstract class AuthRepository {
  Future<User> login(String email);
  Future<User> register(String name, String email, String phone);
  User? getCurrentUser();
  bool isLoggedIn();
  Future<void> logout();

  /// مسار صورة الملف الشخصي للمستخدم الحالي (null إذا ما في)
  String? getAvatarPath();

  /// بتنسخ الصورة لمجلد التطبيق وبترجّع المسار الجديد
  Future<String> setAvatar(String sourcePath);
}
