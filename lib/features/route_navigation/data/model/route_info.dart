import 'package:equatable/equatable.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// نتيجة طلب المسار: نقاط الخط + المسافة + الزمن التقريبي.
class RouteInfo extends Equatable {
  const RouteInfo({
    required this.points,
    required this.distanceMeters,
    required this.durationSeconds,
  });

  /// نقاط المسار بالترتيب من نقطة البداية للوجهة (جاهزة للـ Polyline)
  final List<LatLng> points;
  final double distanceMeters;
  final double durationSeconds;

  double get distanceKm => distanceMeters / 1000;

  /// الزمن للعرض: "أقل من دقيقة" / "12 د" / "1 س و 5 د"
  String get formattedDuration {
    final minutes = (durationSeconds / 60).round();
    if (minutes < 1) return 'أقل من دقيقة';
    if (minutes < 60) return '$minutes د';
    final hours = minutes ~/ 60;
    final rest = minutes % 60;
    return rest == 0 ? '$hours س' : '$hours س و $rest د';
  }

  /// [json] هو عنصر وحيد من `routes` بجواب OSRM (مو الجواب كامل).
  /// ⚠️ OSRM بيرجّع الإحداثيات [lng, lat] فلازم نقلبها لـ LatLng(lat, lng).
  factory RouteInfo.fromOsrmJson(Map<String, dynamic> json) {
    final coordinates = (json['geometry'] as Map<String, dynamic>)['coordinates']
        as List<dynamic>;

    final points = coordinates.map((c) {
      final pair = c as List<dynamic>;
      return LatLng(
        (pair[1] as num).toDouble(), // lat
        (pair[0] as num).toDouble(), // lng
      );
    }).toList();

    return RouteInfo(
      points: points,
      distanceMeters: (json['distance'] as num).toDouble(),
      durationSeconds: (json['duration'] as num).toDouble(),
    );
  }

  @override
  List<Object?> get props => [points, distanceMeters, durationSeconds];
}
