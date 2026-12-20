import 'package:shared_preferences/shared_preferences.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - حفظ ids المفضلة بمفتاح StorageKeys.favoriteIds
abstract class FavoritesLocalDataSource {
  // TODO: عرّفوا العمليات المطلوبة هون
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  FavoritesLocalDataSourceImpl(this._prefs);

  // ignore: unused_field
  final SharedPreferences _prefs;
}
