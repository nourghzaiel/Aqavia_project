import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/error/result.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// الـ Repository يلي بتتعامل معو الـ Cubits (ما بتحكي مع الـ data source مباشرة).
/// TODO:
/// - موقع المستخدم الحالي كـ Result يحتوي على LatLng
abstract class LocationRepository {
  Future<Result<LatLng>> getCurrentPosition();
  Future<Result<bool>> openSettings();
}
