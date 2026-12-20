import 'package:hawalayk/core/util/app_constants.dart';
import 'package:shared_preferences/shared_preferences.dart';

/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// TODO:
/// - إضافة/حذف id (toggle) بمفتاح StorageKeys.favoriteIds
abstract class FavoritesLocalDataSource {
  /// ids الأماكن المفضلة المحفوظة محلياً
  List<String> getFavoriteIds();
}

class FavoritesLocalDataSourceImpl implements FavoritesLocalDataSource {
  FavoritesLocalDataSourceImpl(this._prefs);

  final SharedPreferences _prefs;

  @override
  List<String> getFavoriteIds() =>
      _prefs.getStringList(StorageKeys.favoriteIds) ?? const <String>[];
}
