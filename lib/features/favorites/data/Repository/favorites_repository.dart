/// 👤 المسؤول: العضو 5 — تسجيل الدخول + المفضلة + البروفايل
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
/// TODO:
/// - إضافة/إزالة المفضلة
abstract class FavoritesRepository {
  /// ids الأماكن المفضلة
  List<String> getFavoriteIds();

  Future<List<String>> toggle(String placeId);
}
