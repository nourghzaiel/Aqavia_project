import 'package:equatable/equatable.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// نتيجة المسار.
/// TODO:
/// - points (List<LatLng>)، distanceMeters، durationSeconds
/// - fromOsrmJson(Map) لتحويل رد OSRM (geometry.coordinates هي [lng, lat])
class RouteInfo extends Equatable {
  const RouteInfo();

  @override
  List<Object?> get props => [];
}
