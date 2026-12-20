import 'package:latlong2/latlong.dart';

import 'package:hawalayk/core/model/place.dart';

/// 👤 المسؤول: العضو 2 — الخريطة + موقع المستخدم
/// إضافات خاصة بالخريطة على Place (بدون تعديل الـ Model المشترك للعضو 4).
extension PlaceMapX on Place {
  /// الموقع كـ LatLng جاهز للخريطة
  LatLng get position => LatLng(lat, lng);

  bool get isCafe => type == PlaceType.cafe;

  bool get isOpen => status == PlaceStatus.open;

  /// نوع المكان بالعربي للعرض
  String get typeLabel => isCafe ? 'كافيه' : 'مطعم';
}
