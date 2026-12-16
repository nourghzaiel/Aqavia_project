import 'package:shared_preferences/shared_preferences.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - حفظ المستخدم وحالة تسجيل الدخول (StorageKeys.isLoggedIn / currentUser)
abstract class AuthLocalDataSource {
  // TODO: عرّفوا العمليات المطلوبة هون
}

class AuthLocalDataSourceImpl implements AuthLocalDataSource {
  AuthLocalDataSourceImpl(this._prefs);

  // ignore: unused_field
  final SharedPreferences _prefs;
}
