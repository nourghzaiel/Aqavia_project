import 'package:equatable/equatable.dart';
import 'package:flutter_map/flutter_map.dart';
import 'package:hawalayk/core/func/distance_helper.dart';
import 'package:latlong2/latlong.dart';

/// 👤 المسؤول: العضو 3 — المسارات والتنقل
/// نتيجة المسار: نقاط الخط + المسافة + الزمن التقريبي.
class RouteInfo extends Equatable {
  const RouteInfo({
    required this.points,
    required this.distanceMeters,
    required this.durationSeconds,
  });

  final List<LatLng> points;
  final double distanceMeters;
  final double durationSeconds;

  /// رد OSRM: routes[0].geometry.coordinates وكل عنصر فيها [lng, lat]
  /// (يعني العكس من LatLng يلي بياخد lat أول شي)
  factory RouteInfo.fromOsrmJson(Map<String, dynamic> json) {
    final routes = json['routes'] as List<dynamic>? ?? const [];
    if (routes.isEmpty) {
      throw const FormatException('الرد ما فيه مسارات');
    }

    final route = routes.first as Map<String, dynamic>;
    final coordinates = route['geometry']['coordinates'] as List<dynamic>;

    final points = coordinates.map((item) {
      final pair = item as List<dynamic>;
      return LatLng((pair[1] as num).toDouble(), (pair[0] as num).toDouble());
    }).toList();

    if (points.length < 2) {
      throw const FormatException('المسار ناقص');
    }

    return RouteInfo(
      points: points,
      distanceMeters: (route['distance'] as num).toDouble(),
      durationSeconds: (route['duration'] as num).toDouble(),
    );
  }

  double get distanceKm => distanceMeters / 1000;

  /// "800 م" أو "1.2 كم"
  String get distanceText => formatDistance(distanceKm);

  /// "أقل من دقيقة" أو "12 د" أو "1 س 20 د"
  String get durationText {
    final minutes = (durationSeconds / 60).round();
    if (minutes < 1) return 'أقل من دقيقة';
    if (minutes < 60) return '$minutes د';
    final hours = minutes ~/ 60;
    final rest = minutes % 60;
    return rest == 0 ? '$hours س' : '$hours س $rest د';
  }

  /// حدود المسار، بتفيد العضو 2 ليعمل zoom على المسار كامل
  LatLngBounds get bounds => LatLngBounds.fromPoints(points);

  @override
  List<Object?> get props => [points, distanceMeters, durationSeconds];
}
