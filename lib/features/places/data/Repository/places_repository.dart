import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/menu_item.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
/// TODO:
/// - جلب كل الأماكن، مكان حسب id، المينيو حسب placeId
/// - تنظيم عمليات البحث عن الأماكن واسترجاعها
abstract class PlacesRepository {
  Future<Result<List<Place>>> getPlaces();
  Future<Result<Place>> getPlaceById(String id);
  Future<Result<List<MenuItem>>> getMenu(String placeId);
  Future<Result<List<Place>>> searchPlaces(String query);
}
