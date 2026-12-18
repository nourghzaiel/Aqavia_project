import 'package:hawalayk/core/error/result.dart';
import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 4 — الداتا + البحث + الفلاتر
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
/// ⚠️ نسخة مبدئية: جلب كل الأماكن + مكان حسب id.
/// TODO(العضو 4): المينيو حسب placeId، وعمليات البحث.
abstract class PlacesRepository {
  Future<Result<List<Place>>> getAllPlaces();
  Future<Result<Place>> getPlaceById(String id);
}
