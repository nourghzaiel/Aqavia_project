import 'package:geolocator/geolocator.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// متابعة موقع المستخدم أثناء وجود مسار نشط (بيعطي موقع جديد كل ما تحرك).
/// ما منعدّل على LocationCubit تبع العضو 2: الموقع المباشر خاص بالمسار بس.
abstract class UserPositionDataSource {
  Stream<LatLng> watchPosition();
}

class UserPositionDataSourceImpl implements UserPositionDataSource {
  /// أقل مسافة حركة (بالمتر) قبل ما يوصلنا موقع جديد
  static const int _distanceFilterMeters = 10;

  @override
  Stream<LatLng> watchPosition() {
    return Geolocator.getPositionStream(
      locationSettings: const LocationSettings(
        accuracy: LocationAccuracy.high,
        distanceFilter: _distanceFilterMeters,
      ),
    ).map((position) => LatLng(position.latitude, position.longitude));
  }
}
